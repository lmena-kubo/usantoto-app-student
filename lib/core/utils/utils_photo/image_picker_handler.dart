import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import 'image_picker_dialog.dart';

class ImagePickerHandler {
  late ImagePickerDialog imagePicker;
  AnimationController? _controller;
  ImagePickerListener _listener;



  ImagePickerHandler(this._listener, this._controller);

  openCamera() async {
    imagePicker.dismissDialog();
    var image = await ImagePicker.platform.getImageFromSource(source: ImageSource.camera);
    cropImageFile(File(image?.path??''));
  }

  openGallery() async {
    imagePicker.dismissDialog();
    var image = await ImagePicker.platform.getImageFromSource(source: ImageSource.gallery);
    cropImageFile(File(image?.path??''));
  }


  void init() {
    imagePicker = ImagePickerDialog(this, _controller);
    imagePicker.initState();
  }



  Future cropImageFile(File image) async {
    var croppedFile = await ImageCropper.platform.cropImage(
      sourcePath: image.path,
      compressQuality: 30,
    );
    _listener.userImage(File(croppedFile?.path??''));
  }

  showDialog(BuildContext context) {
    imagePicker.getImage(context);
  }
}

abstract class ImagePickerListener {
  userImage(File? image);
}

mixin ImagePickerMixin {
  void pickImage() {
    // Implementación para elegir una imagen
    print('Elige una imagen');
  }
}
