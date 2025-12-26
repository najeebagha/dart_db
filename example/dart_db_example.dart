import 'package:dart_db/dart_db.dart';

void main() async {
  await FirebaseFirestore.instance.init();

  var usersRef1 = FirebaseFirestore.instance.collection('users');

  await usersRef1.doc('user123').set({
    'name': 'agha',
    'age': 33,
    'email': 'noormoh3@gmail.com',
  });

  var querySnapshot = await usersRef1.where('age', isGreaterThan: 30).get();

  for (var doc in querySnapshot.docs) {
    print("User: id ${doc.id}${doc.data()}");
  }

  // --- Realtime Listen ---
  usersRef1.snapshots().listen((snapshot) {
    print("Database changed! New count: ${snapshot.docs.length}");
  });
}
