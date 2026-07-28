import 'dart:io';

import 'package:contact/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ContactsListScreen extends StatefulWidget {
  final VoidCallback onContactDeleted;

  const ContactsListScreen({super.key, required this.onContactDeleted});

  @override
  State<ContactsListScreen> createState() => _ContactsListScreenState();
}

class _ContactsListScreenState extends State<ContactsListScreen> {
  @override
  Widget build(BuildContext context) {
    return AppConstants.contacts.isEmpty
        ? Column(
            children: [
              Expanded(
                flex: 2,
                child: Image.asset("assets/animation/empty_list_new.gif"),
              ),
              Expanded(
                child: Text(
                  "There is No Contacts Added Here",
                  style: TextStyle(
                    color: Color(0xffFFF1D4),
                    fontWeight: FontWeight.w500,
                    fontSize: 20,
                  ),
                ),
              ),
            ],
          )
        : Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    decoration: BoxDecoration(color: Color(0xffFFF1D4)),
                    // padding: EdgeInsets.all(15),
                    child: Column(
                      children: [
                        Expanded(
                          flex: 7,
                          child: Stack(
                            alignment: Alignment.bottomLeft,
                            children: [
                              SizedBox(
                                width: double.infinity,
                                child: AppConstants.contacts[index].userImage.isNotEmpty
                                ? Image.file(
                                  File(AppConstants.contacts[index].userImage),
                                  fit: BoxFit.cover,
                                )
                                : Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Image.asset("assets/images/img_default_picture.png",),
                                )
                              ),
                              Container(
                                padding: EdgeInsets.all(8),
                                margin: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Color(0xffFFF1D4),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  AppConstants.contacts[index].userName,
                                  style: TextStyle(
                                    color: Color(0xff29384D),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 5,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 5,
                                  right: 8,
                                  top: 15,
                                  left: 8,
                                ),
                                child: Row(
                                  children: [
                                    SvgPicture.asset("assets/icons/ico_email.svg"),
                                    SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        AppConstants.contacts[index].userEmail,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 5,
                                  horizontal: 8,
                                ),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 8),
                                      child: SvgPicture.asset(
                                        "assets/icons/ico_phone.svg",
                                      ),
                                    ),
                                    Text(
                                      AppConstants.contacts[index].userNumber,
                                      style: TextStyle(
                                        color: const Color(0xff29384D),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(vertical: 9),
                                margin: EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: Color(0xffF93E3E),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      AppConstants.contacts.removeAt(index);
                                    });
                                    widget.onContactDeleted();
                                  },
                                  child: Row(
                                    spacing: 8,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/icons/ico_trash.svg",
                                      ),
                                      Text(
                                        "Delete",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              itemCount: AppConstants.contacts.length,
            ),
          );
  }
}
