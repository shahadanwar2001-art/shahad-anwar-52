import 'package:flutter/material.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final userName = _nameController.text.trim();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم تسجيل الدخول بنجاح!')),
      );

      // الانتقال إلى الصفحة الرئيسية وتمرير اسم المستخدم
      Navigator.pushReplacementNamed(
        context,
        '/indexpage',
        arguments: {'userName': userName},
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xFFEAE0C8),
      appBar: AppBar(title: Text('تسجيل الدخول',style: TextStyle(color: Colors.black),)
        ,backgroundColor:Color(0xFFEAE0C8),),
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children:[
           SizedBox(height: 40),
           Icon(Icons.lock_open_rounded, size: 80, color: Colors.black),
           SizedBox(height: 40),

          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(labelText: 'الاسم الكامل',labelStyle:TextStyle(fontSize: 25,color:Colors.black)
                , prefixIcon: Icon(Icons.person,color: Colors.black,),
                border: OutlineInputBorder(),fillColor:Colors.black),
            validator: (value) => value == null || value.isEmpty ? 'الرجاء إدخال الاسم' : null,
          ), SizedBox(height: 20),

          TextFormField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'البريد الإلكتروني',labelStyle:TextStyle(fontSize: 25,color:Colors.black),
                  prefixIcon: Icon(Icons.email,color: Colors.black,),
                  border: OutlineInputBorder(),fillColor:Colors.black),
              keyboardType: TextInputType.emailAddress,
              validator: (value) => value == null || value.isEmpty || !value.contains('@') ? 'صيغة بريد إلكتروني غير صحيحة' : null,
        ),
         SizedBox(height: 20),
        TextFormField(
          controller: _passwordController,
          decoration: InputDecoration(labelText: 'كلمة المرور',labelStyle:TextStyle(fontSize: 25,color:Colors.black),
              prefixIcon: Icon(Icons.lock,color: Colors.black,),
              border: OutlineInputBorder(),fillColor:Colors.black),
          obscureText: true,
          validator: (value) => value == null || value.length < 6 ? 'يجب أن تكون كلمة المرور 6 أحرف على الأقل' : null,
        ),
        SizedBox(height: 40),

        ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 50),
            backgroundColor: Color(0xFF536878),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child:Text('تسجيل الدخول', style: TextStyle(fontSize: 25, color: Colors.white)),
        ),
        ],
      ),
    ),
    ),
    );
  }
}