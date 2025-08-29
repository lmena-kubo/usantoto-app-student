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
import 'package:santoto/features/virtual_tours/di/di.dart';
import 'package:santoto/core/auth/user_provider.dart';
import '../../../../dependency_injection.dart';

import '../../../other_services/campus/campus.dart';
import '../../virtual_tours.dart';

class VirtualToursView extends StatefulWidget {
  static const String routeName = 'virtual_tours';
  const VirtualToursView({super.key});

  @override
  State<VirtualToursView> createState() => _VirtualToursViewState();
}

class _VirtualToursViewState extends State<VirtualToursView> {
  final RefreshController _refreshController = RefreshController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Cargar datos del usuario
    WidgetsBinding.instance.addPostFrameCallback((_) {
      locator<UserProvider>().loadUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<VirtualToursProvider>.value(value: virtualToursLocator<VirtualToursProvider>()),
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
                      nameModule: "Recorridos virtuales",
                      imageModule: 'ic_target.svg',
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
                          onChange: (value) => context.read<VirtualToursProvider>().filterTours(value),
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
                            "Recorridos disponibles",
                            style: TextStyles.poppins(
                              size: 18,
                              color: AppColors.bluePrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Consumer<VirtualToursProvider>(
                            builder: (context, provider, child) {
                              return ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: provider.filteredToursCount,
                                itemBuilder: (context, index) {
                                  final campus = provider.getTourByIndex(index);
                                  return ItemVirtualTour(
                                    tour: campus,
                                    onTap: () {
                                      _openVirtualTour(campus);
                                    },
                                  );
                                },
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

  void _openVirtualTour(Campus tour) {
    // Aquí se implementaría la navegación al recorrido virtual específico
    // Por ahora, solo mostraremos un mensaje
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Iniciando recorrido virtual de ${tour.name}')));
  }
}
