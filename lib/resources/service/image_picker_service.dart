import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ImagePickerService {

  File? pickedImage;
  ImagePicker imagePicker = ImagePicker();

  Future<void> pickImageFromGallery() async{
    final XFile? file = await imagePicker.pickImage(source: ImageSource.gallery);
    if(file!= null){
      pickedImage = File(file.path);
    }
  }

  Future<void> pickImageFromCamera() async{
    final XFile? file = await imagePicker.pickImage(source: ImageSource.camera);
    if(file!= null){
      pickedImage = File(file.path);
    }
  }
  
}