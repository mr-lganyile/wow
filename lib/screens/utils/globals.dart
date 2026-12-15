//import 'package:firebase_phone_auth_handler/firebase_phone_auth_handler.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/admin_controller.dart';
import '../../controllers/user_controller.dart';
import '../../main.dart';
import 'dart:developer' as debug;
import 'dart:io';
import 'package:flutter_image_compress/flutter_image_compress.dart';

import '../../models/users/abstract_user.dart';
import '../../models/users/admin.dart';
import '../../models/users/user.dart' as my;

final firestore = FirebaseFirestore.instance;
final functions = FirebaseFunctions.instance;
final auth = FirebaseAuth.instance;
final reference =
    FirebaseStorage
        //.instance.ref();
        .instanceFor(bucket: "gs://wow-we-won.firebasestorage.app")
        .ref();

AdminController adminController = AdminController.adminController;
UserController userController = UserController.userController;

double listTileText1FontSize = 14;
double listTileText2FontSize = 14;

// Upload an image into a particular firebase storage bucket.
Future<String> uploadResource(
  File resource,
  String storagePath, {
  String contentType = "image/jpeg",
}) async {
  final metadata = SettableMetadata(contentType: contentType);

  UploadTask uploadTask;
  TaskSnapshot taskSnapshot;
  String downloadURL;

  if (contentType.contains('video')) {
    /*
    await VideoCompress.setLogLevel(0);
    // Return type of compressVideo Future<MediaInfo> or MediaInfo
    final info = await VideoCompress.compressVideo(
      file.path,
      quality: VideoQuality.MediumQuality,
      deleteOrigin: false,
      includeAudio: true,
    );
    print(info!.path);
    */
    uploadTask = reference.child(storagePath).putFile(resource, metadata);
    taskSnapshot = await uploadTask;

    downloadURL = await taskSnapshot.ref.getDownloadURL();
    return downloadURL;
  }

  return await compressImage(resource).then((compressedImageFile) async {
    if (compressedImageFile == null) {
      uploadTask = reference.child(storagePath).putFile(resource, metadata);
      taskSnapshot = await uploadTask;

      downloadURL = await taskSnapshot.ref.getDownloadURL();
      return downloadURL;
    } else {
      uploadTask = reference
          .child(storagePath)
          .putFile(compressedImageFile, metadata);
      taskSnapshot = await uploadTask;

      downloadURL = await taskSnapshot.ref.getDownloadURL();
      return downloadURL;
    }
  });
}

Future<File?> compressImage(File file) async {
  debug.log('Before Compression ${file.lengthSync() / 1024}kb');

  XFile? result = (await FlutterImageCompress.compressAndGetFile(
    file.absolute.path,
    '${file.path}.compressed.jpg',
    quality: 88,
    // rotate: 180,
  ));

  if (result == null) {
    debug.log('After Compression Result Is Null');
    return null;
  } else {
    result.length().then((value) {
      debug.log('Result Path [After Compression] ${result.path}');
    });

    return File(result.path);
  }
}

Future<String> findFullURL(String imageURL) async {
  return await reference.child(imageURL).getDownloadURL();
}

Future<bool> isLoginAcceptable(
  String phoneNumber,
  String password,
  bool forAdmin,
) async {
  Query<Map<String, dynamic>> reference;
  if (forAdmin) {
    reference = firestore.collection('admins');
    reference.get().then((snapshot) {
      snapshot.docs.map((adminDoc) {
        Admin admin = Admin.fromJson(adminDoc.data());

        if (admin.phoneNumber.compareTo(phoneNumber) == 0 &&
            admin.password.compareTo(password) == 0) {
          return true;
        }
      });
    });
  } else {
    reference = firestore.collection('users');
    reference.get().then((snapshot) {
      snapshot.docs.map((userDoc) {
        my.User user = my.User.fromJson(userDoc.data());

        if (user.phoneNumber.compareTo(phoneNumber) == 0 &&
            user.password.compareTo(password) == 0) {
          return true;
        }
      });
    });
  }
  return false;
}

Future<AggregateQuerySnapshot> isCredentialsCorrect(
  String phoneNumber,
  String password,
  bool forAdmin,
) async {
  Query<Map<String, dynamic>> reference;
  if (forAdmin) {
    reference = firestore
        .collection('admins')
        .where("phoneNumber", isEqualTo: phoneNumber)
        .where('password', isEqualTo: password);
  } else {
    reference = firestore
        .collection('users')
        .where("phoneNumber", isEqualTo: phoneNumber)
        .where('password', isEqualTo: password);

    reference = firestore.collection('users');
  }

  AggregateQuerySnapshot? result = await reference.count().get();
  return result;
}

