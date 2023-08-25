import 'package:dog_datting_client/models/GermanCity.dart';
import 'package:flutter/cupertino.dart';
import 'package:dog_datting_client/utils/locationUtils.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:rxdart/rxdart.dart';

class CitiesSelectionPage extends StatefulWidget {
  final String state;
  final Function(GermanCity) onSelected;

  const CitiesSelectionPage(this.state, this.onSelected, {super.key});

  @override
  State<CitiesSelectionPage> createState() => _CitiesSelectionPageState();
}

class _CitiesSelectionPageState extends State<CitiesSelectionPage> {
  final _locationUtils = GetIt.I.get<LocationUtils>();

  final TextEditingController _textEditingController = TextEditingController();
  List<GermanCity> allCity = [];
  BehaviorSubject<List<GermanCity>> cities = BehaviorSubject.seeded([]);

  @override
  void initState() {
    allCity = _locationUtils.getCitiesOfState(widget.state);
    cities.add(allCity);
    _textEditingController.addListener(() {
      String term = _textEditingController.text;
      if (term.isEmpty) {
        cities.add(allCity);
      } else {
        cities.add(allCity
            .where((element) => element.name.toLowerCase().contains(term))
            .toList());
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          var s = await _locationUtils.getLocation();
          if (s != null) {
            widget.onSelected(s);
            Navigator.pop(context);
          }
        },
        child: const Icon(Icons.my_location),
      ),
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
          decoration: const InputDecoration(
            hintText: 'Search...',
            hintStyle: TextStyle(color: Colors.white54),
            border: InputBorder.none,
          ),
          onChanged: (value) {
            // Perform search functionality here
          },
        ),
      ),
      body: StreamBuilder<List<GermanCity>>(
          stream: cities.stream,
          initialData: [],
          builder: (context, snapshot) {
            return ListView.separated(
              itemCount: snapshot.data!.length,
              itemBuilder: (c, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    child: Text(snapshot.data![index].name),
                    onTap: () {
                      widget.onSelected(snapshot.data![index]);
                      Navigator.pop(context);
                    },
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return const Divider();
              },
            );
          }),
    );
  }
}
