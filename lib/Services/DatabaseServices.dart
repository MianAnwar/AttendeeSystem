import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class DatabaseServices {
  final CollectionReference dataCollection =
      FirebaseFirestore.instance.collection("users");

// add user attendence...
  Future addUserAttendence(String email, String scanInfo) async {
    DateFormat f = DateFormat("yyyy-MM-dd");
    String todayDate = f.format(DateTime.now()); //2020-11-1
    String key = email.trim().toLowerCase();

    CollectionReference attCollection =
        FirebaseFirestore.instance.collection(todayDate);

    var h = (DateTime.now().hour % 12).toString();
    var m = (DateTime.now().minute).toString();
    var cc = (DateTime.now().hour) > 12 ? "pm" : "am";

    DocumentReference docRef = attCollection.doc(key);
    int result = -1;
    try {
      await FirebaseFirestore.instance.runTransaction((transaction) async {
        DocumentSnapshot snap = await transaction.get(docRef);
        if (snap.exists) {
          result = 0;
          return;
        }
        transaction.set(docRef, {
          'Room': scanInfo,
          'Time': h + ":" + m + " " + cc,
        });
        result = 1;
      });
    } catch (e) {
      result = -1;
    }
    return result;
  }
}
