import 'package:args/args.dart';
import 'package:args/command_runner.dart';
import 'package:cli/cli.dart' as cli;
import 'package:config/config.dart';

void main(List<String> arguments) async {
  var cfg = Config();
  await cfg.load();


  var runner = CommandRunner("forecast", "Forecast api of my application")
    ..addCommand(ForecastCommand())
    ..run(arguments);
}

class ForecastCommand extends Command {
  @override 
  final name = "forecast";

  @override 
  final description = "forecast for amount of days";

  ForecastCommand() {
    argParser.addOption("city", abbr: "c");
    argParser.addOption("days", abbr: "d");
    argParser.addOption("verbose", abbr: "v");
  }

  @override
  Future<int>? run() {
    final city = argResults?['city'] ?? 'unknown';
    print('Getting forecast for city: $city');
    print('Test');
    return Future.value(0); // Return exit code
  }
}
