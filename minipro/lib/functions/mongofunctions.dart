import 'package:minipro/datastorer/userdata.dart';
import 'package:mongo_dart/mongo_dart.dart';

class Mongofunctions {
  static String URL =
      "mongodb+srv://vasanthjammu:vasanthjammu@miniproject.t6nky9q.mongodb.net/minipro?retryWrites=true&w=majority&appName=Miniproject";

  static Future<bool> getUserInfo(String username, String password) async {
    bool loggedIn = false;
    var db = await Db.create(URL);
    await db.open();
    var collection = db.collection('users');
    var data = await collection.findOne(where.eq('username', username));
    await db.close();

    if (data != null) {
      print(data);
      Userdata.userCreds = data;
      if (data['password'] == password) {
        loggedIn = true;
      }
    }

    return loggedIn;
  }

  static Future<bool> createUser(String number, String name, String role,
      String UID, String password) async {
    bool done = false;
    var db = await Db.create(URL);
    await db.open();
    var collection = db.collection('users');
    var data = await collection.insertOne({
      'username': number,
      'name': name,
      'role': role,
      'UID': UID,
      'password': password,
      'attendedClasses': 0
    });
    Userdata.userCreds = {
      'username': number,
      'name': name,
      'role': role,
      'UID': UID,
      'password': password,
      'attendedClasses': 0
    };
    await db.close();
    if (data.isSuccess) {
      done = true;
    }
    return done;
  }

  static Future<bool> addAttendance(String UID) async {
    bool done = false;
    var db = await Db.create(URL); // Replace URL with your actual MongoDB URI
    await db.open();

    var collection = db.collection('users');

    var result = await collection.updateOne(
      where.eq('UID', UID), // UID must match 'username' field in DB
      modify.inc('attendedClasses', 1), // Increment attendance by 1
    );

    await db.close();

    if (result.isSuccess) {
      done = true;
      print("Attendance updated for UID: $UID");
    } else {
      print("Attendance update failed for UID: $UID");
    }

    return done;
  }
}
