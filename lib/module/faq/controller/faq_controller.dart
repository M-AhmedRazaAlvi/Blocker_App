import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class FAQController extends GetxController {
  var searchText = ''.obs;
  var expandedIndex = (-1).obs;
  TextEditingController searchController = TextEditingController();
  final List<FAQModel> allFaqs = [
    FAQModel(question: "How to cancel my subscription?", answer: "Go to settings > subscription > cancel plan."),
    FAQModel(
      question: "How to get discount code?",
      answer: "Discount codes are shared via email during special promotions.",
    ),
    FAQModel(
      question: "How this app helps me?",
      answer: "It helps you track and manage your digital wellbeing effectively.",
    ),
    FAQModel(
      question: "How to add our personal website?",
      answer:
          "Non dapibus ex. Mauris vel velit eget odio volutpat ultricies nec vitae enim. Duis tempus orci odio, in feugiat massa tristique ut. Nunc turpis nunc, hendrerit ac sem in, fermentum rhoncus lacus. Morbi consequat nulla ipsum, non lobortis lorem laoreet eget.",
    ),
    FAQModel(
      question: "Where can I view my history?",
      answer: "You can find your activity history in the ‘History’ section.",
    ),
  ];

  List<FAQModel> get filteredFaqs {
    final text = searchText.value.toLowerCase();
    return allFaqs.where((faq) => faq.question.toLowerCase().contains(text)).toList();
  }

  void toggleExpanded(int index) {
    expandedIndex.value = expandedIndex.value == index ? -1 : index;
    print('Expanded index: ${expandedIndex.value}');
  }
}

class FAQModel {
  final String question;
  final String answer;

  FAQModel({required this.question, required this.answer});
}
