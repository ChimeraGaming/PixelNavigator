# Original player markers use the same read-only ROM reader as map extraction.
require 'fileutils'
root = File.expand_path('..', __dir__)
game = folder = renderer = nil
bootstrap = File.read(File.join(__dir__, 'Extract-Castlevania.rb')).split("def item_marker").first
# Load the reader in this binding so game, folder and renderer remain available.
eval(bootstrap, binding, File.join(__dir__, 'Extract-Castlevania.rb'))
players = GAME == 'aos' ? ['Soma player', 'Julius player'] : ['Juste player', 'Simon player', 'Maxim player']
players.each do |description|
  info = OTHER_SPRITES.find { |entry| entry[:desc] == description }
  if info[:no_sprite]
    sprite = SpriteInfo.new(info[:gfx_files], info[:palette], 0, info[:sprite], nil, game.fs)
  else
    sprite = SpriteInfo.extract_gfx_and_palette_and_sprite_from_create_code(info[:init_code], game.fs, nil, info, update_code_pointer: info[:init_code])
  end
  if description == 'Soma player'
    # Soma swaps graphic blocks into a fixed sprite; the ROM page includes his standing pose.
    image = renderer.render_gfx_1_dimensional_mode(sprite.gfx_pages.first,
              renderer.generate_palettes(info[:palette], 16).first).crop(64, 64, 64, 64)
  else
    first = sprite.sprite.animations.first&.frame_delays&.first
    frame = first.respond_to?(:frame_index) ? first.frame_index : 0
    image = renderer.render_sprite(sprite, frame_to_render: frame).first.first
  end
  xs = []; ys = []
  image.height.times do |y|
    image.width.times do |x|
      if ChunkyPNG::Color.a(image[x,y]) != 0
        xs << x; ys << y
      end
    end
  end
  raise "Empty #{description}" if xs.empty?
  filename = description.split.first.downcase + '_idle.png'
  game_id = GAME == 'aos' ? 'castlevania_aria_of_sorrow' : 'castlevania_harmony_of_dissonance'
  asset = File.join(root, 'Assets/app-assets/games', game_id, 'sprites', filename)
  output = File.join(folder, 'sprites', filename)
  FileUtils.mkdir_p(File.dirname(output))
  cropped = image.crop(xs.min, ys.min, xs.max-xs.min+1, ys.max-ys.min+1)
  cropped.save(output); cropped.save(asset)
  puts "#{description}: #{cropped.width}x#{cropped.height}"
end
