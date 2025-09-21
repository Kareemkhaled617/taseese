import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int id;
  final String name;
  final String token;

  const User({required this.id, required this.name, required this.token});

  factory User.empty() => const User(id: 0, name: '', token: '');

  User copyWith({int? id, String? name, String? token}) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      token: token ?? this.token,
    );
  }

  @override
  List<Object?> get props => [id, name, token];
}
