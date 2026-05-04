import 'dart:convert';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/services.dart';
import 'package:workex_jobs_flutter/model/remote_config_model.dart';

import 'package:xml/xml.dart';

final FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;

Future<void> setConfigSetting() async {
  await remoteConfig.setConfigSettings(
    RemoteConfigSettings(
      fetchTimeout: const Duration(seconds: 10),
      minimumFetchInterval: Duration.zero,
    ),
  );
  await remoteConfig.fetchAndActivate();
}

String getRemoteConfigValue(FirebaseRemoteConfig remoteConfig, String key) {
  return remoteConfig.getString(key) ?? '';
}

Future<List<SettingItem>> loadLanguageData() async {
  return (await languageRemoteConfig()).isNotEmpty
      ? await languageRemoteConfig()
      : await loadEnumLanguagesFromXml();
}


Future<List<SettingItem>> languageRemoteConfig() async {
  try {
    await setConfigSetting();

    final configRaw = remoteConfig.getString("app_languages");
    print("Raw Remote Config: $configRaw");

    final List<dynamic> decoded = jsonDecode(configRaw);

    return decoded.map((item) {
      try {
        return SettingItem.fromJson(item);
      } catch (e) {
        print("Error parsing item: $item\n$e");
        return null;
      }
    }).whereType<SettingItem>().toList();
  } catch (e) {
    print("Remote config fetch failed: $e");
    return [];
  }
}


Future<List<SettingItem>> loadEnumLanguagesFromXml() async {
  try {
    final rawXml = await rootBundle.loadString('assets/remote_config/remote_config_defaults.xml');
    final document = XmlDocument.parse(rawXml);
    final entries = document.findAllElements('entry');

    List<SettingItem> items = [];

    for (var entry in entries) {
      final key = entry.findElements('key').first.text;
      final value = entry.findElements('value').first.text;

      if (key == 'app_languages') {
        final List<dynamic> jsonData = jsonDecode(value);

        for (var lang in jsonData) {
          items.add(SettingItem(
            key: lang['key'] ?? '',
            title: lang['value'] ?? '',
            value: lang['default_value'] ?? '',
            imageUrl: lang['image_url'] ?? '',
            isVisible: true,
          ));
        }
      }
    }

    return items;
  } catch (e) {
    print('Error parsing enum_languages: $e');
    return [];
  }
}



