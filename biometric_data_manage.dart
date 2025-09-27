import 'package:dio/dio.dart';
import 'package:sso/model/face.dart';

class BiometricDataManage {
  final Dio _dio = Dio();

  // Méthode pour ajouter des données biométriques
  Future<String> addBiometricData(List<AddFaceModel> faceDataList) async {
    try {
      final data = {
        'faces': faceDataList.map((face) => face.toJson()).toList(),
        'email': faceDataList.first.email
      };
      final response = await _dio.post(
        'https://sso-auth-rec-facial-backend.vercel.app/add_biometric_data',
        data: data,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data['message'];
      } else {
        return 'Failed to add biometric data';
      }
    } catch (error) {
      print('Error adding biometric data: $error');
      return 'Error processing face data';
    }
  }

  // Méthode pour comparer les visages
  Future<Map<String, dynamic>?> compareFaces(FaceModel faceData) async {
    try {
      final response = await _dio.post(
        'https://sso-auth-rec-facial-backend.vercel.app/compare_faces',
        data: faceData.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        return {'message': 'Face not recognized'};
      }
    } catch (error) {
      print('Error comparing faces: $error');
      return {'message': 'Error comparing faces'};
    }
  }

  // Nouvelle méthode pour vérifier si un email est déjà utilisé
  Future<bool> checkEmail(String email) async {
    try {
      final response = await _dio.post(
          'https://sso-auth-rec-facial-backend.vercel.app/check_email',
          data: {'email': email});

      if (response.statusCode == 200) {
        return response.data['exists'];
      } else {
        return false;
      }
    } catch (error) {
      print('Error checking email: $error');
      return false;
    }
  }
}
