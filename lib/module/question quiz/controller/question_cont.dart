import 'package:get/get.dart';
import 'package:pblocker/components/app_snakbar.dart';
import 'package:pblocker/module/question%20quiz/model/data.dart';

class QuestionCont extends GetxController {
  var selectedIndex = 0.obs;
  var selectedAnswerIndex = (-1).obs;
  var selectedAge = 18.obs;

  void selectAnswer(int index) {
    selectedAnswerIndex.value = index;
  }

  void setAge(int age) {
    selectedAge.value = age;
  }

  void onNext() {
    final question = questionTile[selectedIndex.value];
    if (question.options.isNotEmpty) {
      if (selectedAnswerIndex.value == -1) {
        AppSnakbar.showSnackBar('Answer selection required.', isError: true);
        return;
      }
    } else {
      if (selectedAge.value == 0) {
        AppSnakbar.showSnackBar('Age selection required.', isError: true);
        return;
      }
    }

    if (selectedIndex.value < questionTile.length - 1) {
      selectedIndex.value++;
      selectedAnswerIndex.value = -1;
    }
  }

  void goBack() {
    if (selectedIndex.value > 0) {
      selectedIndex.value--;
      selectedAnswerIndex.value = -1;
    } else {
      Get.back();
    }
  }
}
