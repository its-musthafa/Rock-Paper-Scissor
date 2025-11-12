enum DetectionClasses { rock, paper, scissors, nothing }

extension DetectionClassesExtension on DetectionClasses {
  String get label {
    switch (this) {
      case DetectionClasses.rock:
        return "rock";
      case DetectionClasses.paper:
        return "paper";
      case DetectionClasses.scissors:
        return "scissors";
      case DetectionClasses.nothing:
        return "none";
    }
  }
}
