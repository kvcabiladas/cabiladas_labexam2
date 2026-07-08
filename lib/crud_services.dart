import 'package:cloud_firestore/cloud_firestore.dart';

class CrudService {
  final CollectionReference items = FirebaseFirestore.instance.collection(
    'items',
  );

  Future<void> addItem(String name) {
    //CREATE
    return items.add({'name': name, 'createdAt': Timestamp.now()});
  }

  //READ
  Stream<QuerySnapshot> getItems() {
    return items.snapshots();
  }

  //UPDATE
  Future<void> updateItem(String id, String name) {
    return items.doc(id).update({'name': name});
  }

  //DELETE
  Future<void> deleteItem(String id) {
    return items.doc(id).delete();
  }
}
