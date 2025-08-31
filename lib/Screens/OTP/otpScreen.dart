import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:whatsapp_clone/Screens/Profile/profileScreen.dart';
import 'package:whatsapp_clone/Widgets/uihelper.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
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
                text: 'Verifying your number',
                height: 20,
                color: Color(0xff00A884),
                fontweight: FontWeight.bold),
            SizedBox(
              height: 30,
            ),
            UiHelper.CustomText(
                text: " You've tried to register +911234567890", height: 16),
            SizedBox(
              height: 5,
            ),
            UiHelper.CustomText(
                text: " recently. Wait before requesting an sms or a call.",
                height: 16),
            SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UiHelper.CustomText(text: 'with your code.', height: 16),
                UiHelper.CustomText(
                    text: ' Wrong number?',
                    height: 16,
                    color: Color(0xff00A884)),
              ],
            ),
            SizedBox(
              height: 30,
            ),
            OtpTextField(
              fieldWidth: 60,
              numberOfFields: 6,
              showFieldAsBox: true,
              decoration: InputDecoration(
                border: InputBorder.none,
              ),
              borderRadius: BorderRadius.circular(15),
              filled: true,
              fillColor: Color(0x80D9D9D9),
            ),
            SizedBox(
              height: 50,
            ),
            UiHelper.CustomText(
                text: 'Didn’t receive code?',
                height: 16,
                color: Color(0xff00A884)),
          ],
        ),
      ),
      floatingActionButton: UiHelper.CustomButton(
          callback: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => ProfileScreen()));
          },
          buttonname: 'Next'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
