import 'dart:io';
import 'package:env_reader/env_reader.dart';

const openWeatherApiKey = "OPEN_WEATHER_API_KEY";

class Config {
  final Map<String, ConfigEntry> entries;

  Config(): entries = {};

  Future<void> load() async {
    await Env.load(
      EnvFileLoader(File('.env'))
    );

    final entriesToLoad = [openWeatherApiKey];

    for (final entry in entriesToLoad) {
      entries.putIfAbsent(entry, () => ConfigEntry(entry, Env.read<String>(entry)));
    }
  }

  ConfigEntry? getConfigEntry(String name) {
    if (entries.isEmpty) throw ConfigEntryException("config entry list is empty");
    return entries[name];
  }
}

class ConfigEntryException extends FormatException {
  ConfigEntryException(super.message);

  @override
  String toString() {
    return "NoConfigEntryInConfigEntries: $message";
  }
}

class ConfigEntry {
  late String name;

  late Object? value;

  ConfigEntry(this.name, this.value);
}

