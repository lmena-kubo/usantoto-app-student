import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_events/presentation/presentation.dart';

import '../../../../config/config.dart';

class EventsPage extends StatefulWidget {
  const EventsPage({super.key});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {

  late EventProvider eventProvider;
  final _searchController = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){

    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    eventProvider = Provider.of<EventProvider>(context);
    return Scaffold(
      body: SafeArea(child: _body()),
      backgroundColor: AppColors.backGround,
    );
  }

  Widget _body(){
    return Stack(
      children: [
        Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                   _buildHeader(),
                   const SizedBox(height: 24),
                   Padding(
                     padding: const EdgeInsets.symmetric(horizontal: 20),
                     child: Column(
                       children: [
                         Row(
                           children: [
                             SvgPicture.asset("assets/svg/ic_filter.svg",width: 24,height: 24,),
                             const SizedBox(width: 16),
                             Expanded(
                               child: CustomTextField(
                                 hintText: "search".tr(),
                                 showUnderlineBorder: false,
                                 borderRadius: 20,
                                 cursorColor: AppColors.blueThird,
                                 textStyle: TextStyles.poppins(size: 16,color: AppColors.blueThird),
                                 hintStyle: TextStyles.poppins(size: 16,color: AppColors.blueThird.withValues(alpha: .7)),
                                 controller: _searchController,
                                 suffixIcon: Icon(Ionicons.search_outline,size: 25,color:AppColors.blueThird),
                               ),
                             ),
                           ],
                         ),
                         const SizedBox(height: 20),
                         ListView.builder(
                             itemCount: 10,
                             shrinkWrap: true,
                             padding: EdgeInsets.only(bottom: 50),
                             physics: const NeverScrollableScrollPhysics(),
                             itemBuilder: (context,index){
                               return ItemEvent(onSelect: _onSelectPage,);
                             })
                       ],
                     ),
                   )
                  ],
                ),
              ),
            )
          ],
        )
      ],
    );
  }

  _onSelectPage(){
    context.pushNamed(DetailEventPage.routeName);
  }

  Widget _buildHeader(){
    return  Stack(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.only(left: 32,right: 32,top: 160,bottom: 23),
          decoration: BoxDecoration(
              color: AppColors.bluePrimary,
              borderRadius: BorderRadius.only(bottomRight: Radius.circular(32),
                  bottomLeft: Radius.circular(32))
          ),
          child: Text(
            "find_all_activities",
            style: TextStyles.poppins(size: 16,color: Colors.white),
          ).tr(),
        ),
        HeaderHome(title: "schedule".tr(),subTitle: "app.name".tr(),
          bellColor: Colors.white,),
      ],
    );
  }
}
