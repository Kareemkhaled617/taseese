import 'package:equatable/equatable.dart';

class TermEntity extends Equatable {
  final int id;
  final String name;
  final num? price;
  final String? img;
  final int termNum;
  final int systemId;
  final int stageId;
  final int classroomId;
  final int pathsCount;

  const TermEntity({
    required this.id,
    required this.name,
    this.price,
    this.img,
    required this.termNum,
    required this.systemId,
    required this.stageId,
    required this.classroomId,
    this.pathsCount = 0,
  });

  @override
  List<Object?> get props =>
      [id, name, price, img, termNum, systemId, stageId, classroomId, pathsCount];
}
