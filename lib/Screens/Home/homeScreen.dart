import 'package:flutter/material.dart';
import 'package:whatsapp_clone/Screens/Home/Calls/callsScreen.dart';
import 'package:whatsapp_clone/Screens/Home/Camera/cameraScreen.dart';
import 'package:whatsapp_clone/Screens/Home/Chats/chatsScreen.dart';
import 'package:whatsapp_clone/Screens/Home/Status/statusScreen.dart';
import 'package:whatsapp_clone/Widgets/uihelper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            bottom: TabBar(
              tabs: [
                Tab(
                  icon: Icon(Icons.camera_alt),
                ),
                Tab(
                  text: 'CHATS',
                ),
                Tab(
                  text: 'STATUS',
                ),
                Tab(
                  text: 'CALLS',
                ),
              ],
              indicatorColor: Colors.white,
            ),
            automaticallyImplyLeading: false,
            toolbarHeight: 100,
            title: UiHelper.CustomText(
                text: 'WhatsApp',
                height: 20,
                color: Colors.white,
                fontweight: FontWeight.bold),
            actions: [
              IconButton(
                  onPressed: () {},
                  icon: Image.asset('assets/images/Search.png')),
              IconButton(onPressed: () {}, icon: Icon(Icons.more_vert_sharp))
            ],
          ),
          body: TabBarView(children: [
            CameraScreen(),
            ChatsScreen(),
            StatusScreen(),
            CallsScreen(),
          ]),
        ));
  }
}
