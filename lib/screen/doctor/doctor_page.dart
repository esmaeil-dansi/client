import 'package:dog_datting_client/dao/DoctorDao.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/chat_page.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:dog_datting_client/screen/doctor/doctor_ui.dart';
import 'package:dog_datting_client/screen/doctor/new_doctor_page.dart';
import 'package:dog_datting_client/screen/shared/location_info.dart';
import 'package:dog_datting_client/services/doctorService.dart';
import 'package:dog_datting_client/services/location_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class DoctorPage extends StatefulWidget {
  const DoctorPage({super.key});

  @override
  State<DoctorPage> createState() => _DoctorPageState();
}

class _DoctorPageState extends State<DoctorPage> {
  final _doctorDao = GetIt.I.get<DoctorDao>();
  final _doctorService = GetIt.I.get<DoctorService>();

  @override
  void initState() {
    _doctorService.fetchDoctors();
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
          child: const Icon(
            IconData(0xf1be, fontFamily: 'MaterialIcons'),
            color: Colors.white,
          ),
          onPressed: () =>
              Get.to(() => const NewDoctorPage(), transition: Transition.zoom),
        ),
      ),
      body: StreamBuilder<List<Doctor>>(
        stream: _doctorDao.watch(),
        builder: (c, d) {
          if (d.hasData && d.data != null && d.data!.isNotEmpty) {
            return Padding(
              padding: const EdgeInsets.only(
                  left: 10, right: 10, top: 14, bottom: 5),
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                        label: Text("search".tr),
                        border: OutlineInputBorder(
                          borderSide:
                              const BorderSide(width: 3, color: Colors.red),
                          //<-- SEE HERE
                          borderRadius: BorderRadius.circular(
                            50.0,
                          ),
                        ),
                        prefixIcon: const Icon(Icons.search),
                        suffix: GestureDetector(
                          onTap: () {
                            // Navigator.push(context, MaterialPageRoute(builder: ));
                          },
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              SizedBox(
                                  height: 22,
                                  child: VerticalDivider(
                                    color: Colors.blueGrey,
                                  )),
                              Icon(
                                CupertinoIcons.location_solid,
                                size: 18,
                              ),
                              Text("2 city"),
                            ],
                          ),
                        )),
                  ),
                  Expanded(
                    child: ListView.builder(
                        itemCount: d.data!.length,
                        itemBuilder: (c, i) {
                          return DoctorUi(d.data![i]);
                        }),
                  ),
                ],
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

}
