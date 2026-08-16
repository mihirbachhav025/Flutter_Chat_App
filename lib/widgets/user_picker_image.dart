import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class USerImagePicker extends StatefulWidget {
  final Function(File pickedImage) imagePickFn;
  USerImagePicker(this.imagePickFn);
  @override
  _USerImagePickerState createState() => _USerImagePickerState();
}

class _USerImagePickerState extends State<USerImagePicker> {
  File _pickedImage;
  void _pickImage() async {
    final pickedImageFile = await ImagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: 50,
      maxWidth: 150,
    );
    setState(() {
      _pickedImage = pickedImageFile;
      widget.imagePickFn(_pickedImage);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Column(
      children: <Widget>[
        CircleAvatar(
          backgroundImage:
              _pickedImage != null ? FileImage(_pickedImage) : null,
          radius: 40,
          backgroundColor: Colors.grey,
        ),
        TextButton.icon(
            onPressed: _pickImage,
            icon: const Icon(Icons.photo_camera),
            label: const Text('Enter Profile Image')),
      ],
    ));
  }
}
