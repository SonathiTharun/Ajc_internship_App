// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuizModel _$QuizModelFromJson(Map<String, dynamic> json) => QuizModel(
      id: json['id'] as String,
      courseId: json['courseId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      questions: (json['questions'] as List<dynamic>)
          .map((e) => QuizQuestion.fromJson(e as Map<String, dynamic>))
          .toList(),
      timeLimit: json['timeLimit'] as int,
      maxAttempts: json['maxAttempts'] as int? ?? 3,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      totalMarks: json['totalMarks'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isActive: json['isActive'] as bool? ?? true,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$QuizModelToJson(QuizModel instance) => <String, dynamic>{
      'id': instance.id,
      'courseId': instance.courseId,
      'title': instance.title,
      'description': instance.description,
      'questions': instance.questions.map((e) => e.toJson()).toList(),
      'timeLimit': instance.timeLimit,
      'maxAttempts': instance.maxAttempts,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'totalMarks': instance.totalMarks,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isActive': instance.isActive,
      'metadata': instance.metadata,
    };

QuizQuestion _$QuizQuestionFromJson(Map<String, dynamic> json) => QuizQuestion(
      id: json['id'] as String,
      question: json['question'] as String,
      type: json['type'] as String,
      options: (json['options'] as List<dynamic>).map((e) => e as String).toList(),
      correctAnswers: (json['correctAnswers'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      marks: json['marks'] as int,
      explanation: json['explanation'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$QuizQuestionToJson(QuizQuestion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'type': instance.type,
      'options': instance.options,
      'correctAnswers': instance.correctAnswers,
      'marks': instance.marks,
      'explanation': instance.explanation,
      'metadata': instance.metadata,
    };

QuizAttemptModel _$QuizAttemptModelFromJson(Map<String, dynamic> json) =>
    QuizAttemptModel(
      id: json['id'] as String,
      quizId: json['quizId'] as String,
      studentId: json['studentId'] as String,
      courseId: json['courseId'] as String,
      answers: (json['answers'] as List<dynamic>)
          .map((e) => QuizAnswer.fromJson(e as Map<String, dynamic>))
          .toList(),
      timeSpent: json['timeSpent'] as int,
      marksObtained: json['marksObtained'] as int,
      totalMarks: json['totalMarks'] as int,
      percentage: (json['percentage'] as num).toDouble(),
      startedAt: DateTime.parse(json['startedAt'] as String),
      submittedAt: json['submittedAt'] == null
          ? null
          : DateTime.parse(json['submittedAt'] as String),
      status: json['status'] as String? ?? 'in_progress',
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$QuizAttemptModelToJson(QuizAttemptModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'quizId': instance.quizId,
      'studentId': instance.studentId,
      'courseId': instance.courseId,
      'answers': instance.answers.map((e) => e.toJson()).toList(),
      'timeSpent': instance.timeSpent,
      'marksObtained': instance.marksObtained,
      'totalMarks': instance.totalMarks,
      'percentage': instance.percentage,
      'startedAt': instance.startedAt.toIso8601String(),
      'submittedAt': instance.submittedAt?.toIso8601String(),
      'status': instance.status,
      'metadata': instance.metadata,
    };

QuizAnswer _$QuizAnswerFromJson(Map<String, dynamic> json) => QuizAnswer(
      questionId: json['questionId'] as String,
      selectedAnswers: (json['selectedAnswers'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      textAnswer: json['textAnswer'] as String?,
      isCorrect: json['isCorrect'] as bool,
      marksObtained: json['marksObtained'] as int,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$QuizAnswerToJson(QuizAnswer instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'selectedAnswers': instance.selectedAnswers,
      'textAnswer': instance.textAnswer,
      'isCorrect': instance.isCorrect,
      'marksObtained': instance.marksObtained,
      'metadata': instance.metadata,
    };




