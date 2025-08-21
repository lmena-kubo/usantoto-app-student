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

  final _nameController = TextEditingController();
  final _identityController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      directoryProvider.getDataContactService(
          showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
          after: _initData
      );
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
                      controller: _nameController,
                      borderRadius: 20,
                      fillColor: AppColors.gray3,
                  ),
                  const SizedBox(height: 16),

                  _titleInput(iconData: Ionicons.mail, title: "email_electronic".tr()),
                  CustomTextField(
                    hintText: "email_electronic".tr(),
                    enabled: false,
                    controller: _emailController,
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
                    controller: _identityController,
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
                    controller: _phoneController,
                    borderRadius: 20,
                  ),

                  const SizedBox(height: 16),

                  _titleInput(iconData: Icons.message, title: "subject".tr()),
                  CustomTextField(
                    hintText: "subject".tr(),
                    showUnderlineBorder: false,
                    controller: _subjectController,
                    borderRadius: 20,
                  ),

                  const SizedBox(height: 16),

                  _titleInput(iconData: Ionicons.mail_open, title: "message".tr()),
                  CustomTextField(
                    hintText: "write_request".tr(),
                    maxLines: 7,
                    minLines: 5,
                    showUnderlineBorder: false,
                    controller: _messageController,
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
  _send(){
    ParamsCrateContact params = ParamsCrateContact(
        subject: _subjectController.text,
        message: _messageController.text,
        dependencyId: widget.directory.id
    );

    Map<String,dynamic> validateFields = directoryProvider.validateFieldsRequest(params);
    if(validateFields["success"]){
      directoryProvider.createRequestService(
          showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
          after: (){
            Utils().showSnackBar(context, message: "success_request".tr());
            Future.delayed(const Duration(seconds: 1)).then((_){
              if(mounted)context.pop();
            });
          }, params: params);
    }else{
      Utils().showSnackBar(context, message: validateFields["message"],fromError: true);
    }
  }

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
    _nameController.text = directoryProvider.dataContactUser?.fullname??"";
    _identityController.text = directoryProvider.dataContactUser?.identification??"";
    _emailController.text =  directoryProvider.dataContactUser?.email??"";
    _phoneController.text = directoryProvider.dataContactUser?.phoneNumber??"";
  }
}
