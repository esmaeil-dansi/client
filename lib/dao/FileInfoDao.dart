import 'package:dog_datting_client/db/FileInfo.dart';

import 'package:hive/hive.dart';

class FileInfoDao {
  String _key() => "file_info";

  Future<Box<FileInfo>> _open() async {
    try {
      return Hive.openBox<FileInfo>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<FileInfo>(_key());
    }
  }

  Future<FileInfo?> getFile(String fileId) async {
    var box = await _open();
    return box.get(fileId);
  }

  Stream<FileInfo?> watch(String fileId) async* {
    var box = await _open();
    yield box.get(fileId);

    yield* box.watch(key: fileId).map((event) => box.get(fileId));
  }

  Future<void> saveFile(FileInfo fileInfo) async {
    var box = await _open();
    return box.put(fileInfo.name, fileInfo);
  }
}
