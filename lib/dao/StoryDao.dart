import 'package:dog_datting_client/db/Story.dart';
import 'package:hive/hive.dart';

class StoryDao {
  String _key() => "stores";

  Future<void> save(Story story) async {
    var box = await _open();
    box.put(story.userId, story);
  }

  Future<Story?> getStory(String userId) async {
    try {
      var box = await _open();
      return box.values.where((element) => element.userId == userId).first;
    } catch (e) {
      return null;
    }
  }

  Future<void> delete(Story story) async {
    var box = await _open();
    box.delete(story.userId);
  }

  Future<Box<Story>> _open() async {
    try {
      return Hive.openBox<Story>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Story>(_key());
    }
  }
}
