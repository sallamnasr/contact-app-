import 'package:contact/screens/build_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_constants.dart';
import 'contacts_list_screen.dart';

class HomeScreen extends StatefulWidget {
  static final String routeName = "home";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 8,
        children: [
          //Floating button to Delete
          ?AppConstants.contacts.isNotEmpty
          ? FloatingActionButton(
            backgroundColor: Color(0xffF93E3E),
            onPressed: () {
              setState(() {
                AppConstants.contacts.removeLast();
              });

            },
            child: SvgPicture.asset("assets/icons/ico_trash.svg"),
          )
          : null,
          //Floating button to Add
          ?AppConstants.contacts.length < 6 
          ? FloatingActionButton(
            backgroundColor: Color(0xffFFF1D4),
            onPressed: () {
              showModalBottomSheet(
                isScrollControlled: true,
                clipBehavior: Clip.antiAlias,
                shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
                context: context,
                builder: (context) {
                  return Container(
                    color: const Color(0xff29384D),
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom,
                    ),
                    child: BuildBottomSheet(
                      onContactAdded: () => setState(() {}),
                    ),
                  );
                },
              );
            },
            child: SvgPicture.asset("assets/icons/ico_plus.svg"),
          )
          : null,
        ],
      ),

      backgroundColor: const Color(0xff29384D),
      appBar: AppBar(
        backgroundColor: const Color(0xff29384D),
        elevation: 0,
        centerTitle: false,
        title: Container(
          margin: EdgeInsets.only(top: 15),
          child: Image.asset(
            "assets/images/img_route_logo_small.png",
            height: 40,
            fit: BoxFit.contain,
          ),
        ),
      ),
      body: ContactsListScreen(onContactDeleted: () => setState(() {

      })),
    );
  }
}
