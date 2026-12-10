import 'dart:collection';

class LruCache<K, V> {
  LruCache(this.capacity);

  final int capacity;
  final LinkedHashMap<K, V> _entries = LinkedHashMap<K, V>();

  int get length => _entries.length;

  V putIfAbsent(K key, V Function() create) {
    if (_entries.containsKey(key)) {
      final value = _entries.remove(key) as V;
      _entries[key] = value;
      return value;
    }
    final value = create();
    _entries[key] = value;
    if (_entries.length > capacity) {
      _entries.remove(_entries.keys.first);
    }
    return value;
  }

  void clear() => _entries.clear();
}
