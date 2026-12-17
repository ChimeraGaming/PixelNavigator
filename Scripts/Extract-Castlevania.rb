require 'fileutils'
require 'json'
require 'digest'

root = File.expand_path('..', __dir__)
Dir.chdir(File.join(root, 'Tools/dsvedit/DSVEdit-master'))
%w[crc16 free_space_manager gba_dummy_filesystem gba_lz77 bitfield game area sector room layer tileset entity door gfx_wrapper palette_wrapper generic_editable enemy_dna sprite sprite_info special_object_type].each do |name|
  require_relative "../Tools/dsvedit/DSVEdit-master/dsvlib/#{name}"
end
# Only the read-only GBA text decoder is needed. Normalize English fullwidth text
# with Ruby's built-in character conversion instead of the optional Japanese gem.
text_path = File.join(root, 'Tools/dsvedit/DSVEdit-master/dsvlib/text.rb')
text_source = File.read(text_path).sub("require 'unicode_japanese'", '')
text_source = text_source.sub('Unicode::Japanese.z2h(decoded_string)',
                            'decoded_string.tr("\u{FF01}-\u{FF5E}\u{3000}", "!-~ ")')
eval(text_source, TOPLEVEL_BINDING, text_path)
class NDSFileSystem
  class ConversionError < StandardError; end
end
class TextDatabase
  attr_reader :text_list
  def initialize(fs)
    @text_list = Hash.new { |texts, id| texts[id] = Text.new(id, fs) }
  end
end
require_relative '../Tools/dsvedit/DSVEdit-master/dsvlib/renderer'

game = Game.new
game.initialize_from_rom(File.expand_path(ARGV.fetch(0), root), false)
folder = File.expand_path(ARGV.fetch(1), root)
FileUtils.mkdir_p(File.join(folder, 'maps'))
FileUtils.mkdir_p(File.join(folder, 'maps/icons'))
game.fs.instance_variable_set(:@original_compressed_sizes, {})
renderer = Renderer.new(game.fs)

def item_marker(entity, game, renderer, folder)
  marker = {kind: 'item', x: entity.x_pos, y: entity.y_pos - entity.offset_up,
            uniqueId: entity.unique_id,
            flag: entity.var_a, hardMode: GAME == 'aos' && entity.type == 5,
            allSouls: GAME == 'aos' && entity.type == 6}
  item = nil
  subtype = entity.subtype
  if GAME == 'aos' && (5..8).include?(subtype)
    region = ['Red Soul Names', 'Blue Soul Names', 'Yellow Soul Names', 'Ability Soul Names'][subtype - 5]
    index = entity.var_b - 1
    return nil unless index >= 0 && index < TEXT_REGIONS[region].size
    marker[:name] = game.text_database.text_list[TEXT_REGIONS[region].begin + index].decoded_string.strip
    marker[:category] = 'Soul'
  elsif GAME == 'aos' && subtype == 1
    marker[:name] = '$%d' % [1,10,50,100,500,1000,2000].fetch(entity.var_b)
    marker[:category] = 'Money'
  elsif GAME == 'hod' && subtype == 9
    marker[:name] = entity.var_b == 0 ? 'Life max up' : 'Heart max up'
    marker[:category] = 'Max up'
  elsif ITEM_LOCAL_ID_RANGES.key?(subtype)
    type = ITEM_TYPES[subtype - (GAME == 'hod' ? 3 : 2)]
    return nil unless entity.var_b < type[:count]
    item = GenericEditable.new(entity.var_b, type, game)
    marker[:name] = item.name
    marker[:category] = type[:name]
  else
    return nil
  end
  if item && item['Icon']
    icon_file = 'maps/icons/item_%04x.png' % item['Icon']
    target = File.join(folder, icon_file)
    renderer.render_icon_by_item(item).save(target) unless File.exist?(target)
    marker[:icon] = icon_file
  end
  marker[:name] = marker[:name].gsub(/\{[^}]*\}/, '').gsub('\\n', ' ').strip
  marker
end

