
import 'package:crescent_changes/view/screens/home/controller/home_controller.dart';
import 'package:crescent_changes/view/screens/organisation_screen/controller/controller.dart';
import 'package:get/get.dart';

import '../../view/screens/donation_type_screen/controller/donation_type_controller.dart';
class DependencyInjection extends Bindings {
  @override
  void dependencies() {
    ///==========================Default Custom Controller ==================
    Get.lazyPut(() => HomeController(), fenix: true);
    Get.lazyPut(() => OrganisationController(), fenix: true);
    Get.lazyPut(() => DonationTypeControler(), fenix: true);

  


  }
}
