import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';

class SignUp extends StatefulWidget {
  const SignUp({
    Key? key,
  }) : super(
          key: key,
        );

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final nicknameController = TextEditingController();
  final univController = TextEditingController();
  bool autoValidate = false;
  void complete() {
    if (formKey.currentState!.validate()) {
      Get.back(result: {
        'name' : nameController.text.trim(),
        'nickname' : nicknameController.text.trim(),
        'univ' : univController.text.trim(),
      });
    } else {
      autoValidate = true;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back(result: null);
          },
          color: Colors.black,
          iconSize: 20.0.sp,
          icon: const Icon(Icons.chevron_left),
        ),
      ),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 10.0.wp),
          child: Column(
            children: [
              SizedBox(
                height: 5.0.hp,
              ),
              Row(
                children: [
                  Text(
                    '회원가입',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 5.0.hp,
              ),
              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // CircleAvatar(
                    //   radius: 15.0.wp,
                    //   backgroundImage: const AssetImage('assets/icons/profile_shadow.png'),
                    //   backgroundColor: Colors.white,
                    // ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        '프로필 사진 바꾸기',
                        style: TextStyle(fontSize: 9.0.sp, fontWeight: FontWeight.w600, color: Colors.black),
                      ),
                    ),
                    buildTextField('이름', nameController),
                    buildTextField('닉네임', nicknameController),
                    buildTextField('소속', univController),
                  ],
                ),
              ),
              SizedBox(
                height: 5.0.hp,
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(80.0.wp, 10.0.wp),
                  backgroundColor: Colors.black45,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(1.5.wp),
                  ),
                ),
                onPressed: () {
                  complete();
                },
                child: Text(
                  '작성 완료',
                  style: TextStyle(fontSize: 13.0.sp, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 4.0.wp,
        ),
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 11.0.sp,
          ),
        ),
        SizedBox(
          height: 2.0.wp,
        ),
        TextFormField(
          controller: controller,
          autovalidateMode: autoValidate? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
          validator: (value) {
            if (value!.isEmpty) {
              return '값을 입력해주세요';
            }
            return null;
          },
          style: TextStyle(
            fontSize: 11.0.sp,
          ),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.all(3.0.wp),
            hintText: '$label을 입력해주세요.',
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(1.5.wp),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(1.5.wp),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(1.5.wp),
            ),
          ),
        ),
      ],
    );
  }
}