AbstractUser? getCurrentlyLoggenInUser() {
  if (adminController.currentlyLoggedInAdmin != null) {
    return adminController.currentlyLoggedInAdmin;
  }

  return userController.currentlyLoggedInUser;
}

bool isLoggedInAdmin() {
  return adminController.currentlyLoggedInAdmin != null;
}

void logoutUser() {
  if (adminController.currentlyLoggedInAdmin != null) {
    adminController.logoutAdmin();
  }

  if (userController.currentlyLoggedInUser != null) {
    userController.logoutUser();
  }
}

Color backgroundResourcesColor = Colors.black;
double blueIconsSize = 30;

Widget getCircularProgressBar() =>
    Center(child: CircularProgressIndicator(color: backgroundResourcesColor));

// Widget ready for close testing.
Widget displayImage(String imageURL) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15),
    child: AspectRatio(
      aspectRatio: 2 / 3,
      child: FutureBuilder(
        future: findFullURL(imageURL),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return CachedNetworkImage(
              key: UniqueKey(),
              fit: BoxFit.cover,
              imageUrl: snapshot.data.toString(),
              fadeOutCurve: Curves.easeOutExpo,
              imageBuilder: (c, provider) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    image: DecorationImage(fit: BoxFit.cover, image: provider),
                  ),
                );
              },
              placeholder: (c, s) {
                return getCircularProgressBar();
              },
              errorWidget: (c, s, d) {
                return getCircularProgressBar();
              },
            );
          } else if (snapshot.hasError) {
            /*debug.log(
              'Error Fetching Image from display image - ${snapshot.error}',
            ); */
            return getCircularProgressBar();
          } else {
            return getCircularProgressBar();
          }
        },
      ),
    ),
  );
}

void getSnapbar(String title, message, {Icon? icon, Color? borderColor}) {
  Get.showSnackbar(
    GetSnackBar(
      titleText: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: MyApplication.attractiveColor1,
        ),
      ),
      messageText: Text(
        message,
        style: TextStyle(fontSize: 18, color: Colors.black),
      ),
      snackPosition: SnackPosition.TOP,
      margin: EdgeInsets.symmetric(horizontal: 15),
      borderRadius: 20,
      borderColor: borderColor ?? Colors.red,
      borderWidth: 5,
      backgroundColor: MyApplication.logoColor2,
      icon: icon ?? Icon(Icons.error, color: borderColor ?? borderColor),
      shouldIconPulse: false,
      duration: const Duration(seconds: 3),
    ),
  );
}

bool containsPlusAndNumbersOnly(String phoneNumber) {
  if (phoneNumber[0] != '+' || phoneNumber[1] != '2' || phoneNumber[2] != '7') {
    return false;
  }
  for (var charIndex = 3; charIndex < phoneNumber.length; charIndex++) {
    if (!(phoneNumber[charIndex] == '0' ||
        phoneNumber[charIndex] == '1' ||
        phoneNumber[charIndex] == '2' ||
        phoneNumber[charIndex] == '3' ||
        phoneNumber[charIndex] == '4' ||
        phoneNumber[charIndex] == '5' ||
        phoneNumber[charIndex] == '6' ||
        phoneNumber[charIndex] == '7' ||
        phoneNumber[charIndex] == '8' ||
        phoneNumber[charIndex] == '9')) {
      return false;
    }
  }
  return true;
}

bool isValidPhoneNumber(String phoneNumber) {
  return phoneNumber.isNotEmpty &&
      phoneNumber.length == 12 &&
      containsPlusAndNumbersOnly(phoneNumber) &&
      (phoneNumber.startsWith('+276') ||
          phoneNumber.startsWith('+277') ||
          phoneNumber.startsWith('+278'));
}

Widget retrieveTextField(
  String description,
  TextEditingController controller, {
  Color? color,
  IconData? iconData,
}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 15),
    child: TextField(
      maxLines: 10,
      minLines: 1,
      style: TextStyle(color: MyApplication.scaffoldBodyColor),
      cursorColor: MyApplication.scaffoldBodyColor,
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: iconData == null
            ? null
            : Icon(iconData, color: MyApplication.logoColor1),
        labelText: description,
        helperMaxLines: 10,
        labelStyle: TextStyle(
          fontSize: 14,
          color: color == null
              ? MyApplication.logoColor1
              : MyApplication.logoColor2,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: color == null
                ? MyApplication.logoColor1
                : MyApplication.logoColor2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: MyApplication.logoColor1),
        ),
      ),
      obscureText: false,
    ),
  );
}

class Globals {
  const Globals._();

  //static final auth = FirebaseAuth.instance;

  //static User? get firebaseUser => auth.currentUser;

  static final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
}
