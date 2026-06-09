class User {
  final int? id;
  final String fullName;
  final DateTime birthDate;
  final String? phone;

  const User({
    this.id,
    required this.fullName,
    required this.birthDate,
    this.phone,
  });

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'full_name': fullName,
        'birth_date': birthDate.toIso8601String().substring(0, 10),
        'phone': phone,
      };

  factory User.fromMap(Map<String, dynamic> map) => User(
        id: map['id'] as int?,
        fullName: map['full_name'] as String,
        birthDate: DateTime.parse(map['birth_date'] as String),
        phone: map['phone'] as String?,
      );

  User copyWith({
    int? id,
    String? fullName,
    DateTime? birthDate,
    String? phone,
  }) =>
      User(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        birthDate: birthDate ?? this.birthDate,
        phone: phone ?? this.phone,
      );
}
