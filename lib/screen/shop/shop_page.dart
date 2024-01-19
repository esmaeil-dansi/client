import 'package:dog_datting_client/dao/ShopDao.dart';
import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/repo/shop_repo.dart';
import 'package:dog_datting_client/screen/shop/new_shop_page.dart';
import 'package:dog_datting_client/screen/shop/shop_ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  final _shopDao = GetIt.I.get<ShopDao>();
  final _shopRepo = GetIt.I.get<ShopRepo>();

  @override
  void initState() {
    _shopRepo.fetchShops();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 50),
        child: FloatingActionButton(
          backgroundColor: Colors.green,
          child: const Icon(Icons.shopping_cart_checkout),
          onPressed: () => Get.to(() => const NewShopPage()),
        ),
      ),
      body: StreamBuilder<List<Shop>>(
        stream: _shopDao.watchShops(),
        builder: (c, s) {
          if (s.hasData && s.data != null && s.data!.isNotEmpty) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Column(
                  children: [
                    SizedBox(
                      height: 70,
                      // width: 300,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 1),
                        child: TextFormField(
                            decoration: InputDecoration(
                                label: Text("search".tr),
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      width: 3, color: Colors.red),
                                  //<-- SEE HERE
                                  borderRadius: BorderRadius.circular(20.0),
                                ),
                                prefixIcon: const Icon(Icons.search))),
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                          itemBuilder: (c, index) {
                            return Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: ShopUi(
                                s.data![index],
                                showIcon: true,
                              ),
                            );
                          },
                          separatorBuilder: (c, i) {
                            return const Divider(
                              indent: 1.0,
                              thickness: 1.0,
                            );
                          },
                          itemCount: s.data!.length),
                    ),
                  ],
                ),
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
