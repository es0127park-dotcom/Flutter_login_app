import 'package:flutter/material.dart';
import 'package:login_app/components/custom_text_form_field.dart';
import 'package:login_app/size.dart';

class CustomForm extends StatelessWidget {
  final _formKey = GlobalKey<FormState>(); // 2. 글로벌 Key

  @override
  Widget build(BuildContext context) {
    return Form(
      // 2. 글로벌 Key를 Form 태그에 연결하여 해당 Key로 Form 상태 관리할 수 있음
      key: _formKey,
      child: Column(
        children: [
          CustomTextFormField(text: "Email"),
          SizedBox(height: medium_gap),
          CustomTextFormField(text: "Id"),
          SizedBox(height: medium_gap),
          CustomTextFormField(text: "Password"),
          SizedBox(height: large_gap),
          TextButton(
            onPressed: () {
              // 유효성 검사
              if (_formKey.currentState!.validate()) {
                Navigator.pushNamed(context, "/home");
              }
            },
            child: Text("Login"),
          ),
        ],
      ),
    );
  }
}
