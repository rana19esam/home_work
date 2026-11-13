class Student {
  final String id;
  final String fullName;     // الاسم الرباعي
  final String academicNumber; // الرقم الأكاديمي
  bool isPresent;
  String? absenceNotes;      // ملاحظات الغياب

  Student({
    required this.id,
    required this.fullName,
    required this.academicNumber,
    this.isPresent = false,
    this.absenceNotes,
  });

  Student copyWith({bool? isPresent, String? absenceNotes}) {
    return Student(
      id: id,
      fullName: fullName,
      academicNumber: academicNumber,
      isPresent: isPresent ?? this.isPresent,
      absenceNotes: absenceNotes ?? this.absenceNotes,
    );
  }
}