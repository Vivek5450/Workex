import 'dart:convert';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:xml/xml.dart';

class VernacularHelper {
  final String? moduleName;
  final String? version;
  final String? fileName;
  final String? languageCode;

  final String? configKey;
  final String? xmlFilePath;
  final String? xmlKeyName;

  static const _storageKeyPrefix = 'vernacular_cache_';
  static const _lastSyncKeyPrefix = 'vernacular_last_sync_';

  static const _remoteConfigKeyPrefix = 'remote_config_cache_';
  static const _remoteConfigLastSyncKeyPrefix = 'remote_config_last_sync_';

  static final int _syncIntervalMillis =  const Duration(hours: 6).inMilliseconds;


  VernacularHelper({
    this.moduleName,
    this.version,
    this.fileName,
    this.languageCode,
    this.configKey,
    this.xmlFilePath = 'assets/remote_config/remote_config_defaults.xml',
    this.xmlKeyName,
  });

  String get _cacheKey =>
      '$_storageKeyPrefix$moduleName|$version|$languageCode|$fileName';

  String get _lastSyncKey =>
      '$_lastSyncKeyPrefix$moduleName|$version|$languageCode|$fileName';

  String get _remoteConfigCacheKey =>
      '$_remoteConfigKeyPrefix$configKey|$version|$languageCode|$xmlKeyName';

  String get _remoteConfigLastSyncKey =>
      '$_remoteConfigLastSyncKeyPrefix$configKey|$version|$languageCode|$xmlKeyName';

  /// Returns Firestore DocumentReference
  DocumentReference<Map<String, dynamic>> _getFirestoreDocRef() {
    return FirebaseFirestore.instance
        .collection(moduleName!)
        .doc(version)
        .collection(languageCode!)
        .doc(fileName);
  }

  /// Public method to load content with fallback
  Future<dynamic> loadModuleContent({bool forceRefresh=false }) async {

    final prefs = await SharedPreferences.getInstance();

    final shouldSync = await _shouldSync(prefs);
    if (!forceRefresh && !shouldSync && prefs.containsKey(_cacheKey)) {
      final cachedStr = prefs.getString(_cacheKey);
      if (cachedStr != null) {
        try {
          final dynamic decoded = jsonDecode(cachedStr);

          if (decoded is List) {
            return List<Map<String, dynamic>>.from(decoded);
          } else if (decoded is Map) {
            return Map<String, dynamic>.from(decoded);
          } else {
            print("❌ Unexpected cache JSON type: ${decoded.runtimeType}");
          }
        } catch (e) {
          print("⚠️ Cache decode error, fallback to Firebase/asset: $e");
        }
      }
    }


    try {
      final dynamic fireStoreData = await _fetchFromFirestore();
      if (fireStoreData != null) {
        await readAndDumpToDatabase(prefs, fireStoreData);
        return fireStoreData;
      } else {
        print("⚠️ FireStore data was null. Falling back to assets.");
        return await _readFromAssets();
      }
    } catch (e) {
      print("❌ Error loading from FireStore: $e. Falling back to assets.");
      return await _readFromAssets();
    }
  }


  Future<bool> _shouldSync(SharedPreferences prefs) async {
    final currentTime = DateTime.now().millisecondsSinceEpoch;
    final lastSyncTime = prefs.getInt(_lastSyncKey) ?? 0;
    return currentTime - lastSyncTime > _syncIntervalMillis;
  }

  Future<bool> readAndDumpToDatabase(
      SharedPreferences prefs, dynamic firestoreData) async {
    return await prefs.setString(_cacheKey, jsonEncode(firestoreData));
  }


  /// Fetch and parse data from Firestore
  Future<dynamic> _fetchFromFirestore() async {
    final docRef = _getFirestoreDocRef();
    final snapshot = await docRef.get();

    if (!snapshot.exists) {
      print("❌ Firestore document does not exist.");
      return null;
    }

    final data = snapshot.data();
    final dynamic keyDataRaw = data?['key'];

    if (keyDataRaw == null) {
      print("❌ 'key' field is null in Firestore.");
      return null;
    }

    try {
      if (keyDataRaw is String) {
        final decoded = jsonDecode(keyDataRaw);
        if (decoded is List) {
          // It's a list of maps, so just return it as List<Map<String, dynamic>>
          return List<Map<String, dynamic>>.from(decoded);
        } else if (decoded is Map) {
          return Map<String, dynamic>.from(decoded);
        } else {
          print("❌ Unexpected decoded type: ${decoded.runtimeType}");
          return null;
        }
      } else if (keyDataRaw is Map) {
        return Map<String, dynamic>.from(keyDataRaw);
      } else {
        print("❌ Unexpected 'key' type: ${keyDataRaw.runtimeType}");
        return null;
      }
    } catch (e) {
      print("🚨 Error parsing Firestore 'key' data: $e");
      return null;
    }
  }

