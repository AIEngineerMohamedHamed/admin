import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // للتعامل مع الـ assets
import 'package:image_cropper/image_cropper.dart';
import 'package:path_provider/path_provider.dart'; // للتعامل مع الملفات المؤقتة

class ImageEditorScreen extends StatefulWidget {
  @override
  _ImageEditorScreenState createState() => _ImageEditorScreenState();
}

class _ImageEditorScreenState extends State<ImageEditorScreen> {
  String? _imagePath; // لتخزين مسار الصورة (سواء الأصلية أو المقصوصة)
  bool _isInitialLoaded = false;

  @override
  void initState() {
    super.initState();
    // نحن بحاجة لتحميل الصورة من Assets وتحويلها لملف عند البدء لكي نتمكن من قصها
    _loadAssetAsFile();
  }

  // تحويل صورة الـ Asset لملف عشان نقدر نستخدم مكتبة القص
  Future<void> _loadAssetAsFile() async {
    final byteData = await rootBundle.load('assets/images/person.jpg');
    final file = File('${(await getTemporaryDirectory()).path}/temp_person.jpg');
    await file.writeAsBytes(byteData.buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes));

    setState(() {
      _imagePath = file.path;
      _isInitialLoaded = true;
    });
  }

  // وظيفة القص
  Future<void> _cropImage() async {
    if (_imagePath == null) return;

    final croppedFile = await ImageCropper().cropImage(
      sourcePath: _imagePath!,
      // تم نقل الإعدادات لداخل الـ UI Settings الخاصة بكل نظام
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Edit Image',
          toolbarColor: Colors.black,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
          // الإعدادات هنا للأندرويد
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio16x9,
          ],
        ),
        IOSUiSettings(
          title: 'Edit Image',
          // الإعدادات هنا للـ iOS
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio16x9,
          ],
        ),
      ],
    );

    if (croppedFile != null) {
      setState(() {
        _imagePath = croppedFile.path;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopToolbar(),

            Expanded(
              flex: 5, // زيادة المساحة للصورة
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black12, // خلفية احتياطية
                ),
                child: _isInitialLoaded
                    ? Image.file(
                  File(_imagePath!),
                  fit: BoxFit.cover,
                )
                    : const Center(child: CircularProgressIndicator()),
              ),
            ),

            const Spacer(),

            _buildBottomInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopToolbar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Icon(Icons.close, size: 20, color: Colors.black87),
          Row(
            children: [
              // زر القص بعد ربطه بالدالة
              GestureDetector(
                onTap: _cropImage,
                child: _toolbarIcon(Icons.crop),
              ),
              const SizedBox(width: 15),
              _toolbarIcon(Icons.sentiment_satisfied_alt),
              const SizedBox(width: 15),
              _toolbarIcon(Icons.title),
              const SizedBox(width: 15),
              _toolbarIcon(Icons.edit),
            ],
          ),
        ],
      ),
    );
  }

  Widget _toolbarIcon(IconData icon) {
    return Icon(icon, size: 22, color: Colors.black87);
  }

  Widget _buildBottomInput() {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 10),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xffF0F0FF),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'Write your message',
              hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
              prefixIcon: Icon(Icons.camera_alt_outlined, color: Colors.grey),
              suffixIcon: Icon(Icons.send, color: Colors.black),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ),
    );
  }
}