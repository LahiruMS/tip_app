import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/colors.dart';
import 'package:tipapp/utils/utils.dart';

class ImageInput extends StatefulWidget {
  final String? imageUrl;
  final Function(File image)? onImageSelected;
  final Function()? onImageRemoved;
  const ImageInput({super.key, this.imageUrl, this.onImageSelected, this.onImageRemoved});

  @override
  State<ImageInput> createState() => _ImageInputState();
}

class _ImageInputState extends State<ImageInput> {
  final borderRadius = BorderRadius.circular(8);
  final ImagePicker _picker = ImagePicker();
  bool loading = false;
  File? _image;

  void setImage(File image) {
    setState(() {
      _image = image;
      widget.onImageSelected?.call(_image!);
    });
  }

  @override
  void initState() {
    if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
      setState(() {
        loading = true;
      });
      urlToFile(widget.imageUrl!).then((file) {
        setImage(file);
      }).whenComplete(() {
        setState(() {
          loading = false;
        });
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final image = await _picker.pickImage(source: ImageSource.gallery);
        if (image != null) {
          final file = File(image.path);
          final decodedImage = await decodeImageFromList(file.readAsBytesSync());
          final aspectRatio = decodedImage.width / decodedImage.height;
          if (!(aspectRatio == 1 || aspectRatio == (3 / 4) || aspectRatio == (4 / 3))) {
            if (context.mounted) Toast.show(AppLocalizations.of(context)!.pleaseSelectAnImageWithAspectRatio);
            return;
          } else {
            setImage(file);
          }
        }
      },
      child: SizedBox(
        height: 150,
        child: AspectRatio(
          aspectRatio: 1.5,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: borderRadius,
              border: Border.all(
                color: _image == null ? AppColors.grayLight.withOpacity(0.5) : Colors.transparent,
                width: 1,
              ),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                _image == null
                    ? loading
                        ? Skeleton(width: screenWidth)
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.camera_alt_outlined, size: 40, color: AppColors.grayLight.withOpacity(0.5)),
                              const SizedBox(height: 10),
                              Text(
                                AppLocalizations.of(context)!.uploadPicture,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          )
                    : ClipRRect(
                        borderRadius: borderRadius,
                        child: Image.file(
                          _image!,
                          fit: BoxFit.cover,
                        ),
                      ),
                if (_image != null)
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _image = null;
                          widget.onImageRemoved?.call();
                        });
                      },
                      child: ClipRect(
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                          child: Container(
                            width: 35,
                            height: 35,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.5),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.black,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