  /// Read from local asset JSON file
  Future<dynamic> _readFromAssets() async {
    try {
      final jsonStr = await rootBundle.loadString(
          'assets/vernaculardefaults/${languageCode}/$fileName.json');
      final dynamic rawJson = json.decode(jsonStr);

      if (rawJson == null) {
        print("❌ Asset JSON is null.");
        return null;
      }

      if (rawJson is String) {
        try {
          final decoded = jsonDecode(rawJson);
          if (decoded is List) {
            return List<Map<String, dynamic>>.from(decoded);
          } else if (decoded is Map) {
            return Map<String, dynamic>.from(decoded);
          } else {
            print("❌ Unexpected decoded type in asset JSON string: ${decoded.runtimeType}");
            return null;
          }
        } catch (e) {
          print("🚨 Error decoding asset JSON string: $e");
          return null;
        }
      } else if (rawJson is List) {
        // JSON is a List of objects
        return List<Map<String, dynamic>>.from(rawJson);
      } else if (rawJson is Map) {
        // JSON is a single Map
        return Map<String, dynamic>.from(rawJson);
      } else {
        print("❌ Unexpected JSON structure in asset file: ${rawJson.runtimeType}");
        return null;
      }
    } catch (e) {
      print("❌ Failed to load from assets: $e");
      return null;
    }
  }


  String getValueForKeyFromList(String key,
      {String fallback = "", required List<dynamic> arrLocalMap}) {
    try {
      final result = arrLocalMap.firstWhere(
        (item) => item['key'] == key,
        orElse: () => <String, dynamic>{},
      );

      if (result.isNotEmpty) {
        final rawValue = result['value'] as String;
        return removePlaceholders(rawValue);
      } else {
        return '';
      }
    } on Exception catch (e) {
      print('Exception:: ${e}');
      return '';
    }
  }
  String removePlaceholders(String input) {
    return input.replaceAll(RegExp(r'\s*\[.*?\]'), '').trim();
  }

  String getValueForKeyFromMap(String key,
      {String fallback = "", required Map<String, dynamic> arrLocalMap}) {
    return arrLocalMap[key] is String ? arrLocalMap[key] as String : '';
  }


  Future<dynamic> loadRemoteConfigContent({
    bool forceRefresh = false,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final shouldSync = await _shouldSyncRemoteConfig(prefs);
    if (!forceRefresh &&
        !shouldSync &&
        prefs.containsKey(_remoteConfigCacheKey)) {
      final cachedStr = prefs.getString(_remoteConfigCacheKey);
      if (cachedStr != null && cachedStr.isNotEmpty) {
        try {
          return Map<String, dynamic>.from(jsonDecode(cachedStr));
        } catch (e) {
          print("⚠️ Cache decode error, fallback to Firebase/asset: $e");
        }
      }
    }

    /// 2. Remote Config
    if (configKey != null) {
      try {
        final remoteData = await _fetchFromRemoteConfig();
        if (remoteData.isNotEmpty) {
          await _cacheRemoteConfigData(prefs, remoteData);
          return remoteData;
        }
      } catch (e) {
        print("❌ Remote Config fetch error: $e");
      }
    }

    /// 3. XML fallback
    if (xmlFilePath != null && xmlKeyName != null) {
      final xmlData = await _readFromXmlAssets();
      await _cacheRemoteConfigData(prefs, xmlData);
      return xmlData;
    }
    return {};
  }

  ///Remote Config
  Future<void> _cacheRemoteConfigData(
      SharedPreferences prefs, dynamic data) async {
    await prefs.setString(_remoteConfigCacheKey, jsonEncode(data));
    await prefs.setInt(
        _remoteConfigLastSyncKey, DateTime.now().millisecondsSinceEpoch);
  }

  ///Remote Config
  Future<bool> _shouldSyncRemoteConfig(SharedPreferences prefs) async {
    final currentTime = DateTime.now().millisecondsSinceEpoch;
    final lastSyncTime = prefs.getInt(_remoteConfigLastSyncKey) ?? 0;
    return currentTime - lastSyncTime > _syncIntervalMillis;
  }
  ///4.Remote config method
  Future<dynamic> _fetchFromRemoteConfig() async {
    final remoteConfig = FirebaseRemoteConfig.instance;
    await remoteConfig.fetchAndActivate();

    final rawConfig = remoteConfig.getString(configKey!);
    print("🔍 Remote Config [$configKey]: $rawConfig");

    try {
      dynamic parsed = jsonDecode(rawConfig);

      // If wrapped in defaultValue -> value (as string)
      if (parsed is Map<String, dynamic> &&
          parsed.containsKey('defaultValue') &&
          parsed['defaultValue'] is Map &&
          parsed['defaultValue']['value'] is String) {
        final nestedRaw = parsed['defaultValue']['value'];
        parsed = jsonDecode(nestedRaw);
      }

      return parsed;
    } catch (e) {
      print("❌ Failed to parse Remote Config [$configKey]: $e");
      return {};
    }
  }

  ///5. Get XML data method
  Future<Map<String, dynamic>> _readFromXmlAssets() async {
    try {
      final rawXml = await rootBundle.loadString(xmlFilePath!);
      final document = XmlDocument.parse(rawXml);
      final entries = document.findAllElements('entry');

      for (var entry in entries) {
        final key = entry.findElements('key').first.text;
        if (key == xmlKeyName) {
          final value = entry.findElements('value').first.text;
          final List<dynamic> jsonList = jsonDecode(value);
          return {
            for (var item in jsonList)
              if (item['key'] != null && item['value'] != null)
                item['key']: item['value']
          };
        }
      }
      return {};
    } catch (e) {
      print("❌ XML asset read error: $e");
      return {};
    }
  }
}
