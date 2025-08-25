import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:santoto/features/feature_directory/directory.dart';

import '../../../../config/config.dart';
import '../../../../core/core.dart';

class DetailDirectoryPage extends StatefulWidget {
  final Directory directory;
  static const String routeName = 'detail_directory';
  const DetailDirectoryPage({super.key, required this.directory});

  @override
  State<DetailDirectoryPage> createState() => _DetailDirectoryPageState();
}

class _DetailDirectoryPageState extends State<DetailDirectoryPage> {

  late DirectoryProvider directoryProvider;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      directoryProvider.detailDirectory = null;
      directoryProvider.getDetailDirectoryService(
          showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
          idDirectory: widget.directory.id);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    directoryProvider = Provider.of<DirectoryProvider>(context);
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
            HeaderSimpleBack(
                title: "${"welcome".tr()},",
                subTitle: directoryProvider.user?.fullname??"",
                nameModule: Utils().upperFirstCase(directoryProvider.detailDirectory?.faculty?.name??"")
            ),
            const SizedBox(height: 5),
            Expanded(child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  const SizedBox(height: 13),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.only(left: 20,right: 20,top: 20,bottom: 9),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ItemInfoWithIcon(
                          title: "email_electronic".tr(),
                          value: directoryProvider.detailDirectory?.email??"",
                          image: "ic_email.svg",
                        ),
                        const SizedBox(height: 14),
                        ItemInfoWithIcon(
                          title: "contact2".tr(),
                          value: directoryProvider.detailDirectory?.phone??"",
                          image: "ic_contact.svg",
                          withImage: 23,
                          heightImage: 23,
                        ),
                        const SizedBox(height: 14),
                        ItemInfoWithIcon(
                          title: "link".tr(),
                          value: directoryProvider.detailDirectory?.url??"",
                          valueColor: AppColors.blueThird,
                          actionValue: ()=>Utils().goToPageWeb(directoryProvider.detailDirectory?.url??"", context),
                          image: "ic_link.svg",
                        ),
                        Visibility(
                          visible: directoryProvider.detailDirectory?.helpTypes.isNotEmpty??false,
                          child: Column(
                            children: [
                              const SizedBox(height: 14),
                              ItemInfoWithIcon(
                                title: "type_help".tr(),
                                value: Utils().upperFirstCase(directoryProvider.detailDirectory?.helpTypes.map((item)=> item.name).
                                join(', ')??"",),
                                actionValue: ()=>Utils().goToPageWeb(directoryProvider.detailDirectory?.url??"", context),
                                image: "ic_link.svg",
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 22),
                        CustomButton(
                            action: _consultDirectory,
                            title: "consult_directory".tr(),
                            bgColor: AppColors.blueThird,
                            textColor: Colors.white,
                            
                        )

                      ],
                    ),
                    
                  )
                ],
              ),
            ))
          ],
        ),
        Visibility(
            visible: directoryProvider.isLoading,
            child: LoadingProgress()
        )
      ],
    );
  }

  _consultDirectory(){
    Utils().goToPageWeb(directoryProvider.detailDirectory?.url??"", context);
  }

  
  
}
