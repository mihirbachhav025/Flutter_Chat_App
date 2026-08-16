import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class USerImagePicker extends StatefulWidget {
  const USerImagePicker(this.imagePickFn, {Key key}) : super(key: key);

  final void Function(File pickedImage) imagePickFn;

  @override
  _USerImagePickerState createState() => _USerImagePickerState();
}

class _USerImagePickerState extends State<USerImagePicker> {
  File _pickedImage;

  Future<void> _pickImage() async {
    final pickedImage = await ImagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: 50,
      maxWidth: 150,
    );

    if (pickedImage == null) {
      return;
    }

    setState(() {
      _pickedImage = pickedImage;
    });

    widget.imagePickFn(pickedImage);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundImage:
              _pickedImage != null ? FileImage(_pickedImage) : null,
          child: _pickedImage == null
              ? const Icon(Icons.person, size: 40)
              : null,
        ),
        TextButton(
          onPressed: _pickImage,
          child: const Text('Add profile picture'),
        ),
      ],
    );
  }
}