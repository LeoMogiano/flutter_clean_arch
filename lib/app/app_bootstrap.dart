import 'dart:async';
import 'dart:developer' as dev;
import 'dart:io';

import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:my_app/app/app_config.dart';
import 'package:my_app/app/injection.dart';
import 'package:my_app/core/i18n/strings.g.dart';
import 'package:my_app/core/services/bloc_observer.dart';
import 'package:path_provider/path_provider.dart';

Future<void> bootstrap(Widget Function() builder) async {
  const tag = 'BOOT';
  dev.log('⚙️ Bootstrapping app', name: tag);

  assert(() {
    Bloc.observer = AppBlocObserver();
    return true;
  }(), 'Setting BlocObserver for debugging');

  await AppConfig.load();
  await injection();

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory((await getApplicationSupportDirectory()).path),
  );

  if (Platform.isAndroid) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white,
        statusBarColor: Colors.white,
        statusBarBrightness: .dark,
        statusBarIconBrightness: .dark,
        systemNavigationBarIconBrightness: .dark,
      ),
    );
  }

  unawaited(LocaleSettings.useDeviceLocale());

  dev.log('🚀 App ready, launching', name: tag);
  runApp(
    TranslationProvider(
      child: DevicePreview(
        enabled: false,
        builder: (context) => builder(),
      ),
    ),
  );
}
