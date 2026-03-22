import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:minipro/datastorer/userdata.dart';
import 'package:minipro/functions/mongofunctions.dart';
import 'package:minipro/pages/mainflow/homepage.dart';

class Signup extends StatefulWidget {
  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController UID = TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "MINI PRO Sign Up",
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                  color: Colors.black),
            ),
            SizedBox(height: 40),
            TextField(
              controller: username,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelStyle:
                    TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.teal, width: 1.25),
                    borderRadius: BorderRadius.circular(14)),
                labelText: 'Enter Mobile Number',
                border: OutlineInputBorder(
                    borderSide: BorderSide(width: 1.25, color: Colors.black45),
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: password,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelStyle:
                    TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.teal, width: 1.25),
                    borderRadius: BorderRadius.circular(14)),
                labelText: 'Enter Password',
                border: OutlineInputBorder(
                    borderSide: BorderSide(width: 1.25, color: Colors.black45),
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: UID,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelStyle:
                    TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.teal, width: 1.25),
                    borderRadius: BorderRadius.circular(14)),
                labelText: 'Enter Unique ID',
                border: OutlineInputBorder(
                    borderSide: BorderSide(width: 1.25, color: Colors.black45),
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: name,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelStyle:
                    TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.teal, width: 1.25),
                    borderRadius: BorderRadius.circular(14)),
                labelText: 'Enter Name',
                border: OutlineInputBorder(
                    borderSide: BorderSide(width: 1.25, color: Colors.black45),
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
            SizedBox(height: 25),
            isLoading
                ? CupertinoActivityIndicator()
                : GestureDetector(
                    onTap: () async {
                      if (username.text.isNotEmpty &&
                          name.text.isNotEmpty &&
                          UID.text.isNotEmpty &&
                          password.text.isNotEmpty) {
                        setState(() {
                          isLoading = true;
                        });
                        var data = await Mongofunctions.createUser(
                            username.text,
                            name.text,
                            "Student",
                            UID.text,
                            password.text);
                        if (data == true) {
                          setState(() {
                            isLoading = false;
                            print("User Created");
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) =>
                                    Homepage(data: Userdata.userCreds)));
                          });
                        } else {
                          print("Unable to create user");
                        }
                      } else {
                        print("Please chekc teh fields");
                      }
                      // Mongofunctions.getUserInfo();
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 11),
                        decoration: BoxDecoration(
                            color: Colors.teal,
                            borderRadius: BorderRadius.circular(14)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Center(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Center(
                                      child: Text(
                                    'Continue',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12.5,
                                        color: Colors.white),
                                  )),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
            SizedBox(
              height: 50,
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context).pushReplacementNamed('/loginPage');
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black45)),
                child: Text(
                  "Login",
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                      color: Colors.black54),
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
