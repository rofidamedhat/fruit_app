import 'package:get_it/get_it.dart';
import 'package:tharwat_fruits_hub/core/networking/data_base_service.dart';
import 'package:tharwat_fruits_hub/core/networking/firebase/firebase_auth_service.dart';
import 'package:tharwat_fruits_hub/core/networking/firebase/firebase_auth_service_implementation.dart';
import 'package:tharwat_fruits_hub/core/networking/firebase/firestore_service.dart';
import 'package:tharwat_fruits_hub/feature/auth/data/repos/auth_repo.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/login_cubit/cubit/login_cubit.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/sign_up_cubit/sign_up_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  getIt.registerLazySingleton<FirebaseAuthService>(
    () => FirebaseAuthServiceImpl()
  );
  getIt.registerLazySingleton<DataBaseService>(() => FirestoreService());
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepo(getIt(), getIt()),
  );

  getIt.registerFactory<SignUpCubit>(() => SignUpCubit(getIt()));
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt()));
}
