import 'package:flutter/material.dart';
import 'package:whatsapp_clone/Screens/Home/homeScreen.dart';
import 'package:whatsapp_clone/Widgets/uihelper.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: 80,
            ),
            UiHelper.CustomText(
                text: 'Profile info',
                height: 20,
                color: Color(0xff00A884),
                fontweight: FontWeight.bold),
            SizedBox(
              height: 50,
            ),
            UiHelper.CustomText(
                text: 'Please provide your name and an optional', height: 16),
            UiHelper.CustomText(text: 'profile photo', height: 16),
            SizedBox(
              height: 50,
            ),
            CircleAvatar(
              radius: 80,
              backgroundColor: Color(0x80D9D9D9),
              child: Image.asset(
                'assets/images/photo-camera 1.png',
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 300,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: '  Type your name here',
                      hintStyle: TextStyle(color: Color(0xff5E5E5E)),
                      border: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0XFF05AA82))),
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0XFF05AA82))),
                      focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0XFF05AA82))),
                    ),
                  ),
                ),
                SizedBox(
                  width: 13,
                ),
                Image.asset('assets/images/happy-face 1.png')
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: UiHelper.CustomButton(
          callback: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => HomeScreen()));
          },
          buttonname: 'Next'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
