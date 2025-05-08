import 'dart:io';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderContainer extends StatefulWidget {
  const HeaderContainer({Key? key, required this.onBackPressed})
      : super(key: key);

  final VoidCallback onBackPressed;

  @override
  _HeaderContainerState createState() => _HeaderContainerState();
}

class _HeaderContainerState extends State<HeaderContainer> {
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        final file = File(pickedFile.path);
        const int maxSizeInMB = 6; // Limit 6 mo
        final int fileSize = await file.length();

        if (fileSize > maxSizeInMB * 1024 * 1024) {
          // Image trop lourde
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("{max 6 Mo"),
            ),
          );
          return;
        }

        setState(() {
          _selectedImage = file;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(" $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250.h,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          // Top part (orange header)
          Container(
            height: 180.h,
            decoration: BoxDecoration(
              color: ColorsManager.primaryColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(50.r),
                bottomRight: Radius.circular(50.r),
              ),
            ),
            child: Center(
              child: Image.asset(
                'assets/images/png/logocontainer.png',
                color: ColorsManager.white,
                height: 80.h,
                width: 80.w,
              ),
            ),
          ),

          // Back button
          Positioned(
            top: 16.h,
            left: 16.w,
            child: IconButton(
              icon:
                  const Icon(Icons.arrow_back_ios, color: ColorsManager.white),
              onPressed: widget.onBackPressed,
            ),
          ),

          // Avatar circle with image or profile icon
          Positioned(
            top: 140.h, // Positioned to be well centered below the header
            child: GestureDetector(
              onTap: pickImage,
              child: Container(
                width: 90.w, // Avatar circle size
                height: 90.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorsManager.lightGray,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: ClipOval(
                  child: _selectedImage == null
                      ? Image.asset("assets/images/png/Profil.png")
                      : Image.file(_selectedImage!, fit: BoxFit.cover),
                ),
              ),
            ),
          ),

          // Floating "+" button
          Positioned(
            top: 213.h, // Positioned at the bottom of the avatar circle
            right:
                MediaQuery.of(context).size.width / 2 - 36, // Adjust position
            child: GestureDetector(
              onTap: pickImage,
              child: Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorsManager.primaryColor,
                  //border: Border.all(color: Colors.white, width: 1),
                ),
                child: Icon(Icons.add, color: ColorsManager.white, size: 16.sp),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
