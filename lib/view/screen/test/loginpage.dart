import 'package:flutter/material.dart';
import 'package:red_crescent/view/screen/test/signuppage.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({Key? key}) : super(key: key);

  @override
  _SignInPageState createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _rememberMe = false;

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
                  'مرحبا بعودتك وجودك معنا',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'يرجى إدخال البيانات لتسجيل الدخول',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.g_mobiledata, color: Colors.white,size: 35,),
                        label: const Text('Google',style: TextStyle(color: Colors.white,fontSize: 16),),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 181, 26, 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.facebook, color: Colors.white),
                        label: const Text('Facebook',style: TextStyle(color: Colors.white,fontSize: 16),),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade800,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Row(
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 1,
                        color: Colors.grey,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        'أو',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        thickness: 1,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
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
                  controllerfield: _passwordController,
                  hinttext: 'أدخل كلمة المرور',
                  labeltext: 'كلمة المرور',
                  validatetype: 'password',
                  icon: Icons.lock,
                  ispass: true,
                  typenumber: false,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: _rememberMe,
                          onChanged: (value) {
                            setState(() {
                              _rememberMe = value ?? false;
                            });
                          },
                          activeColor: primaryColor,
                        ),
                        const Text('تذكرني'),
                      ],
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'نسيت كلمة المرور؟',
                        style: TextStyle(color: primaryColor),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'تسجيل الدخول',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('ليس لديك حساب؟ '),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const SignUpPage()));
                      },
                      child: const Text(
                        'إنشاء حساب',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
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
    const primaryColor = Colors.grey;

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