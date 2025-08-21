import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_directory/directory.dart';

class ContactPage extends StatefulWidget {
  static const String routeName = 'contact_page';
  final Directory directory;
  const ContactPage({super.key, required this.directory});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {

  late DirectoryProvider directoryProvider;

  final nameController = TextEditingController();
  final identityController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final subjectController = TextEditingController();
  final messageController = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      _initData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    directoryProvider = Provider.of<DirectoryProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.backGround,
      body: SafeArea(top: false, child:_body() ),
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
                nameModule: "contact".tr(),
                imageModule: 'ic_directory.svg'),
            const SizedBox(height: 5),
            Expanded(child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  const SizedBox(height: 13),
                  _titleInput(iconData: Ionicons.person, title: "names_lastnames".tr()),
                  CustomTextField(
                      hintText: "names_lastnames".tr(),
                      enabled: false,
                      controller: nameController,
                      borderRadius: 20,
                      fillColor: AppColors.gray3,
                  ),
                  const SizedBox(height: 16),

                  _titleInput(iconData: Ionicons.mail, title: "email_electronic".tr()),
                  CustomTextField(
                    hintText: "email_electronic".tr(),
                    enabled: false,
                    controller: emailController,
                    borderRadius: 20,
                    fillColor: AppColors.gray3,
                  ),

                  const SizedBox(height: 16),

                  _titleInput(iconData: Ionicons.id_card, title: "identification_number".tr()),
                  CustomTextField(
                    enabled: false,
                    fillColor: AppColors.gray3,
                    hintText: "identification_number".tr(),
                    textInputType: TextInputType.number,
                    showUnderlineBorder: false,
                    formatters: [FilteringTextInputFormatter.digitsOnly],
                    controller: identityController,
                    borderRadius: 20,
                  ),
                  const SizedBox(height: 16),
                  _titleInput(iconData: Ionicons.call, title: "phone".tr()),
                  CustomTextField(
                    hintText: "phone".tr(),
                    enabled: false,
                    fillColor: AppColors.gray3,
                    textInputType: TextInputType.number,
                    showUnderlineBorder: false,
                    formatters: [FilteringTextInputFormatter.digitsOnly,LengthLimitingTextInputFormatter(10)],
                    controller: phoneController,
                    borderRadius: 20,
                  ),

                  const SizedBox(height: 16),

                  _titleInput(iconData: Icons.message, title: "subject".tr()),
                  CustomTextField(
                    hintText: "subject".tr(),
                    showUnderlineBorder: false,
                    controller: subjectController,
                    borderRadius: 20,
                  ),

                  const SizedBox(height: 16),

                  _titleInput(iconData: Ionicons.mail_open, title: "message".tr()),
                  CustomTextField(
                    hintText: "write_request".tr(),
                    maxLines: 7,
                    minLines: 5,
                    showUnderlineBorder: false,
                    controller: messageController,
                    borderRadius: 20,
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ))
          ],
        ),
        Visibility(
            visible: MediaQuery.of(context).viewInsets.bottom==0,
            child: Positioned(
              left: 0,
                bottom: 0,
                right: 0,
                child: Container(
              width: double.infinity,
              padding: EdgeInsets.only(left: 32,right:32,bottom: 20,top: 3),
              color: AppColors.backGround,
              child: Row(
                children: [
                  Expanded(
                    child: CustomButton(action: _cancel, title: "cancel".tr(),
                    bgColor: AppColors.gray3,textColor: Colors.black,),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: CustomButton(action: _send, title: "send".tr(),
                      bgColor: AppColors.blueThird,textColor: Colors.white,),
                  )
                ],
              ),
            ))),
        Visibility(
            visible: directoryProvider.isLoading,
            child: LoadingProgress()
        )
      ],
    );
  }

  _cancel(){
    context.pop();
  }
  _send(){}

  Widget _titleInput({required IconData iconData, required String title}){
    return Column(
      children: [
        Row(
          children: [
            Icon(
              iconData,
              size: 25,
              color: AppColors.bluePrimary,
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Text(
                title,
                style: TextStyles.poppins(size: 15,fontWeight: AppFonts.semiBold,
                    color: AppColors.bluePrimary)
              ),
            )
          ],
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  _initData(){
    nameController.text = directoryProvider.user?.fullname??"";
    identityController.text = directoryProvider.user?.identification??"";
    emailController.text =  directoryProvider.user?.email??"";
    phoneController.text = directoryProvider.user?.phoneNumber??"";
  }
}
