import 'package:dog_datting_client/dao/ShopDao.dart';
import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/screen/NewPostPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:get/get.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  final _shapDao = GetIt.I.get<ShopDao>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(3.0),
        child: FloatingActionButton(
          backgroundColor: Colors.blueGrey,
          child: const Icon(IconData(0xe59c, fontFamily: 'MaterialIcons')),
          onPressed: () => Get.to(() => NewPostPage),
        ),
      ),
      body: StreamBuilder<List<Shop>>(
        stream: _shapDao.watchShops(),
        builder: (c, s) {
          if (s.hasData && s.data != null && s.data!.isNotEmpty) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Column(
                  children: [
                    SizedBox(
                      height: 70,
                      width: 300,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: TextFormField(
                            decoration: InputDecoration(
                                label: const Text("search"),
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
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                width:
                                    MediaQuery.of(context).size.width * 1 / 2,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      width: 1, color: Colors.blueAccent),
                                  borderRadius:
                                      BorderRadius.circular(10), //<-- SEE HERE
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      s.data![index].title,
                                      style: TextStyle(fontSize: 23),
                                    ),
                                    CarouselSlider(
                                      items: s.data![index].filesId
                                          .map((e) => Container(
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      width: 3,
                                                      color:
                                                          Colors.greenAccent),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20), //<-- SEE HERE
                                                ),
                                                child: Image.network(
                                                  e,
                                                  width: 300,
                                                  height: 200,
                                                ),
                                              ))
                                          .toList(),
                                      // carouselController: buttonCarouselController,
                                      options: CarouselOptions(
                                        autoPlay: true,
                                        enlargeCenterPage: true,
                                        viewportFraction: 0.9,
                                        aspectRatio: 3.0,
                                        initialPage: 1,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 4,
                                    ),
                                    Text(s.data![index].description)
                                  ],
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (c, i) {
                            return SizedBox.shrink();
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