def room_markers(room, game, renderer, folder)
  room.entities.filter_map do |entity|
    enemy_id = if entity.is_enemy?
      GAME == 'hod' && entity.subtype == 0x6a ? entity.var_b : entity.subtype
    elsif GAME == 'aos' && entity.is_special_object? && [0x0a,0x0b].include?(entity.subtype)
      entity.var_a
    end
    if enemy_id && ENEMY_IDS.include?(enemy_id)
      enemy = EnemyDNA.new(enemy_id, game)
      {kind: 'enemy', x: entity.x_pos, y: entity.y_pos, id: enemy_id, uniqueId: entity.unique_id,
       name: enemy.name.gsub(/\{[^}]*\}/, '').strip, category: 'Enemy spawn',
       conditionType: GAME == 'aos' && entity.is_special_object? ? entity.subtype : 0,
       conditionFlag: entity.var_b,
       bossFlag: GAME == 'aos' ? BOSS_ID_TO_BOSS_INDEX.fetch(enemy_id, -1) : -1,
       conditional: entity.is_special_object? || (GAME == 'hod' && entity.subtype == 0x6a)}
    elsif entity.is_pickup? || (GAME == 'aos' && entity.type == 6)
      item_marker(entity, game, renderer, folder)
    elsif entity.is_candle?
      drop = if GAME == 'hod'
        case entity.subtype
        when 0 then entity.var_b == 0 ? 'Small heart' : 'Big heart'
        when 1 then '$%d' % [1,5,25,100,250,400,400].fetch(entity.var_b)
        when 2 then ['Holy Book','Cross','Axe','Holy Water','Sacred Fist','Knife'].fetch(entity.var_b)
        when 3 then game.items[entity.var_b].name
        end
      else
        'MP or money'
      end
      {kind: 'candle', x: entity.x_pos, y: entity.y_pos - entity.offset_up + (GAME == 'hod' ? 7 : 0),
       uniqueId: entity.unique_id, flag: -1,
       name: drop ? "Candle: #{drop}" : 'Candle', category: 'Breakable candle'}
    end
  end
end
rooms = []
failures = []
queue = []
game.each_room { |room| queue << room }
seen = {}
until queue.empty?
  room = queue.shift
  next if seen[room.room_metadata_ram_pointer]
  seen[room.room_metadata_ram_pointer] = true
  if GAME == 'aos' && room.alternate_room_state_pointer != 0
    alternate = Room.new(room.sector, room.alternate_room_state_pointer, room.area_index,
                         room.sector_index, room.room_index, game)
    alternate.read_from_rom
    queue << alternate
  end
  next if room.main_layer_width == 0 || room.main_layer_height == 0
  begin
    # Trackable geometry uses the foreground, not repeating sky/parallax layers.
    filename = 'maps/room_%08x.png' % room.room_metadata_ram_pointer
    target = File.join(folder, filename)
    if File.exist?(target)
      image = ChunkyPNG::Image.from_file(target)
    else
      image = renderer.render_room_layer(File.join(folder, 'cache'), room.layers.first, room)
      image.save(target)
    end
    overlay = nil
    affine_type = nil
    platform = nil
    if GAME == 'hod' && room.entities.any? { |entity| entity.is_special_object? && [0x1e, 0x27].include?(entity.subtype) }
      affine_type = room.entities.find { |entity| entity.is_special_object? && [0x1e, 0x27].include?(entity.subtype) }.subtype
      overlay = 'maps/room_%08x_affine.png' % room.room_metadata_ram_pointer
      renderer.render_room_layer(File.join(folder, 'cache'), room.layers[1], room).save(File.join(folder, overlay))
      if room.entities.any? { |entity| entity.is_special_object? && entity.subtype == 0x1e }
        info = SpecialObjectType.new(0x1e, game.fs).extract_gfx_and_palette_and_sprite_from_create_code
        frames, min_x, min_y = renderer.render_sprite(info)
        files = frames.each_with_index.map do |frame, index|
          file = 'maps/platform_1e_%02d.png' % index
          frame.save(File.join(folder, file))
          file
        end
        platform = {frames: files, x: min_x, y: min_y}
      end
    end
    objects = GAME == 'hod' ? room.entities.filter_map do |entity|
      next unless entity.is_special_object? && [0x0a, 0x0d, 0x14].include?(entity.subtype)
      {subtype: entity.subtype, uniqueId: entity.unique_id, flag: entity.var_a,
       x: entity.x_pos, y: entity.y_pos - entity.offset_up}
    end : []
    rooms << {pointer: room.room_metadata_ram_pointer, sector: room.sector_index,
              room: room.room_index, name: room.area_name, file: filename,
              width: image.width, height: image.height,
              gridX: room.room_xpos_on_map, gridY: room.room_ypos_on_map,
              castleB: room.is_castle_b == 1,
              markers: room_markers(room, game, renderer, folder), overlay: overlay, affineType: affine_type,
              platform: platform, objects: objects}
    puts '%s: room %02x/%02x %dx%d' % [GAME, room.sector_index, room.room_index, image.width, image.height] if rooms.length % 25 == 0
  rescue => error
    failures << {pointer: room.room_metadata_ram_pointer, error: error.message}
    raise error if failures.length == 1
  end
