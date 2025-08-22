import 'package:dog_datting_client/dao/DoctorDao.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/screen/doctor/doctor_ui.dart';
import 'package:dog_datting_client/screen/doctor/new_doctor_page.dart';
import 'package:dog_datting_client/services/doctor_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class DoctorPage extends StatefulWidget {
  const DoctorPage({super.key});

  @override
  State<DoctorPage> createState() => _DoctorPageState();
}

class _DoctorPageState extends State<DoctorPage> {
  final _doctorDao = GetIt.I.get<DoctorDao>();
  final _doctorService = GetIt.I.get<DoctorService>();

  final _fabIsVisible = true.obs;
  ScrollController controller = ScrollController();

  final _textController = TextEditingController();

  final _doctors = <Doctor>[];
  final _filteredDoctors = <Doctor>[].obs;

  @override
  void initState() {
    controller.addListener(() => _fabIsVisible.value =
        controller.position.userScrollDirection == ScrollDirection.forward);
    _doctorDao.watch().listen((event) {
      _doctors.clear();
      _filteredDoctors.clear();
      _doctors.addAll(event);
      _filteredDoctors.addAll(_doctors);
    });
    _doctorService.fetchDoctors();
    _textController.addListener(() {
      var text = _textController.text.toLowerCase();
      _filteredDoctors.clear();
      if (text.isNotEmpty) {
        _filteredDoctors.addAll(_doctors.where((element) =>
            element.name.toLowerCase().contains(text) ||
            element.description.toLowerCase().contains(text)));
      } else {
        _filteredDoctors.addAll(_doctors);
      }
    });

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
                  child: const Icon(
                    IconData(0xf1be, fontFamily: 'MaterialIcons'),
                    color: Colors.white,
                  ),
                  onPressed: () => Get.to(() => const NewDoctorPage(),
                      transition: Transition.zoom),
                ),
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
                    borderSide: const BorderSide(width: 3, color: Colors.red),
                    borderRadius: BorderRadius.circular(
                      50.0,
                    ),
                  ),
                  prefixIcon: const Icon(Icons.search),
                ),
              ),
              Obx(
                () => _filteredDoctors.isNotEmpty
                    ? Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 70),
                          child: ListView.builder(
                              controller: controller,
                              itemCount: _filteredDoctors.length,
                              itemBuilder: (c, i) {
                                return DoctorUi(_filteredDoctors[i]);
                              }),
                        ),
                      )
                    : const Padding(
                        padding: EdgeInsets.all(20.0),
                        child: Center(child: CircularProgressIndicator()),
                      ),
              ),
            ],
          ),
        ));
  }
}
