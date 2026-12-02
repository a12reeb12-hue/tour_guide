
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import 'package:travel_dna/core/utilitis/theme.dart';
import 'package:travel_dna/screens/routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  // LOGIN FUNCTION

  void loginUser() {

    String email = emailController.text.trim().toLowerCase();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {

      Get.snackbar(
        "Error",
        "Please fill all fields",
      );

    } else if (password != "12345678") {

      Get.snackbar(
        "Error",
        "Incorrect Password",
      );

    } else if (email == "admin@gmail.com") {

      // ADMIN DASHBOARD

      Get.offNamed(AppRoutes.adminDashboard);

    } else if (email == "user@gmail.com") {

      // USER DASHBOARD

      Get.offNamed(AppRoutes.userDashboard);

    } else if (email == "tourguide@gmail.com") {

      // TOUR GUIDE DASHBOARD

      Get.offNamed(AppRoutes.tourGuideDashboard);

    } else {

      Get.snackbar(
        "Error",
        "Email address not registered",
      );

    }
  }

  // LOGIN FORM

  Widget loginForm() {

    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        const Text(
          "Welcome back, explorer.",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryColor,
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          "Log in to pick up where your curiosity left off.",
          style: TextStyle(
            fontSize: 15,
            color: Color(0xFF77766D),
          ),
        ),

        const SizedBox(height: 35),

        const Text(
          "Email Address",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColor,
          ),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,

          decoration: InputDecoration(
            hintText: "Enter your email",

            prefixIcon: const Icon(
              Icons.email_outlined,
              color: AppColors.primaryColor,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),

        const SizedBox(height: 20),

        const Text(
          "Password",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColor,
          ),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: passwordController,
          obscureText: true,

          decoration: InputDecoration(
            hintText: "Enter your password",

            prefixIcon: const Icon(
              Icons.lock_outline,
              color: AppColors.primaryColor,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),

        const SizedBox(height: 30),

        SizedBox(
          width: double.infinity,
          height: 50,

          child: ElevatedButton(

            onPressed: loginUser,

            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: Colors.white,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            child: const Text(
              "Login",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        const Center(
          child: Text(
            "New here? Create your account",
            style: TextStyle(
              color: AppColors.primaryColor,
            ),
          ),
        ),

      ],
    );
  }

  // RESPONSIVE SCREEN

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.backgroundColor,

      appBar: AppBar(
        title: const Text("Travel DNA"),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
      ),

      body: LayoutBuilder(

        builder: (context, constraints) {

          double screenWidth = constraints.maxWidth;

          // MOBILE VIEW

          if (screenWidth < 600) {

            return Center(

              child: SingleChildScrollView(

                padding: const EdgeInsets.all(22),

                child: loginForm(),

              ),
            );
          }

          // TABLET VIEW

          else if (screenWidth < 1024) {

            return Center(

              child: SingleChildScrollView(

                padding: const EdgeInsets.all(30),

                child: Container(

                  width: 550,

                  padding: const EdgeInsets.all(35),

                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF9EF),
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: loginForm(),

                ),
              ),
            );
          }

          // DESKTOP VIEW

          else {

            return Row(

              children: [

                // LEFT SIDE IMAGE

                Expanded(

                  flex: 1,

                  child: SizedBox(

                    height: double.infinity,

                    child: Image.asset(
                      'assets/images/image1.jpeg',
                      fit: BoxFit.cover,
                    ),

                  ),
                ),

                // RIGHT SIDE LOGIN FORM

                Expanded(

                  flex: 1,

                  child: Container(

                    height: double.infinity,

                    color: const Color(0xFFFFF9EF),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 45,
                      vertical: 30,
                    ),

                    child: Center(

                      child: SingleChildScrollView(

                        child: ConstrainedBox(

                          constraints: const BoxConstraints(
                            maxWidth: 450,
                          ),

                          child: loginForm(),

                        ),
                      ),
                    ),
                  ),
                ),

              ],
            );
          }

        },
      ),
    );
  }

  // DISPOSE CONTROLLERS

  @override
  void dispose() {

    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }
}
