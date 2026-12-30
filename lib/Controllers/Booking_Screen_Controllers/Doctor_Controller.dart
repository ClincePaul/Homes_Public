import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/Date_Array_Model.dart';
import 'package:homes/Models/Booking_Screen_Models/Doctor_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class DoctorController {
  final List<Doctor> _recentDoctors = [];
  final List<Doctor> _allDoctors = [];
  final List<DateArryModel> _dateWiseArr = [];
  final baseUrl = HTTPService.emrBaseURL;

  final _recentDoctorsController = StreamController<List<Doctor>>.broadcast();
  final _allDoctorsController = StreamController<List<Doctor>>.broadcast();
  final _dateWiseArrController =
      StreamController<List<DateArryModel>>.broadcast();

  // Streams for recent doctors, all doctors, and date wise array
  Stream<List<Doctor>> get recentDoctorsStream =>
      _recentDoctorsController.stream;
  Stream<List<Doctor>> get allDoctorsStream => _allDoctorsController.stream;
  Stream<List<DateArryModel>> get dateWiseArrStream =>
      _dateWiseArrController.stream;

  List<Doctor> get recentDoctors => _recentDoctors;
  List<Doctor> get allDoctors => _allDoctors;
  List<DateArryModel> get dateWiseArr => _dateWiseArr;

  Future<void> fetchDoctorsAndUpdateLists(
      BuildContext context, int? hospitalcentreCode, String patientId, String? doctorname,  int hosuHospital,
      {required DateTime dateDay}) async {
  
  
    final doctornametosend =
        (doctorname?.isEmpty ?? true) ? "''" : "'$doctorname'";
  
    int passinghospitalCode = hospitalcentreCode ?? hosuHospital;
    try {
      String hopaPatient = patientId;
      String drUrl = '$baseUrl/flcommon/common/flhosuconsultanttokentypelistV2';
      
      final url = Uri.parse(
          "$drUrl%20$hopaPatient,${dateDay.year},${dateDay.month},${dateDay.day},$doctornametosend,$passinghospitalCode");

      debugLog('Booking screen Doctor url is  ===== $url');

      final response = await http.get(url);
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        if (jsonData['success']) {
          if (jsonData['data'].containsKey('dateWiseArr')) {
            final dateWiseArrList = jsonData['data']['dateWiseArr'];
            _dateWiseArr.clear();
            _dateWiseArr.addAll(dateWiseArrList.map<DateArryModel>((dateJson) {
              return DateArryModel.fromJson(dateJson);
            }));
            _dateWiseArrController.add(_dateWiseArr);
          } else {}
          // Handle recentdoctorlist
          if (jsonData['data'].containsKey('recentdoctorlist')) {
            final recentDoctorList = jsonData['data']['recentdoctorlist'];
            _recentDoctors.clear();

            _recentDoctors.addAll(recentDoctorList.map<Doctor>((doctorJson) {
              return Doctor.fromJson(doctorJson);
            }));
            _recentDoctorsController.add(_recentDoctors);
          } else {
            // Handle case where 'recentdoctorlist' is missing
            _recentDoctors.clear();
            _recentDoctorsController.add(_recentDoctors);
          }

          // Handle alldoctorlist
          if (jsonData['data'].containsKey('alldoctorlist')) {
            final allDoctorList = jsonData['data']['alldoctorlist'];
            _allDoctors.clear();
            _allDoctors.addAll(allDoctorList.map<Doctor>((doctorJson) {
              return Doctor.fromJson(doctorJson);
            }));
            _allDoctorsController.add(_allDoctors);
          } else {}
        } else {
          throw Exception('Request failed: ${jsonData['message']}');
        }
      } else {
        throw Exception('Failed to load doctors: ${response.statusCode}');
      }
    } catch (e) {
      if (e is SocketException) {
        if (context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    const ConnectionLost()), // Replace with your desired screen
          );
        }
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
              leading: FontAwesomeIcons.faceSadTear,
              context: context,
              message: 'Failed',
              subMessage: "Failed to update data",
              color: ColorConstants.errorColor);
        }
      }
    }
  }

  void dispose() {
    _recentDoctorsController.close();
    _allDoctorsController.close();
    _dateWiseArrController.close();
  }
}
