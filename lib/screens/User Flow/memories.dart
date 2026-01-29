import 'package:gopokoloko/controllers/memories_controller.dart';
import 'package:gopokoloko/drawer/drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/screens/User%20Flow/camera_for_memories.dart';
import 'package:gopokoloko/screens/User%20Flow/edit_memories.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:gopokoloko/widgets/memories_video_player.dart';

class Memories extends StatefulWidget {
  const Memories({super.key});

  @override
  State<Memories> createState() => _MemoriesState();
}

class _MemoriesState extends State<Memories> {
  final memoriescontroller = Get.put(MemoriesController());

  @override
  void initState() {
    memoriescontroller.getMemoriesListApi(context: context);

    super.initState();
  }

  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: const DrawerScreen(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () {
            Scaffold.of(context).openDrawer();
          },
          child: Image.asset(
            "assets/images/drawer.png",
            scale: 4,
          ),
        ),
        centerTitle: true,
        title: Text(
          'Memories',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 21),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              // memoriescontroller.showMediaSelectionDialog(context, isFrom: false);
              Get.to(() => const CameraPage());
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset("assets/images/cameraonmemories.svg"),
            ),
          ),
        ],
      ),
      body: Obx(() {
        return SingleChildScrollView(
          child: Column(
            children: [
              16.h.verticalSpace,
              memoriescontroller.memorieslistloader.value
                  ? SizedBox(
                      height: 0.8.sh,
                      child: Center(
                        child: Utils.spinkitFadingCircle,
                      ),
                    )
                  : memoriescontroller.memoriesList.isEmpty
                      ? SizedBox(
                          height: 0.8.sh,
                          child: const Center(
                            child: Text("No memories available"),
                          ),
                        )
                      : Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(50.r),
                                topRight: Radius.circular(50.r),
                              ),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.grey
                                        .withAlpha((0.4 * 255).round()),
                                    blurRadius: 8)
                              ]),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Column(
                              children: [
                                GridView.builder(
                                  itemCount:
                                      memoriescontroller.memoriesList.length,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 24.w,
                                    mainAxisSpacing: 10.h,
                                    childAspectRatio:
                                        selectedIndex == selectedIndex
                                            ? 0.6
                                            : 0.2,
                                  ),
                                  itemBuilder: (context, index) {
                                    final data =
                                        memoriescontroller.memoriesList[index];
                                    return GestureDetector(
                                      onTap: () {
                                        memoriescontroller.onSelectItem(
                                            url: data.media!.path!);
                                        Get.to(
                                          () => EditMemories(
                                            memoryid: data.id!,
                                          ),
                                        );
                                      },
                                      child: Padding(
                                        padding: selectedIndex == index
                                            ? const EdgeInsets.all(8.0)
                                            : EdgeInsets.zero,
                                        child: isVideoUrl(data.media!.path!)
                                            ? Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  MemoriesVideoPlayer(
                                                    url: data.media!.path!,
                                                  ),
                                                  const Icon(
                                                    Icons
                                                        .play_circle_filled_rounded,
                                                    size: 40,
                                                    color: Colors.white,
                                                  )
                                                ],
                                              )
                                            : Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.r),
                                                  color: const Color.fromARGB(
                                                      255, 214, 214, 214),
                                                  border: Border.all(
                                                    color: Colors.black,
                                                    width: 1,
                                                  ),
                                                ),
                                                child: LoaderImage(
                                                  url: data.media!.path!,
                                                  borderRadius: 20,
                                                  width: 179.w,
                                                  height: 267.h,
                                                ),
                                              ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
              98.h.verticalSpace,
            ],
          ),
        );
      }),
    );
  }
}
