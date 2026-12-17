package org.json;

import java.util.HashMap;
import java.util.Map;

/** In-memory JSON values for release-consumer tests; no network/parser replacement. */
public final class JSONObject {
    private final Map<String,Object> values = new HashMap<>();
    public JSONObject put(String key, Object value) { values.put(key, value); return this; }
    public JSONArray optJSONArray(String key) { Object value=values.get(key); return value instanceof JSONArray ? (JSONArray)value : null; }
    public String optString(String key) { Object value=values.get(key); return value == null ? "" : value.toString(); }
    public String optString(String key, String fallback) { Object value=values.get(key); return value == null ? fallback : value.toString(); }
    public boolean optBoolean(String key) { Object value=values.get(key); return value instanceof Boolean && (Boolean)value; }
    public long optLong(String key) { Object value=values.get(key); return value instanceof Number ? ((Number)value).longValue() : 0; }
}
