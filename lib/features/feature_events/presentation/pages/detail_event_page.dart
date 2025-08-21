import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_events/domain/domain.dart';
import 'package:santoto/features/feature_events/presentation/presentation.dart';

class DetailEventPage extends StatefulWidget {
  final Event event;
  static const String routeName = 'detail_event';
  const DetailEventPage({super.key, required this.event});

  @override
  State<DetailEventPage> createState() => _DetailEventPageState();
}

class _DetailEventPageState extends State<DetailEventPage> {

  late EventProvider eventProvider;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      eventProvider.detailEvent = null;
      eventProvider.getDetailEventService(
          showError: (error){}, idEvent: widget.event.id);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    eventProvider = Provider.of<EventProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.backGround,
      body: SafeArea(top: false, child: _body()),
    );
  }

  Widget _body(){
    return Stack(
      children: [
        Column(
          children: [
            Expanded(child: SingleChildScrollView(
              child: Column(
                children: [
                  HeaderSimpleBack(title: "live_each".tr(),
                      subTitle: "santoto_event".tr(), nameModule: eventProvider.detailEvent?.name??""),
                  const SizedBox(height: 24),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(eventProvider.detailEvent?.image??"",width: double.infinity,height: 191,fit: BoxFit.cover,
                          errorBuilder: (_,__,___){
                            return PlaceHolderImage(width: double.infinity, height: 191);
                          },),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              "${"date".tr()}:",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              Utils().dateFormatPattern(eventProvider.detailEvent?.eventDateInit??"", "dd/MM/yyyy"),
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              "${"schedule_hour".tr()}:",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "${eventProvider.detailEvent?.timeInit??""} - ${eventProvider.detailEvent?.timeFinish??""}",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              "${"place".tr()}:",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              eventProvider.detailEvent?.address??"",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              "${"organizer".tr()}:",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              eventProvider.detailEvent?.organizer??"",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _buildIntendedTo(),
                        const SizedBox(height: 16),
                        Text(
                          eventProvider.detailEvent?.description??"",
                          style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                        ),
                        const SizedBox(height: 24),
                        Center(
                          child: SizedBox(
                            width: 150,
                            child: CustomButton(action: _assist, title: eventProvider.detailEvent?.button == "" ? "assist".tr()
                              : Utils().upperFirstCase(eventProvider.detailEvent?.button??""),paddingVertical: 5,),
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  )
                ],
              ),
            ))
          ],
        ),
        Visibility(
          visible: eventProvider.isLoading,
          child: LoadingProgress(),
        )
      ],
    );
  }

  Widget _buildIntendedTo(){
    if(eventProvider.detailEvent?.intendedTo == "") return Container();
    return Row(
      children: [
        Text(
          "${"directed_to".tr()}:",
          style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            Utils().parserStringList(eventProvider.detailEvent?.intendedTo??"").map((item)=> item.tr()).
            join(', '),
            style:TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
          )
        ),
      ],
    );
  }

  _assist(){
    Utils().goToPageWeb(eventProvider.detailEvent?.url??"", context);
  }
}
