
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:santoto/features/feature_directory/directory.dart';
import 'package:santoto/features/feature_directory/presentation/pages/pages.dart';
import 'package:santoto/features/feature_events/domain/entities/entities.dart';
import 'package:santoto/features/feature_events/event.dart';
import 'package:santoto/features/feature_events/presentation/pages/detail_event_page.dart';
import 'package:santoto/features/feature_home/feature_home.dart';
import 'package:santoto/features/feature_news/new.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';
import 'package:santoto/features/feature_stereo/presentation/pages/detail_source_page.dart';
import 'package:santoto/features/feature_stereo/presentation/pages/pages.dart';
import 'package:santoto/features/feature_stereo/presentation/pages/podcast_page.dart';
import '../../features/feature_onboarding/feature_onboarding.dart';
import '../../features/virtual_tours/virtual_tours.dart';

import '../../core/core.dart';

import '../../features/other_services/campus/campus.dart';
import '../config.dart';


class AppRoutes {
  static const String splash = '/';
  static const String tour = '/tour';
  static const String login = '/login';
  static const String main = '/main';
  static const String detailEvent = '/detail_event';
  static const String events = '/events';
  static const String stereo = '/stereo';
  static const String podcast = '/podcast';
  static const String program = '/program';
  static const String detailSourceStereo = '/detail_source';
  static const String directory = '/directory';
  static const String news = '/news';
  static const String detailNew = '/detail_new';
  static const String contactPage = '/contact_page';
  static const String directoryDetail = '/detail_directory';
  static const String campus = '/campus';
  static const String servicesOfCampus = '/services_of_campus';
  static const String serviceDetail = '/service_detail/:id';
  static const String virtualTours = '/virtual_tours';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  redirect: (context,state){
      state.matchedLocation;
      final currentAuthState = context.read<AuthProvider>().authStates;
      final isGoingTo = state.matchedLocation;
      return RouterHandle.onNavigate(isGoingTo, currentAuthState);
  },
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      name: SplashPage.routeName,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: AppRoutes.tour,
      name: TourPage.routeName,
      builder: (context, state) => const TourPage(),
    ),
    GoRoute(
      path: AppRoutes.main,
      name: MainPage.routeName,
      builder: (context, state) => const MainPage(),
    ),
    GoRoute(
      path: AppRoutes.login,
      name: LoginPage.routeName,
      pageBuilder: (context, state) => _transitionSlide(context,state, LoginPage()),
    ),
    GoRoute(
      path: AppRoutes.campus,
      name: CampusView.routeName,
      builder: (context, state) => const CampusView(),
    ),
    GoRoute(
      path: AppRoutes.servicesOfCampus,
      name: ServicesOfCampusView.routeName,
      builder: (context, state){
        final campus = state.extra as Campus;
        return ServicesOfCampusView(campus: campus);
      },
    ),
    GoRoute(
      path: AppRoutes.serviceDetail,
      name: ServiceDetailView.routeName,
      builder: (context, state){
        final id = int.parse(state.pathParameters['id']!);
        return ServiceDetailView(serviceId: id);
      },
    ),
    GoRoute(
      path: AppRoutes.virtualTours,
      name: VirtualToursView.routeName,
      builder: (context, state) => const VirtualToursView(),
    ),

    GoRoute(
      path: AppRoutes.events,
      name: EventsPage.routeName,
      pageBuilder:(context, state){
        final data = state.extra as Map<String, dynamic>;
        bool enableBack = data['enableBack']??false;
        return _transitionSlide(context,state, EventsPage(enableBack: enableBack));
      }
    ),
    GoRoute(
        path: AppRoutes.detailEvent,
        name: DetailEventPage.routeName,
        pageBuilder:(context, state){
          final data = state.extra as Map<String, dynamic>;
          Event event = data['event'];
          return _transitionSlide(context,state, DetailEventPage(event:event));
        }
    ),
    GoRoute(
        path: AppRoutes.stereo,
        name: StereoPage.routeName,
        pageBuilder:(context, state)=>_transitionSlide(context,state, StereoPage())
    ),
    GoRoute(
        path: AppRoutes.podcast,
        name: PodcastPage.routeName,
        pageBuilder:(context, state){
          final data = state.extra as Map<String, dynamic>;
          Campus? campus = data['campus'];
          return _transitionSlide(context,state, PodcastPage(campus:campus));
        }
    ),
    GoRoute(
        path: AppRoutes.program,
        name: ProgramsPage.routeName,
        pageBuilder:(context, state){
          final data = state.extra as Map<String, dynamic>;
          Campus? campus = data['campus'];
          return _transitionSlide(context,state, ProgramsPage(campus:campus));
        }
    ),
    GoRoute(
        path: AppRoutes.detailSourceStereo,
        name: DetailSourcePage.routeName,
        pageBuilder:(context, state){
          final data = state.extra as Map<String, dynamic>;
          SourceStereo source = data['source'];
          String flagSource = data['flagSource'];
          Campus campus = data['campus'];
          return _transitionSlide(context,state, DetailSourcePage(source:source,campus: campus,flagSource: flagSource,));
        }
    ),
    GoRoute(
        path: AppRoutes.directory,
        name: DirectoryPage.routeName,
        pageBuilder:(context, state)=>_transitionSlide(context,state, DirectoryPage())
    ),
    GoRoute(
        path: AppRoutes.news,
        name: NewsPage.routeName,
        pageBuilder:(context, state)=>_transitionSlide(context,state, NewsPage())
    ),
    GoRoute(
        path: AppRoutes.detailNew,
        name: DetailNewPage.routeName,
        pageBuilder:(context, state){
        final data = state.extra as Map<String, dynamic>;
        New notice = data['new'];
          return _transitionSlide(context,state, DetailNewPage(notice: notice));
        }
    ),
    GoRoute(
        path: AppRoutes.contactPage,
        name: ContactPage.routeName,
        pageBuilder:(context, state){
          final data = state.extra as Map<String, dynamic>;
          Directory directory = data['directory'];
          return _transitionSlide(context,state, ContactPage(directory:directory));
        }
    ),
    GoRoute(
        path: AppRoutes.directoryDetail,
        name: DetailDirectoryPage.routeName,
        pageBuilder:(context, state){
          final data = state.extra as Map<String, dynamic>;
          Directory directory = data['directory'];
          return _transitionSlide(context,state, DetailDirectoryPage(directory:directory));
        }
    )
  ],
);
//   return
CustomTransitionPage<void> _transitionSlide( BuildContext context, GoRouterState state,Widget child){
  return CustomTransitionPage<void>(
      key: state.pageKey,
      transitionDuration: const Duration(milliseconds: 300),
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Desde la derecha
        const end = Offset.zero;
        const curve = Curves.easeInOut;
        final tween = Tween<Offset>(begin: begin, end: end)
            .chain(CurveTween(curve: curve));
        final offsetAnimation = animation.drive(tween);
        return SlideTransition(
          position: offsetAnimation,
          child: child,
        );
      });
}
