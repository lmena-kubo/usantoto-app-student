import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../config/theme/theme.dart';
import 'image_picker_handler.dart';

class ImagePickerDialog extends StatelessWidget {
  ImagePickerHandler _listener;
  AnimationController? _controller;
  late BuildContext context;

  ImagePickerDialog(this._listener, this._controller, {Key? key}) : super(key: key);

  Animation<double>? _drawerContentsOpacity;
  Animation<Offset>? _drawerDetailsPosition;

  bool statePermissionsPhotos = false;
  bool statePermissionsGallery = false;


  void initState() {
    _drawerContentsOpacity = CurvedAnimation(
      parent: ReverseAnimation(_controller!),
      curve: Curves.fastOutSlowIn,
    );
    _drawerDetailsPosition =  Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: Offset.zero,
    ).animate( CurvedAnimation(
      parent: _controller!,
      curve: Curves.fastOutSlowIn,
    ));
  }

  getImage(BuildContext context) {
    if (_controller == null ||
        _drawerDetailsPosition == null ||
        _drawerContentsOpacity == null) {
      return;
    }
    _controller?.forward();
    showDialog(
      context: context,
      builder: (BuildContext context) => SlideTransition(
        position: _drawerDetailsPosition!,
        child: FadeTransition(
          opacity:  ReverseAnimation(_drawerContentsOpacity!),
          child: this,
        ),
      ),
    );
  }

  void dispose() {
    _controller!.dispose();
  }

  startTime() async {
    var _duration =  const Duration(milliseconds: 200);
    return  Timer(_duration, navigationPage);
  }

  void navigationPage() {
    Navigator.pop(context);
  }

  dismissDialog() {
    _controller!.reverse();
    startTime();
  }

  @override
  Widget build(BuildContext context) {
    this.context = context;
    return Material(
        type: MaterialType.transparency,
        child: Opacity(
          opacity: 1.0,
          child: FlipInY(
            child: Center(
                child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 30),
                    width: double.infinity,
                    child: Container(
                      margin: const EdgeInsets.only(top: 30),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        color: Colors.white,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Align(
                              alignment: Alignment.centerRight,
                              child: GestureDetector(
                                child: const SizedBox(
                                  width: 30,
                                  height: 30,
                                  child:Icon(
                                    Icons.close,
                                    size: 25,
                                    color: AppColors.bluePrimary,
                                  ),
                                ),
                                onTap: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                            /*Text(
                              'upload_photo',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 15,
                                fontFamily: Strings.fontBold,
                                color: ColorsApp.blackBg,
                              ),
                            ).tr(),*/
                            const SizedBox(height: 15),
                            _btnCustom("gallery".tr(),
                                    () {
                                  statePermissionsPhotos = false;
                                  statePermissionsGallery = true;
                                  validateGallery();

                                }),
                            _btnCustom("camera".tr(), () {
                              statePermissionsPhotos = true;
                              statePermissionsGallery = false;
                              validateCamera();
                            }),
                          ],
                        ),
                      ),
                    ))),
          ),
        ));
  }

  validateCamera() async {
    final status = await Permission.camera.request();
    validateStatusPermission(status);
  }

  validateGallery() async {

    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        final status = await Permission.storage.request();
        validateStatusPermission(status);
        /// use [Permissions.storage.status]
      }  else {
        final status = await Permission.photos.request();
        validateStatusPermission(status);
        /// use [Permissions.photos.status]
      }
    }else{
      final status = await Permission.photos.request();
      validateStatusPermission(status);
    }
  }

  Widget _btnCustom(String nameBottom, Function action) {
    return GestureDetector(
      child: Container(
        width: 250,
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(20)),
            border: Border.all(color: AppColors.bluePrimary)
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              nameBottom,
              style: TextStyles.poppins(size: 22,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
            ),
          ),
        ),
      ),
      onTap: () {
        action();
      },
    );
  }

  validateStatusPermission(PermissionStatus status) async {
    switch(status) {
      case PermissionStatus.granted:
        if (statePermissionsPhotos) {
          _listener.openCamera();
        } else if (statePermissionsGallery) {
          _listener.openGallery();
        }
        break;
      case PermissionStatus.provisional:
        break;
      case PermissionStatus.denied:
        dismissDialog();
        break;
      case PermissionStatus.restricted:
        break;
      case PermissionStatus.permanentlyDenied:
        dismissDialog();
        break;
      case PermissionStatus.limited:
        if (true) {
          dismissDialog();
        }
        break;
    }
  }
}
