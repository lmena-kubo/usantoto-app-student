import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:santoto/config/theme/app_colors.dart';
import 'package:santoto/config/theme/text_styles.dart';
import 'package:santoto/core/widgets/custom_sliver_appBar.dart';
import 'package:santoto/core/widgets/custom_text_field.dart';
import 'package:santoto/core/widgets/header_simple_back.dart';
import 'package:santoto/features/other_services/campus/di/di.dart';
import 'package:santoto/features/other_services/campus/presentation/providers/services_of_campus_provider.dart';
import 'package:santoto/features/other_services/campus/presentation/widgets/item_service_of_campus.dart';
import 'package:santoto/core/auth/user_provider.dart';
import '../../../../../dependency_injection.dart';
import 'service_detail_view.dart';

import '../../domain/entities/campus.dart';

class ServicesOfCampusView extends StatefulWidget {
  static const String routeName = 'services_of_campus';
  final Campus campus;

  const ServicesOfCampusView({super.key, required this.campus});

  @override
  State<ServicesOfCampusView> createState() => _ServicesOfCampusViewState();
}

class _ServicesOfCampusViewState extends State<ServicesOfCampusView> {
  final RefreshController _refreshController = RefreshController();
  final TextEditingController _searchController = TextEditingController();
  final ServicesOfCampusProvider _servicesProvider = campusLocator<ServicesOfCampusProvider>();

  @override
  void initState() {
    super.initState();
    // Inicializar el provider con el campus seleccionado
    _servicesProvider.setSelectedCampus(widget.campus.id);
    // Cargar datos del usuario
    WidgetsBinding.instance.addPostFrameCallback((_) {
      locator<UserProvider>().loadUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ServicesOfCampusProvider>.value(value: _servicesProvider),
        ChangeNotifierProvider<UserProvider>.value(value: locator<UserProvider>()),
      ],
      child: Scaffold(
        backgroundColor: AppColors.backGround,
        body: SafeArea(
          top: false,
          child: Stack(
            children: [
              CustomSliverAppbar(
                expandHeight: 270,
                header: Consumer<UserProvider>(
                  builder: (context, userProvider, child) {
                    return HeaderSimpleBack(
                      title: "${'welcome'.tr()},",
                      subTitle: userProvider.userName,
                      nameModule: widget.campus.name,
                    );
                  },
                ),
                calculateCollapsed: (isCollapse) => true,
                controllerRefresh: _refreshController,
                onLoading: () {},
                pullRefresh: () {},
                enablePullUp: false,
                pinned: true,
                title: Container(
                  padding: const EdgeInsets.only(top: 5, bottom: 5),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: SvgPicture.asset("assets/svg/ic_filter.svg", width: 25, height: 25),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: CustomTextField(
                          borderColor: AppColors.blueThird,
                          borderFocusColor: AppColors.blueThird,
                          hintText: "search".tr(),
                          onChange: (value) => context.read<ServicesOfCampusProvider>().filterServices(value),
                          showUnderlineBorder: false,
                          borderRadius: 20,
                          cursorColor: AppColors.blueThird,
                          textStyle: TextStyles.poppins(size: 16, color: AppColors.blueThird),
                          hintStyle: TextStyles.poppins(size: 16, color: AppColors.blueThird),
                          controller: _searchController,
                          suffixIcon: Icon(Ionicons.search_outline, size: 25, color: AppColors.blueThird),
                        ),
                      ),
                    ],
                  ),
                ),
                boxAdapters: [
                  SliverToBoxAdapter(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "campus.available_services".tr(),
                            style: TextStyles.poppins(
                              size: 18,
                              color: AppColors.bluePrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Consumer<ServicesOfCampusProvider>(
                            builder: (context, provider, child) {
                              return provider.filteredServicesCount > 0
                                  ? ListView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: provider.filteredServicesCount,
                                      itemBuilder: (context, index) {
                                        final service = provider.getServiceByIndex(index);
                                        return ItemServiceOfCampus(
                                          service: service,
                                          onTap: () {
                                            _navigateToServiceDetail(service.id);
                                          },
                                        );
                                      },
                                    )
                                  : Center(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const SizedBox(height: 40),
                                          SvgPicture.asset(
                                            "assets/svg/ic_search_empty.svg",
                                            width: 80,
                                            height: 80,
                                            colorFilter: const ColorFilter.mode(AppColors.blueThird, BlendMode.srcIn),
                                          ),
                                          const SizedBox(height: 16),
                                          Text(
                                            "campus.no_services_found".tr(),
                                            style: TextStyles.poppins(
                                              size: 16,
                                              color: AppColors.bluePrimary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToServiceDetail(int serviceId) {
    context.push('/service_detail/${serviceId.toString()}');
  }
}
