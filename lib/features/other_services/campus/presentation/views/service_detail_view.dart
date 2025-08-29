import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../../../config/theme/app_colors.dart';
import '../../../../../config/theme/text_styles.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/loading_progress.dart';
import '../../../../../core/widgets/custom_sliver_appBar.dart';
import '../../../../../core/widgets/header_simple_back.dart';
import '../providers/services_of_campus_provider.dart';
import '../widgets/item_info_with_icon.dart';
import '../../di/di.dart';

class ServiceDetailView extends StatefulWidget {
  static const String routeName = 'service_detail';
  
  final int serviceId;
  
  const ServiceDetailView({
    super.key,
    required this.serviceId,
  });

  @override
  State<ServiceDetailView> createState() => _ServiceDetailViewState();
}

class _ServiceDetailViewState extends State<ServiceDetailView> {
  final ServicesOfCampusProvider _provider = campusLocator<ServicesOfCampusProvider>();
  final RefreshController _refreshController = RefreshController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _provider.getServiceDetail(widget.serviceId);
    });
  }

  @override
  void dispose() {
    // Limpiar el detalle cuando se cierre la vista
    _provider.clearServiceDetail();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ServicesOfCampusProvider>.value(
      value: _provider,
      child: Scaffold(
        backgroundColor: AppColors.backGround,
        body: SafeArea(
          top: false,
          child: Consumer<ServicesOfCampusProvider>(
            builder: (context, provider, child) {
            return Stack(
              children: [
                CustomSliverAppbar(
                  expandHeight: 270,
                  header: HeaderSimpleBack(
                    title: "${'welcome'.tr()},",
                    subTitle: "Juan Felipe",
                    nameModule: provider.selectedServiceDetail?.name ?? "Detalle del servicio",
                  ),
                  calculateCollapsed: (isCollapse) => true,
                  controllerRefresh: _refreshController,
                  onLoading: () {},
                  pullRefresh: () {},
                  enablePullUp: false,
                  pinned: true,
                  title: Container(
                    padding: const EdgeInsets.only(top: 5, bottom: 5),
                    child: Text(
                      provider.selectedServiceDetail?.name ?? "Detalle del servicio",
                      style: TextStyles.poppins(
                        size: 18,
                        color: AppColors.bluePrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  boxAdapters: [
                    SliverToBoxAdapter(
                      child: provider.selectedServiceDetail != null
                          ? _buildServiceDetail(provider.selectedServiceDetail!)
                          : _buildEmptyState(),
                    ),
                  ],
                ),
                if (provider.isLoadingDetail)
                 LoadingProgress(),
              ],
            );
          },
        ),
      ),
      )   
    );
  }

  Widget _buildServiceDetail(detail) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          // Imagen del servicio
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                detail.imageUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: AppColors.gray3,
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.blueThird,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColors.gray3,
                    child: const Icon(
                      Icons.image_not_supported,
                      color: AppColors.blueThird,
                      size: 50,
                    ),
                  );
                },
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Información principal
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Text(
                detail.description,
                style: TextStyles.poppins(
                  size: 14,
                  color: AppColors.blueFour,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.justify,
              ),
              
              const SizedBox(height: 20),
              
              // Información de contacto y ubicación
              ItemInfoWithIcon(
                title: 'Horario',
                value: detail.schedule,
              ),
              
              const SizedBox(height: 16),
              
              ItemInfoWithIcon(
                title: 'Ubicación',
                value: detail.location,
              ),
              
              const SizedBox(height: 24),
              
              // Contenedor inferior con la URL
              Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.bluePrimary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Conoce más ingresando a:',
                        style: TextStyles.poppins(
                          size: 14,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      GestureDetector(
                        onTap: () => _launchUrl(detail.websiteUrl),
                        child: Text(
                          detail.websiteUrl,
                          style: TextStyles.poppins(
                            size: 14,
                            color: AppColors.blueThird,
                            fontWeight: FontWeight.w400,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ],
      ),
    );
  }



  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            "assets/svg/ic_search_empty.svg",
            width: 80,
            height: 80,
            colorFilter: const ColorFilter.mode(
              AppColors.blueThird,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "No se pudo cargar la información del servicio",
            style: TextStyles.poppins(
              size: 16,
              color: AppColors.bluePrimary,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            "Por favor, intenta nuevamente",
            style: TextStyles.poppins(
              size: 14,
              color: AppColors.blueFour,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    try {
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        _showErrorSnackBar('No se pudo abrir el enlace');
      }
    } catch (e) {
      _showErrorSnackBar('Error al abrir el enlace');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }
}