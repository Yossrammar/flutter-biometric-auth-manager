// response_faceid.dart
// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:sso/controller/biometric_data_manage.dart';
import 'package:sso/model/face.dart';
import 'dart:convert';
import 'package:dio/dio.dart';

class ResponseFaceID {
  final BiometricDataManage _biometricDataManage = BiometricDataManage();

  // Vérifier si l'email est déjà utilisé
  Future<bool> checkEmail(String email) async {
    try {
      final response = await _biometricDataManage.checkEmail(email);
      return response;
    } catch (error) {
      print('Error checking email: $error');
      return false; // Retourne false en cas d'erreur pour éviter un blocage de l'interface utilisateur
    }
  }

  Future<String?> addFace(
    Rect boundingBox,
    double? headEulerAngleX,
    double? headEulerAngleY,
    double? headEulerAngleZ,
    Map<FaceLandmarkType, Point<int>> landmarks,
    int? trackingId,
    String email,
  ) async {
    try {
      if (!await checkEmail(email)) {
        AddFaceModel face = AddFaceModel(
          boundingBox: boundingBox,
          headEulerAngleX: headEulerAngleX,
          headEulerAngleY: headEulerAngleY,
          headEulerAngleZ: headEulerAngleZ,
          landmarks: landmarks,
          trackingId: trackingId,
          email: email,
        );

        final result = await _biometricDataManage.addBiometricData([face]);
        return result;
      } else {
        return 'Email already used';
      }
    } catch (error) {
      print('Error during adding face: $error');
      return 'Error during processing face data';
    }
  }

  Future<Map<String, dynamic>?> compareFaces(
    Rect boundingBox,
    double? headEulerAngleX,
    double? headEulerAngleY,
    double? headEulerAngleZ,
    Map<FaceLandmarkType, Point<int>> landmarks,
    int? trackingId,
  ) async {
    try {
      FaceModel faceCompare = FaceModel(
        boundingBox: boundingBox,
        headEulerAngleX: headEulerAngleX,
        headEulerAngleY: headEulerAngleY,
        headEulerAngleZ: headEulerAngleZ,
        landmarks: landmarks,
        trackingId: trackingId,
      );
      return await _biometricDataManage.compareFaces(faceCompare);
    } catch (error) {
      print('Error during comparing faces: $error');
      return {'message': 'Error during comparing faces'};
    }
  }
}
