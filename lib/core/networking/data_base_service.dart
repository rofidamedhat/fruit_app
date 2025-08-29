abstract class DataBaseService {
  //path reference to => at the FIREBASE (COLLECTION NAME)
  //                  => at APIS (ENDPOINTS)
  Future<void> addData({required String path,required Map<String, dynamic> data,String? documentId});

  //documentId reference to => at the FIREBASE (uid)
  //                        => at APIS (token)
  Future<Map<String,dynamic>> getData({required String path, required String documentId});
  Future<bool> checkData({required String path, required String documentId});
} 
