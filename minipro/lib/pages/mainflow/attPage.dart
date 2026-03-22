import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:minipro/datastorer/userdata.dart';
import 'package:minipro/functions/mongofunctions.dart';
import 'package:minipro/pages/mainflow/addAtt.dart';
import 'package:minipro/pages/mainflow/homepage.dart';

class Attpage extends StatefulWidget {
  @override
  State<Attpage> createState() => _AttpageState();
}

class _AttpageState extends State<Attpage> {
  final first = AddAttStore.all.first;

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    print(first);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  backgroundColor: Colors.grey[200],
                  radius: MediaQuery.sizeOf(context).width / 6,
                  foregroundImage: NetworkImage(
                    "https://api.dicebear.com/9.x/lorelei/png?seed=Andrea&backgroundType=gradientLinear&earrings[]&mouth=happy01,happy02,happy03,happy04,happy05,happy06,happy07,happy08,happy09,happy10,happy11,happy12,happy13,happy14,happy15,happy16,happy17,happy18",
                  ),
                  child: Icon(Icons.person,
                      size: 30, color: Colors.grey), // fallback icon
                ),
              ),
              const SizedBox(height: 30),
              // _infoTile("Mobile Number : ${first.username}"),
              const SizedBox(height: 12),
              _infoTile("Name : ${first.name}"),
              const SizedBox(height: 12),
              _infoTile("UID : ${first.uid}"),
              // const SizedBox(height: 12),
              // _infoTile("Total Attendance : ${first.attendedClasses}"),
              const SizedBox(height: 30),
              isLoading
                  ? Center(child: CupertinoActivityIndicator())
                  : GestureDetector(
                      onTap: () async {
                        setState(() {
                          isLoading = true;
                        });
                        var data =
                            await Mongofunctions.addAttendance(first.uid);
                        setState(() {
                          isLoading = false;
                        });
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) =>
                                Homepage(data: Userdata.userCreds),
                          ),
                          (Route<dynamic> route) =>
                              false, // remove every previous route
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20, vertical: 11.75),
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
                                      'Add Attendance',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12.75,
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
                height: 40,
              ),
              GestureDetector(
                onTap: () async {
                  Navigator.of(context).pushReplacementNamed('/loginPage');
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20, vertical: 11.75),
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
                                'Go to Login Page',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12.75,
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
              fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black),
        ),
      ),
    );
  }
}
