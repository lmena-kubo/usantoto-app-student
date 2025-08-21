import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';
import 'package:santoto/features/feature_directory/directory.dart';
import 'package:santoto/features/feature_directory/domain/use_cases/use_case_get_directories.dart';
import 'package:santoto/features/feature_directory/presentation/presentation.dart';
import 'package:santoto/features/feature_events/data/data.dart';
import 'package:santoto/features/feature_events/domain/domain.dart';
import 'package:santoto/features/feature_events/presentation/presentation.dart';
import 'package:santoto/features/feature_home/feature_home.dart';
import 'package:santoto/features/feature_news/data/data.dart';
import 'package:santoto/features/feature_news/domain/datasources/remote_datasource_interface.dart';
import 'package:santoto/features/feature_news/domain/domain.dart';
import 'package:santoto/features/feature_news/domain/use_cases/use_case_get_detail_new.dart';
import 'package:santoto/features/feature_news/domain/use_cases/use_case_get_news.dart';
import 'package:santoto/features/feature_news/presentation/presentation.dart';
import 'package:santoto/features/feature_onboarding/login/domain/use_cases/use_case_get_roles.dart';
import 'package:santoto/features/feature_stereo/data/data.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';
import 'package:santoto/features/feature_stereo/domain/use_cases/use_case_get_campus_stream.dart';
import 'package:santoto/features/feature_stereo/domain/use_cases/use_case_get_source_by_campus.dart';
import 'package:santoto/features/feature_stereo/presentation/presentation.dart';
import 'package:santoto/features/feature_stereo/presentation/providers/source_provider.dart';

import 'core/core.dart';
import 'features/feature_onboarding/feature_onboarding.dart';
import 'features/feature_onboarding/login/presentation/providers/login_provider.dart';

GetIt locator = GetIt.instance;

Future dependencyInjection() async {
  _setNetworkInfo();
  _registerAuth();
  _setUpDataSources();
  _setUpRepositories();
  _setUpUseCasesOnboarding();
  _setUpUseCasesEvent();
  _setUpUseCasesStereo();
  _setUpUseCaseNews();
  _setUpUseCaseDirectory();
  _setUpProviders();
}

_setUpDataSources(){
  locator.registerLazySingleton<LoginDatasourceInterface>(
        () => LoginDataSourceImpl(),
  );

  locator.registerLazySingleton<EventDatasourceInterface>(
        () => EventDataSourceImpl(),
  );

  locator.registerLazySingleton<StereoDatasourceInterface>(
        () => StereoDataSourceImpl(),
  );

  locator.registerLazySingleton<DirectoryDatasourceInterface>(
        () => DirectoryDataSourceImpl(),
  );
  locator.registerLazySingleton<NewsDatasourceInterface>(
        () => NewsDataSourceImpl(),
  );
}

_setUpRepositories() {
  locator.registerLazySingleton<LoginRepositoryInterface>(
        () => LoginRepositoryImpl(
      dataSource: locator(),
      netWorkInfo: locator(),
    ),
  );
  locator.registerLazySingleton<EventRepositoryInterface>(
        () => EventRepositoryImpl(
      dataSource: locator(),
      netWorkInfo: locator(),
    ),
  );

  locator.registerLazySingleton<StereoRepositoryInterface>(
        () => StereoRepositoryImpl(
      dataSource: locator(),
      netWorkInfo: locator(),
    ),
  );
  locator.registerLazySingleton<DirectoryRepositoryInterface>(
        () => DirectoryRepositoryImpl(
      dataSource: locator(),
      netWorkInfo: locator(),
    ),
  );

  locator.registerLazySingleton<NewsRepositoryInterface>(
        () => NewsRepositoryImpl(
      dataSource: locator(),
      netWorkInfo: locator(),
    ),
  );
}

_setUpUseCaseNews(){
  locator.registerSingleton<UseCaseGetNews>(
    UseCaseGetNews(repository: locator()),
  );

  locator.registerSingleton<UseCaseGetNewDetail>(
    UseCaseGetNewDetail(repository: locator()),
  );
}

_setUpUseCaseDirectory(){
  locator.registerSingleton<UseCaseGetDirectories>(
    UseCaseGetDirectories(repository: locator()),
  );
}

_setUpUseCasesStereo(){
  locator.registerSingleton<UseCaseGetSources>(
    UseCaseGetSources(repository: locator()),
  );

  locator.registerSingleton<UseCaseGetCampusStream>(
    UseCaseGetCampusStream(repository: locator()),
  );

  locator.registerSingleton<UseCaseGetSourceDetail>(
    UseCaseGetSourceDetail(repository: locator()),
  );

  locator.registerSingleton<UseCaseGetSourceByCampus>(
    UseCaseGetSourceByCampus(repository: locator()),
  );
}

_setUpUseCasesOnboarding(){
  locator.registerSingleton<UseCaseGenerateAccessToken>(
    UseCaseGenerateAccessToken(repository: locator()),
  );

  locator.registerSingleton<UseCaseLogin>(
    UseCaseLogin(repository: locator()),
  );

  locator.registerSingleton<UseCaseGetRoles>(
    UseCaseGetRoles(repository: locator()),
  );
}

_setUpUseCasesEvent(){

  locator.registerSingleton<UseCaseGetEvents>(
    UseCaseGetEvents(repository: locator()),
  );
  locator.registerSingleton<UseCaseGetEvenDetail>(
    UseCaseGetEvenDetail(repository: locator()),
  );

}


_setUpProviders(){

  locator.registerSingleton<LoginProvider>(
    LoginProvider(useCaseGenerateAccessToken: locator(),useCaseLogin: locator(),
      useCaseGetRoles: locator()
    ),
  );

  locator.registerSingleton<TourProvider>(
    TourProvider(),
  );

  locator.registerSingleton<EventProvider>(
    EventProvider(useCaseGetEvenDetail: locator(),
    useCaseGetEvents: locator()),
  );

  locator.registerSingleton<StereoProvider>(
    StereoProvider(useCaseGetSources: locator(),
    useCaseGetCampusStream: locator(),
    useCaseGetSourceByCampus: locator()),
  );

  locator.registerSingleton<SourceProvider>(
    SourceProvider(useCaseGetSources: locator(),
    useCaseGetSourceDetail: locator(),
    useCaseGetSourceByCampus: locator()),
  );

  locator.registerSingleton<HomeProvider>(
    HomeProvider(),
  );

  locator.registerSingleton<DirectoryProvider>(
    DirectoryProvider(useCaseGetDirectories: locator()),
  );
  locator.registerSingleton<NewsProvider>(
    NewsProvider(useCaseGetNewDetail: locator(),
        useCaseGetNews: locator()),

  );
}

_setNetworkInfo(){
  locator.registerLazySingleton<NetWorkInfo>(
        () => NetWorkInfoImpl(
      connectionChecker: locator(),
    ),
  );

  locator.registerLazySingleton(() => InternetConnectionChecker.instance);
}

_registerAuth(){
  locator.registerLazySingleton(
        () => AuthProvider(),
  );
}

