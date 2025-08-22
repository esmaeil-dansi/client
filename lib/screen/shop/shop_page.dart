import 'package:dog_datting_client/dao/ShopDao.dart';
import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/repo/shop_repo.dart';
import 'package:dog_datting_client/screen/shop/new_shop_page.dart';
import 'package:dog_datting_client/screen/shop/shop_ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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

  final _fabIsVisible = true.obs;
  ScrollController controller = ScrollController();

  final _shops = <Shop>[];
  final _searchStarted = false.obs;
  final _filteredShops = <Shop>[].obs;
  final _textController = TextEditingController();

  @override
  void initState() {
    _shopDao.watchShops().listen((event) {
      _shops.clear();
      _shops.addAll(event);
      _filteredShops.clear();
      _filteredShops.addAll(_shops);
    });
    _textController.addListener(() {
      var q = _textController.text.toLowerCase();
      if (q.isNotEmpty) {
        _searchStarted.value = true;
        _filteredShops.clear();
        _filteredShops.addAll(_shops.where((element) =>
            element.description.toLowerCase().contains(q) ||
            element.title.toLowerCase().contains(q)));
        _searchStarted.value = false;
      } else {
        _searchStarted.value = false;
        _filteredShops.clear();
        _filteredShops.addAll(_shops);
      }
    });
    controller.addListener(() => _fabIsVisible.value =
        controller.position.userScrollDirection == ScrollDirection.forward);
    _shopRepo.fetchShops();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 50),
          child: Obx(() => AnimatedOpacity(
                duration: const Duration(milliseconds: 100),
                opacity: _fabIsVisible.value ? 1 : 0,
                child: FloatingActionButton(
                    backgroundColor: Colors.green,
                    child: const Icon(Icons.shopping_cart_checkout),
                    onPressed: () {
                      if (_fabIsVisible.value) {
                        Get.to(() => const NewShopPage());
                      }
                    }),
              )),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              TextFormField(
                  controller: _textController,
                  decoration: InputDecoration(
                      label: Text("search".tr),
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(width: 3, color: Colors.red),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                      prefixIcon: const Icon(Icons.search))),
              const SizedBox(
                height: 20,
              ),
              Obx(() => _filteredShops.isNotEmpty
                  ? Expanded(
                      child: ListView.separated(
                          controller: controller,
                          itemBuilder: (c, index) {
                            return ShopUi(
                              _filteredShops[index],
                              showIcon: true,
                            );
                          },
                          separatorBuilder: (c, i) {
                            return const Divider(
                              indent: 1.0,
                              thickness: 1.0,
                            );
                          },
                          itemCount: _filteredShops.length),
                    )
                  : _searchStarted.value
                      ? const Center(child: CircularProgressIndicator())
                      : Text("No_results_found".tr)),
            ],
          ),
        ));
  }
}
