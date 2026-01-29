import 'package:get/get.dart';

class BottomAppBarController extends GetxController {
  var count = 0.obs;
  // var bottomList = [
  //   {'title': 'Feed', 'page': const "" 'isSelect': true, 'image': 'assets/images/navhome.png', 'text': 'Feed'},
  //   {'title': 'Services', 'page': const ServicesAll(), 'isSelect': false, 'image': 'assets/images/navmemories.png', 'text': 'Services'},
  //   {'title': 'Profile', 'page': const ServiceProfile(), 'isSelect': false, 'image': 'assets/images/nayprofile.png', 'text': 'Profile'}
  // ];
  itemSelect(index) {
    count.value = index;
    update();
  }
}
