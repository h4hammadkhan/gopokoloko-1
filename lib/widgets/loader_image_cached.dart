import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/colors.dart';

class LoaderImage extends StatelessWidget {
  const LoaderImage({
    super.key,
    required this.url,
    this.width = 50,
    this.height = 50,
    this.borderRadius = 100,
    this.otherUrl = false,
    this.boxfit = BoxFit.cover,
  });

  final String url;
  final double? width;
  final double? height;
  final double? borderRadius;
  final bool? otherUrl;
  final BoxFit? boxfit;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius!),
      child: CachedNetworkImage(
        imageUrl: otherUrl!
            ? url
            : url == ""
                ? "https://miro.medium.com/v2/resize:fit:828/format:webp/1*ydhn1QPAKsrbt6UWfn3YnA.jpeg"
                : url.contains("http")
                    ? url
                    : '${AppUrl.imageUrl}$url',
        color: const Color.fromARGB(255, 202, 202, 202),
        width: width,
        height: height,
        colorBlendMode: BlendMode.darken,
        fit: boxfit!,
        progressIndicatorBuilder: (context, url, downloadProgress) => Container(
          width: 10.w,
          height: 10.h,
          alignment: Alignment.center,
          child: CircularProgressIndicator(
            value: downloadProgress.progress,
            color: themeColor,
          ),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
      ),
    );
  }
}
