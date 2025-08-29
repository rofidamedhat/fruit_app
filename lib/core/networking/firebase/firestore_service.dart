import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tharwat_fruits_hub/core/networking/data_base_service.dart';

class FirestoreService implements DataBaseService {
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  //دي خاصه بالسيرفس مش بمكان محدد انا هندهها فيها يعني ممكن اندهها في كل الابليكشم
  @override
  Future<void> addData({
    required String path,
    required Map<String, dynamic> data,
    String? documentId,
  }) async {
    if (documentId != null) {
      await firestore.collection(path).doc(documentId).set(data);
    } else {
      await firestore.collection(path).add(data);
    }
  }

  @override
  Future<Map<String, dynamic>> getData({
    required String path,
    required String documentId,
  }) async {
    final data = await firestore.collection(path).doc(documentId).get();
    return data.data()!;
  }

  @override
  Future<bool> checkData({
    required String path,
    required String documentId,
  }) async {
    var data = await firestore.collection(path).doc(documentId).get();
    return data.exists;
  }
}
