import 'dart:io';
import 'package:contact/app_files/contact_list.dart';
import 'package:contact/app_files/data_preview.dart';
import 'package:contact/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:image_picker/image_picker.dart';
import '../app_files/input_field.dart';

class BuildBottomSheet extends StatefulWidget {
  final VoidCallback onContactAdded;

  const BuildBottomSheet({super.key, required this.onContactAdded});

  @override
  State<BuildBottomSheet> createState() => _BuildBottomSheetState();
}

class _BuildBottomSheetState extends State<BuildBottomSheet> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  XFile? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  final _formKey = GlobalKey<FormState>();
  
  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null) {
      setState(() {
        _selectedImage = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          Row(
            children: [
              InkWell(
                onTap: _pickImage,
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    border: BoxBorder.all(color: Color(0xffFFF1D4)),
                  ),
                  child: _selectedImage ==null
                  ? Lottie.asset("assets/animation/image_picker.json")
                      : ClipRRect(
                        borderRadius:BorderRadius.circular(28) ,
                        child: Image.file(
                                            File(_selectedImage!.path),
                                            fit: BoxFit.cover,height: MediaQuery.of(context).size.height *0.15,width:MediaQuery.of(context).size.width* 0.30,
                                          ),
                      ),

                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 16,
                    children: [
                      UserName(
                        text: usernameController.text.isNotEmpty
                            ? usernameController.text
                            : "User Name",
                      ),
                      Divider(
                        height: 0,
                        thickness: 0,
                        color: Color(0xffFFF1D4),
                      ),
                      UserEmail(
                        text: emailController.text.isNotEmpty
                            ? emailController.text
                            : "example@email.com",
                      ),
                      Divider(
                        height: 0,
                        thickness: 0,
                        color: Color(0xffFFF1D4),
                      ),
                      UserPhoneNumber(
                        text: phoneNumberController.text.isNotEmpty
                            ? phoneNumberController.text
                            : "+200000000000",
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Form(
            key: _formKey,
            child: Column(
              spacing: 8,
              children: [
                InputField(
                  hint: "Enter User Name",
                  editingController: usernameController,
                  stateRefresh: (value) {
                    setState(() {});
                  },
                ),
                InputField(
                  hint: "Enter User Email",
                  editingController: emailController,
                  stateRefresh: (value) {
                    setState(() {});
                  },
                ),
                InputField(
                  hint: "Enter User Phone",
                  editingController: phoneNumberController,
                  stateRefresh: (value) {
                    setState(() {});
                  },
                ),
                //add User Button
                InkWell(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      AppConstants.contacts.add(
                        ContactList(
                          userName: usernameController.text,
                          userEmail: emailController.text,
                          userNumber: phoneNumberController.text,
                          userImage: _selectedImage?.path ?? "",
                        ),
                      );

                      widget.onContactAdded();
                      Navigator.pop(context);
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xffFFF1D4),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    alignment: Alignment.center,
                    width: double.infinity,
            
                    child: Text(
                      "Enter User",
                      style: TextStyle(
                        color: Color(0xff29384D),
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

