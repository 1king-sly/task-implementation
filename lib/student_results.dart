void main() {
  _scores.forEach(
    (studentName, studentScores) => getStudentAvg(studentName, studentScores),
  );
  printResults();
}

final Map<String, List<int>> _scores = {
  "Sophia": [93, 87, 98, 95, 100],
  "Nicolas": [80, 83, 82, 88, 85],
  "Zahirah": [84, 96, 73, 85, 79],
  "Jeong": [90, 92, 98, 100, 97],
};

Map<String, double> _scoresAvg = {};

String getGrade(double avg) {
  switch (avg) {
    case > 90:
      return 'A';
    case > 80 && < 90:
      return 'B';
    case > 70 && < 80:
      return 'C';
    case > 60 && < 70:
      return 'D';
    case > 50 && < 60:
      return 'E';
    default:
      return 'F';
  }
}

void getStudentAvg(String studentName, List<int> scores) {
  try {
    double total = 0;

    for (var s in scores) {
      total += s;
    }

    double avg = total / scores.length;


    _scoresAvg.putIfAbsent(studentName, () => avg);
  } catch (e) {
    print(e.toString());
  }
}

void printResults() {
  print("Student scores:\n");

  _scoresAvg.forEach((studentName, studentAvg) {
    print('$studentName : $studentAvg  ${getGrade(studentAvg)}');
  });
}
