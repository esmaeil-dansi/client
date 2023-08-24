import 'package:dog_datting_client/db/Shop.dart';
import 'package:hive/hive.dart';

class ShopDao {
  save(Shop shop) async {
    var box = await _open();
    box.put(shop.shopId, shop);
  }

  String _key() => "shops";

  Stream<List<Shop>> watchShops() async* {
    var box = await _open();

    yield box.values.toList();
    yield [
      Shop(
          description: ".......",
          ownerId: "",
          title: "shop 0",
          shopId: "1",
          filesId: [
            "https://i.guim.co.uk/img/media/1d658f963ca57eba6cddc59505e692465eff64e5/0_217_6517_3910/master/6517.jpg?width=620&quality=45&dpr=2&s=none",
            "https://image.petmd.com/files/styles/863x625/public/2023-01/close-up-of-two-cute-cats-eating-together-cat-food.jpg_s%3D1024x1024%26w%3Dis%26k%3D20%26c%3D9ttpPm5bnmW2gEYC0OJGnsOwOgdMp3XrnqzLmG7ibnI%3D.jpg?w=1920&q=75",
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxyJ9lT7xqtlzkC4ObAtMYzFHOtl6FS5ApQgzgmfiEZJsFz9HBRrklmu9Oif1BHE5YF84&usqp=CAU"
          ]),
      Shop(
          ownerId: "",
          title: "shop 1",
          description: "description",
          shopId: "2",
          filesId: [
            "https://image.petmd.com/files/styles/863x625/public/2023-01/close-up-of-two-cute-cats-eating-together-cat-food.jpg_s%3D1024x1024%26w%3Dis%26k%3D20%26c%3D9ttpPm5bnmW2gEYC0OJGnsOwOgdMp3XrnqzLmG7ibnI%3D.jpg?w=1920&q=75",
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxyJ9lT7xqtlzkC4ObAtMYzFHOtl6FS5ApQgzgmfiEZJsFz9HBRrklmu9Oif1BHE5YF84&usqp=CAU"
                "https://i.guim.co.uk/img/media/1d658f963ca57eba6cddc59505e692465eff64e5/0_217_6517_3910/master/6517.jpg?width=620&quality=45&dpr=2&s=none",
          ])
    ];

    yield* box.watch().map((event) => box.values.toList());
  }

  Future<Box<Shop>> _open() async {
    try {
      return Hive.openBox<Shop>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Shop>(_key());
    }
  }
}
