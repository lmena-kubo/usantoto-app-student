import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:santoto/config/theme/app_colors.dart';
import 'package:santoto/config/theme/text_styles.dart';
import 'package:santoto/core/widgets/custom_sliver_appBar.dart';
import 'package:santoto/core/widgets/custom_text_field.dart';
import 'package:santoto/core/widgets/header_simple_back.dart';
import 'package:santoto/features/other_services/campus/di/di.dart';
import 'package:santoto/features/other_services/campus/domain/entities/campus.dart';
import 'package:santoto/features/other_services/campus/presentation/providers/campus_providers.dart';
import 'package:santoto/features/other_services/campus/presentation/widgets/item_campus.dart';

class CampusView extends StatefulWidget {
  static const String routeName = 'campus';
  const CampusView({super.key});

  @override
  State<CampusView> createState() => _CampusViewState();
}

class _CampusViewState extends State<CampusView> {
  final RefreshController _refreshController = RefreshController();
  final TextEditingController _searchController = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    // Inicializar el provider si es necesario
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // No es necesario inicializar nada aquí ya que el provider
      // se inicializa automáticamente en su constructor
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CampusProvider>.value(
      value: campusLocator<CampusProvider>(),
      child: Scaffold(
        backgroundColor: AppColors.backGround,
        body: SafeArea(
          top: false,
          child: Stack(
          children: [
            CustomSliverAppbar(
              expandHeight: 270,
              header: HeaderSimpleBack(
                title: "${'welcome'.tr()},",
                subTitle: "Juan Felipe",
                nameModule: "campus.title".tr(),
                imageModule: 'ic_directory.svg',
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
                        onChange: (value) => context.read<CampusProvider>().filterCampus(value),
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
                          "campus.available_campus".tr(),
                          style: TextStyles.poppins(
                            size: 18,
                            color: AppColors.bluePrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Consumer<CampusProvider>(
                          builder: (context, provider, child) {
                            return ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: provider.filteredCampusCount,
                              itemBuilder: (context, index) {
                                final campus = provider.getCampusByIndex(index);
                                return ItemCampus(
                                  campus: campus,
                                  onTap: () {
                                    // Navegar a detalles del campus o acción deseada
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Seleccionaste ${campus.name}')),
                                    );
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
          ]
      ),
      ),
      ),
    );
  }
}
