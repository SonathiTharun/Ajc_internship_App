import 'package:json_annotation/json_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'quiz_model.g.dart';

@JsonSerializable()
class QuizModel {
  final String id;
  final String courseId;
  final String title;
  final String description;
  final List<QuizQuestion> questions;
  final int timeLimit; // in minutes
  final int maxAttempts;
  final DateTime startDate;
  final DateTime endDate;
  final int totalMarks;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  final Map<String, dynamic>? metadata;

  const QuizModel({
    required this.id,
    required this.courseId,
    required this.title,
    required this.description,
    required this.questions,
    required this.timeLimit,
    this.maxAttempts = 3,
    required this.startDate,
    required this.endDate,
    required this.totalMarks,
    required this.createdAt,
    required this.updatedAt,
    this.isActive = true,
    this.metadata,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) => _$QuizModelFromJson(json);
  Map<String, dynamic> toJson() => _$QuizModelToJson(this);

  factory QuizModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return QuizModel.fromJson({
      'id': doc.id,
      ...data,
      'questions': (data['questions'] as List)
          .map((q) => QuizQuestion.fromJson(q as Map<String, dynamic>))
          .toList(),
      'startDate': (data['startDate'] as Timestamp).toDate(),
      'endDate': (data['endDate'] as Timestamp).toDate(),
      'createdAt': (data['createdAt'] as Timestamp).toDate(),
      'updatedAt': (data['updatedAt'] as Timestamp).toDate(),
    });
  }

  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    json['questions'] = questions.map((q) => q.toJson()).toList();
    json['startDate'] = Timestamp.fromDate(startDate);
    json['endDate'] = Timestamp.fromDate(endDate);
    json['createdAt'] = Timestamp.fromDate(createdAt);
    json['updatedAt'] = Timestamp.fromDate(updatedAt);
    return json;
  }

  bool get isCurrentlyActive => DateTime.now().isAfter(startDate) && DateTime.now().isBefore(endDate);
  bool get isUpcoming => DateTime.now().isBefore(startDate);
  bool get isExpired => DateTime.now().isAfter(endDate);
}

@JsonSerializable()
class QuizQuestion {
  final String id;
  final String question;
  final String type; // multiple_choice, true_false, short_answer
  final List<String> options; // for multiple choice
  final List<String> correctAnswers;
  final int marks;
  final String? explanation;
  final Map<String, dynamic>? metadata;

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.type,
    required this.options,
    required this.correctAnswers,
    required this.marks,
    this.explanation,
    this.metadata,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) => _$QuizQuestionFromJson(json);
  Map<String, dynamic> toJson() => _$QuizQuestionToJson(this);
}

@JsonSerializable()
class QuizAttemptModel {
  final String id;
  final String quizId;
  final String studentId;
  final String courseId;
  final List<QuizAnswer> answers;
  final int timeSpent; // in minutes
  final int marksObtained;
  final int totalMarks;
  final double percentage;
  final DateTime startedAt;
  final DateTime? submittedAt;
  final String status; // in_progress, submitted, graded
  final Map<String, dynamic>? metadata;

  const QuizAttemptModel({
    required this.id,
    required this.quizId,
    required this.studentId,
    required this.courseId,
    required this.answers,
    required this.timeSpent,
    required this.marksObtained,
    required this.totalMarks,
    required this.percentage,
    required this.startedAt,
    this.submittedAt,
    this.status = 'in_progress',
    this.metadata,
  });

  factory QuizAttemptModel.fromJson(Map<String, dynamic> json) => _$QuizAttemptModelFromJson(json);
  Map<String, dynamic> toJson() => _$QuizAttemptModelToJson(this);

  factory QuizAttemptModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return QuizAttemptModel.fromJson({
      'id': doc.id,
      ...data,
      'answers': (data['answers'] as List)
          .map((a) => QuizAnswer.fromJson(a as Map<String, dynamic>))
          .toList(),
      'startedAt': (data['startedAt'] as Timestamp).toDate(),
      'submittedAt': data['submittedAt'] != null 
          ? (data['submittedAt'] as Timestamp).toDate()
          : null,
    });
  }

  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    json['answers'] = answers.map((a) => a.toJson()).toList();
    json['startedAt'] = Timestamp.fromDate(startedAt);
    if (submittedAt != null) {
      json['submittedAt'] = Timestamp.fromDate(submittedAt!);
    }
    return json;
  }

  bool get isCompleted => status == 'submitted' || status == 'graded';
  bool get isPassed => percentage >= 60.0;
}

@JsonSerializable()
class QuizAnswer {
  final String questionId;
  final List<String> selectedAnswers;
  final String? textAnswer;
  final bool isCorrect;
  final int marksObtained;
  final Map<String, dynamic>? metadata;

  const QuizAnswer({
    required this.questionId,
    required this.selectedAnswers,
    this.textAnswer,
    required this.isCorrect,
    required this.marksObtained,
    this.metadata,
  });

  factory QuizAnswer.fromJson(Map<String, dynamic> json) => _$QuizAnswerFromJson(json);
  Map<String, dynamic> toJson() => _$QuizAnswerToJson(this);
}
