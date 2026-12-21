import 'package:get_it/get_it.dart';

import '../logic/app_cubit/app_cubit.dart';

final GetIt getIt = GetIt.instance;

/// Registers app-level dependencies.
/// Add feature cubits here as screens are implemented.
Future<void> setupGetIt() async {
  getIt.registerLazySingleton<AppCubit>(AppCubit.new);
}
