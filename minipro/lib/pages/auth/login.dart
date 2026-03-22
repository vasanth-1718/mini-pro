import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:minipro/datastorer/userdata.dart';
import 'package:minipro/functions/mongofunctions.dart';
import 'package:minipro/pages/mainflow/homepage.dart';

class Login extends StatefulWidget {
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController username = TextEditingController();

  TextEditingController password = TextEditingController();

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
              "MINI PRO Login",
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
                labelText: 'Mobile Number',
                border: OutlineInputBorder(
                    borderSide: BorderSide(width: 1.25, color: Colors.black45),
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: password,
              decoration: InputDecoration(
                labelStyle:
                    TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.teal, width: 1.25),
                    borderRadius: BorderRadius.circular(14)),
                labelText: 'Password',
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
                          password.text.isNotEmpty) {
                        setState(() {
                          isLoading = true;
                        });
                        var data = await Mongofunctions.getUserInfo(
                            username.text, password.text);
                        if (data == true) {
                          print('Login success');
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) =>
                                  Homepage(data: Userdata.userCreds),
                            ),
                            (Route<dynamic> route) =>
                                false, // remove every previous route
                          );
                        } else {
                          print('Creds are Wrong');
                        }
                        setState(() {
                          isLoading = false;
                        });
                      } else {
                        print('Enter the Creds');
                      }

                      // Mongofunctions.createUser(
                      //     '9030330349', 'Srikar GCV', "Professor", "ECX6969");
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
                Navigator.of(context).pushReplacementNamed('/signUpPage');
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black45)),
                child: Text(
                  "Sign UP",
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
