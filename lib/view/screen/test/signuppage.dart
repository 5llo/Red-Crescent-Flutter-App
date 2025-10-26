import 'package:flutter/material.dart';
import 'package:red_crescent/view/screen/test/loginpage.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({Key? key}) : super(key: key);

  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  String role = 'متطوع';

  @override
  Widget build(BuildContext context) {
    const primaryColor =  Color.fromARGB(255, 9, 117, 206);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                const Text(
                  'إنشاء حساب',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'الرجاء إدخال معلوماتك الشخصية كاملة',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
                const SizedBox(height: 30),
                _CustomTextField(
                  controllerfield: _usernameController,
                  hinttext: 'أدخل اسم المستخدم',
                  labeltext: 'اسم المستخدم',
                  validatetype: 'text',
                  icon: Icons.person,
                  ispass: false,
                  typenumber: false,
                ),
                const SizedBox(height: 16),
                _CustomTextField(
                  controllerfield: _emailController,
                  hinttext: 'أدخل البريد الإلكتروني',
                  labeltext: 'البريد الإلكتروني',
                  validatetype: 'email',
                  icon: Icons.email,
                  ispass: false,
                  typenumber: false,
                ),
                const SizedBox(height: 16),
                _CustomTextField(
                  controllerfield: _passwordController,
                  hinttext: 'أدخل كلمة المرور',
                  labeltext: 'كلمة المرور',
                  validatetype: 'password',
                  icon: Icons.lock,
                  ispass: true,
                  typenumber: false,
                ),
                const SizedBox(height: 16),
                _CustomTextField(
                  controllerfield: _confirmPasswordController,
                  hinttext: 'تأكيد كلمة المرور',
                  labeltext: 'تأكيد كلمة المرور',
                  validatetype: 'password',
                  icon: Icons.lock_outline,
                  ispass: true,
                  typenumber: false,
                ),
                const SizedBox(height: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'اختر الدور',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Radio<String>(
                          value: 'متطوع',
                          groupValue: role,
                          onChanged: (value) {
                            setState(() {
                              role = value!;
                            });
                          },
                          activeColor: primaryColor,
                        ),
                        const Text('متطوع'),
                        const SizedBox(width: 16),
                        Radio<String>(
                          value: 'أدمن',
                          groupValue: role,
                          onChanged: (value) {
                            setState(() {
                              role = value!;
                            });
                          },
                          activeColor: primaryColor,
                        ),
                        const Text('أدمن'),
                        const SizedBox(width: 16),
                        Radio<String>(
                          value: 'مدير مؤسسة',
                          groupValue: role,
                          onChanged: (value) {
                            setState(() {
                              role = value!;
                            });
                          },
                          activeColor: primaryColor,
                        ),
                        const Text('مدير مؤسسة'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'إنشاء حساب',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('لديك حساب بالفعل؟ '),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const SignInPage()),
                        );
                      },
                      child: InkWell(
                        onTap: () {
                          
                          Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const SignInPage()));
                        },
                        child: const Text(
                          'تسجيل الدخول',
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




class _CustomTextField extends StatelessWidget {
  final TextEditingController? controllerfield;
  final String hinttext;
  final String labeltext;
  final String validatetype;
  final IconData icon;
  final bool ispass;
  final bool typenumber;

  const _CustomTextField({
    this.controllerfield,
    required this.hinttext,
    required this.labeltext,
    required this.validatetype,
    required this.icon,
    required this.ispass,
    required this.typenumber,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color.fromARGB(255, 204, 201, 201);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labeltext,
          style: const TextStyle(color: Colors.black87,fontSize: 14,fontWeight: FontWeight.bold)
       //   AppTextStyles.cairo14Bold.copyWith(color: Colors.black87),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controllerfield,
          obscureText: ispass,
          keyboardType:
              typenumber ? TextInputType.number : TextInputType.emailAddress,
          validator: (val) =>
              val == null || val.isEmpty ? 'هذا الحقل مطلوب' : null,
          decoration: InputDecoration(
            hintText: hinttext,
            prefixIcon: Icon(icon, color: primaryColor),
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: primaryColor, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}