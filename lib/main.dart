import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app_config.dart';
import 'logger.dart';
import 'src/core/licenses.dart';
import 'src/external/provider_ext.dart';
import 'src/external/provider_failure_logger.dart';
import 'src/external/provider_lifecycle_logger.dart';
import 'src/ui/app.dart';

void main() async {
  //
  WidgetsFlutterBinding.ensureInitialized();
  await AppConfig.instance.load();
  registerLicenses();
  configureLogging();
  log.info(() => 'calling runApp');
  runApp(
    const ProviderScope(
      retry: neverRetry,
      observers: [ProviderLifecycleLogger(), ProviderFailureLogger()],
      child: App(),
    ),
  );
  //
}
