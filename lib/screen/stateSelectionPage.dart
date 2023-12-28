import 'package:dog_datting_client/models/german_city.dart';
import 'package:dog_datting_client/screen/citiesSelectionPage.dart';
import 'package:dog_datting_client/services/location_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:rxdart/rxdart.dart';
import 'package:get/get.dart';

class StateSelectionPage extends StatefulWidget {
  const StateSelectionPage({required this.onSelected, super.key});

  final Function(GermanCity) onSelected;

  @override
  State<StateSelectionPage> createState() => _StateSelectionPageState();
}

class _StateSelectionPageState extends State<StateSelectionPage> {
  final _locationUtils = GetIt.I.get<LocationService>();

  final TextEditingController _textEditingController = TextEditingController();
  List<String> allState = [];
  BehaviorSubject<List<String>> states = BehaviorSubject.seeded([]);

  @override
  void initState() {
    allState = _locationUtils.germanStates.toList();
    states.add(allState);
    _textEditingController.addListener(() {
      String term = _textEditingController.text;
      if (term.isEmpty) {
        states.add(allState);
      } else {
        states.add(allState
            .where((element) => element.toLowerCase().contains(term))
            .toList());
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purple.shade300],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: TextField(
          controller: _textEditingController,
          style: const TextStyle(color: Colors.white),
          cursorColor: Colors.white,
          decoration:  InputDecoration(
            hintText: 'search'.tr,
            hintStyle: TextStyle(color: Colors.white54),
            border: InputBorder.none,
          ),
          onChanged: (value) {
            // Perform search functionality here
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: StreamBuilder<List<String>>(
            stream: states.stream,
            initialData: [],
            builder: (context, snapshot) {
              return ListView.separated(
                  shrinkWrap: true,
                  itemBuilder: (c, i) {
                    return GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          Get.to(
                              () => CitiesSelectionPage(snapshot.data![i], (_) {
                                    widget.onSelected(_);
                                    Get.back();
                                  }));
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Text(snapshot.data![i]),
                              const Icon(Icons.arrow_drop_down)
                            ],
                          ),
                        ));
                  },
                  separatorBuilder: (_, __) => const Divider(),
                  itemCount: snapshot.data!.length);
            }),
      ),
    );
  }
}
