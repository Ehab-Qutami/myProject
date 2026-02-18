import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'background_signture.dart';

class ImageViewer extends StatelessWidget {
  final String image;
  const ImageViewer({Key? key, required this.image}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GestureDetector(
        // onVerticalDragUpdate: (details) {
        //   int sensitivity = 8;
        //   if (details.delta.dy > sensitivity) {
        //     Get.back();
        //   } else if(details.delta.dy < -sensitivity){
        //     // Up Swipe
        //   }
        // },
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: const Icon(
                      Icons.highlight_remove,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: image.isEmpty
                  ? Container(
                height: 300,
                    width: Get.width,
                    color: Colors.white,
                    child: ClipOval(
                        child: Image.asset(
                          "assets/user.png",
                          fit: BoxFit.fitHeight,
                          color: Colors.black.withOpacity(.15),
                        ),
                      ),
                  )
                  : InteractiveViewer(
                      panEnabled: false,
                      boundaryMargin: const EdgeInsets.all(100),
                      minScale: 0.5,
                      maxScale: 2,
                      child: Image.network(
                        image,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 300,
                            width: Get.width,
                            color: Colors.white,
                            child: ClipOval(
                              child: Image.asset(
                                "assets/user.png",
                                fit: BoxFit.fitHeight,
                                color: Colors.black.withOpacity(.15),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
            ),
            BackgroundSig(fromImageViewer: true),
          ],
        ),
      ),
    );
  }
}
