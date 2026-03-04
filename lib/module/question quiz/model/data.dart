class QuestionData {
  final String question;
  final List<String> options;

  QuestionData({required this.question, required this.options});
}

List<QuestionData> questionTile = [
  QuestionData(
    question: "At What age did regular porn viewing enter your life ?",
    options: ["12 or Younger", "13 to 16", "17 to 24", "25 or Older"],
  ),
  QuestionData(question: "What is your age now ?", options: []),
  QuestionData(
    question: "How frequently do you view porn ?",
    options: [
      "More than once a year",
      "Once a day",
      "Few times a week",
      "Less than once a week",
    ],
  ),
  QuestionData(
    question: "Have you made previous attempts to limit viewing porn?",
    options: ["No", "Yes"],
  ),
];
