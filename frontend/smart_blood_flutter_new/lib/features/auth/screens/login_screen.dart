import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

import '../models/login_request_model.dart';
import '../providers/auth_provider.dart';

import '../widgets/custom_text_field.dart';
import '../widgets/social_divider.dart';

import 'forgot_password_screen.dart';
import 'register_screen.dart';

import '../../donors/screens/donor_dashboard_screen.dart';
import '../../hospital/screens/hospital_dashboard_screen.dart';
import '../../blood_bank/screens/blood_bank_dashboard_screen.dart';
import '../../admin/screens/admin_dashboard_screen.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

final TextEditingController emailController =
TextEditingController();

final TextEditingController passwordController =
TextEditingController();

bool isPasswordHidden = true;
bool rememberMe = false;

@override
void dispose() {
emailController.dispose();
passwordController.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {

final authProvider =
Provider.of<AuthProvider>(context);

return Scaffold(

backgroundColor: AppColors.background,

appBar: AppBar(
backgroundColor: AppColors.background,
elevation: 0,
),

body: SafeArea(

child: SingleChildScrollView(

padding: const EdgeInsets.symmetric(
horizontal: 24,
),

child: Form(

key: _formKey,

child: Column(

children: [

const SizedBox(height: 20),

Image.asset(
"assets/images/logo.png",
height: 110,
),

const SizedBox(height: 20),

Text(
"Welcome Back",
style: AppTextStyles.heading,
),

const SizedBox(height: 8),

Text(
"Sign in to continue",
style: AppTextStyles.caption,
),

const SizedBox(height: 40),
CustomTextField(

controller: emailController,

hintText: "Email",

prefixIcon: Icons.person_outline,

keyboardType: TextInputType.emailAddress,

validator: (value) {

if (value == null || value.trim().isEmpty) {
return "Email is required";
}

if (!RegExp(
r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$',
).hasMatch(value.trim())) {
return "Enter a valid email";
}

return null;
},
),
const SizedBox(height: 20),

CustomTextField(

controller: passwordController,

hintText: "Password",

prefixIcon: Icons.lock_outline,

obscureText: isPasswordHidden,

validator: (value) {

if (value == null || value.isEmpty) {
return "Password is required";
}

if (value.length < 8) {
return "Password must be at least 8 characters";
}

return null;
},

suffixIcon: IconButton(

icon: Icon(

isPasswordHidden
? Icons.visibility_off
: Icons.visibility,

),

onPressed: () {

setState(() {

isPasswordHidden =
!isPasswordHidden;

});

},

),

),
const SizedBox(height: 10),

Row(
children: [

Checkbox(
value: rememberMe,
activeColor: AppColors.primary,
onChanged: (value) {
setState(() {
rememberMe = value!;
});
},
),

const Text("Remember Me"),

const Spacer(),

TextButton(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (_) =>
const ForgotPasswordScreen(),
),
);
},
child: const Text("Forgot Password?"),
),

],
),
const SizedBox(height: 15),

SizedBox(
width: double.infinity,
height: 55,

child: ElevatedButton(

onPressed: authProvider.isLoading
? null
: () async {

if (!_formKey.currentState!.validate()) {
return;
}

try {

final request = LoginRequestModel(
email: emailController.text.trim(),
password: passwordController.text.trim(),
);

await authProvider.login(request);

if (!context.mounted) return;

final role =
authProvider.currentUser?.role;

switch (role) {

case "DONOR":

Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (_) =>
const DonorDashboardScreen(),
),
);
return;

case "HOSPITAL":

Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (_) =>
const HospitalDashboardScreen(),
),
);
return;

case "BLOOD_BANK":

Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (_) =>
const BloodBankDashboardScreen(),
),
);
return;

case "ADMIN":

Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (_) =>
const AdminDashboardScreen(),
),
);
return;

default:

throw Exception(
"Unknown user role: $role",
);
}

} catch (e) {

if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(

SnackBar(
backgroundColor: Colors.red,
content: Text(e.toString()),
),

);
}
},

child: authProvider.isLoading

? const SizedBox(
height: 22,
width: 22,
child: CircularProgressIndicator(
color: Colors.white,
strokeWidth: 2.5,
),
)

: const Text(
"LOGIN",
style: TextStyle(
fontSize: 16,
fontWeight: FontWeight.bold,
),
),

),
),
const SizedBox(height: 30),

const SocialDivider(),

const SizedBox(height: 30),
Row(

mainAxisAlignment:
MainAxisAlignment.center,

children: [

Text(
"Don't have an account? ",
style: AppTextStyles.body,
),

  GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const RegisterScreen(),
        ),
      );
    },
    child: const Text(
      "Register",
      style: TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),

],

),

const SizedBox(height: 40),
],
),
),
),
),
);
}
}