end
catalog = {game: GAME, region: 'USA', revision: 0,
           romSha256: Digest::SHA256.hexdigest(game.fs.rom),
           source: 'Foreground tiles extracted from the supplied original ROM with DSVEdit.',
           rooms: rooms, failures: failures}
catalog[:objects] = GAME == 'hod' ? [0x0a, 0x0d, 0x14].map do |subtype|
  object = SpecialObjectType.new(subtype, game.fs)
  info = object.extract_gfx_and_palette_and_sprite_from_create_code
  frames, min_x, min_y = renderer.render_sprite(info)
  files = frames.each_with_index.map do |frame, index|
    file = 'maps/object_%02x_%02d.png' % [subtype, index]
    frame.save(File.join(folder, file))
    file
  end
  {subtype: subtype, update: object.update_code_pointer, frames: files, x: min_x, y: min_y,
   closedFrame: subtype == 0x14 ? 6 : 0}
end : []
catalog[:enemies] = ENEMY_IDS.map do |id|
  enemy = EnemyDNA.new(id, game)
  record = {id: id, name: enemy.name.gsub(/\{[^}]*\}/, '').strip,
   update: enemy['Update Code'], hp: enemy['HP']}
  if ['aos', 'hod'].include?(GAME)
    if GAME == 'hod' && (REUSED_ENEMY_INFO[id] || {})[:init_code] == -1
      record[:controllerOnly] = true
      next record
    end
    info = enemy.extract_gfx_and_palette_and_sprite_from_init_ai
    frame = GAME == 'aos' && id == 0x21 ? 0x17 : (BEST_SPRITE_FRAME_FOR_ENEMY[id] || 0)
    frames, = renderer.render_sprite(info, frame_to_render: frame)
    image = frames.first
    xs, ys = [], []
    image.height.times do |y|
      image.width.times do |x|
        next if ChunkyPNG::Color.a(image[x, y]) == 0
        xs << x; ys << y
      end
    end
    raise "Empty enemy sprite #{id}" if xs.empty?
    file = 'sprites/enemy_%02x.png' % id
    FileUtils.mkdir_p(File.join(folder, 'sprites'))
    image.crop(xs.min, ys.min, xs.max - xs.min + 1, ys.max - ys.min + 1).save(File.join(folder, file))
    record[:icon] = file
    record[:boss] = GAME == 'aos' && BOSS_ID_TO_BOSS_INDEX.key?(id)
  end
  record
end
sample = game.areas.first.sectors.first.rooms.first.entities.first
catalog[:pickups] = []
ITEM_LOCAL_ID_RANGES.each do |subtype, range|
  range.each do |index|
    entity = sample.dup
    entity.type = PICKUP_ENTITY_TYPE
    entity.subtype = subtype
    entity.var_b = index
    entity.var_a = -1
    entity.x_pos = entity.y_pos = 0
    marker = item_marker(entity, game, renderer, folder)
    catalog[:pickups] << marker.merge(subtype: subtype, index: index) if marker
  end
end
if GAME == 'aos'
  (5..8).each do |subtype|
    (1..56).each do |index|
      entity = sample.dup
      entity.type = PICKUP_ENTITY_TYPE
      entity.subtype = subtype
      entity.var_b = index
      entity.var_a = -1
      entity.x_pos = entity.y_pos = 0
      marker = item_marker(entity, game, renderer, folder)
      catalog[:pickups] << marker.merge(subtype: subtype, index: index) if marker
    end
  end
end
File.write(File.join(folder, 'maps/catalog.json'), JSON.pretty_generate(catalog))
game_id = GAME == 'aos' ? 'castlevania_aria_of_sorrow' : 'castlevania_harmony_of_dissonance'
asset_sprites = File.join(root, 'Assets/app-assets/games', game_id, 'sprites')
FileUtils.mkdir_p(asset_sprites)
catalog[:enemies].each do |enemy|
  next unless enemy[:icon]
  FileUtils.cp(File.join(folder, enemy[:icon]), File.join(asset_sprites, File.basename(enemy[:icon])))
end
File.write(File.join(asset_sprites, 'index.json'), JSON.pretty_generate({romSha256: catalog[:romSha256],
           enemies: catalog[:enemies]}))
puts "#{GAME}: #{rooms.length} maps; #{failures.length} failures"
puts rooms.flat_map { |room| room[:markers] }.group_by { |marker| marker[:kind] }
          .map { |kind, markers| "#{markers.length} #{kind} placements" }.join('; ')
abort 'Map extraction incomplete' unless failures.empty?
