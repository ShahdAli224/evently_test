import 'package:evently_test/ui/model/user_dm.dart';
import 'package:evently_test/ui/utils/app_assets.dart';
import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/app_styles.dart';
import 'package:evently_test/ui/widgets/app_text_field.dart';
import 'package:evently_test/ui/widgets/evently_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../firebase_utils/firestore_utility.dart';
import '../../utils/app_routes.dart';
import '../../utils/app_sign_with_google.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController=TextEditingController();
  @override
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.offWhite,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(AppAssets.evently),
                SizedBox(height: 48),
                Text("Create your account", style: AppStyles.blue24SemiBold),
                SizedBox(height: 24),
                AppTextField(
                  hint: "Enter your name",
                  prefixIcon: SvgPicture.asset(AppAssets.user),
                  controller: nameController,
                ),
                SizedBox(height: 16),
                AppTextField(
                  hint: "Enter your email",
                  prefixIcon: SvgPicture.asset(AppAssets.email),
                  controller: emailController,
                ),
                SizedBox(height: 16),
                AppTextField(
                  hint: "Enter your password",
                  prefixIcon: SvgPicture.asset(AppAssets.lock),
                  suffixIcon: SvgPicture.asset(AppAssets.eyeSlash),
                  controller: passwordController,
                ),
                SizedBox(height: 16),
                AppTextField(
                  hint: "Confirm your password",
                  prefixIcon: SvgPicture.asset(AppAssets.lock),
                  suffixIcon: SvgPicture.asset(AppAssets.eyeSlash),
                ),

                SizedBox(height: 45),
                buildSignUpButton(),
                SizedBox(height: 28),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account? ",
                        style: AppStyles.grey14Regular,
                      ),
                      Text(
                        "Login",
                        style: AppStyles.blue14SemiBold.copyWith(
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 38),
                Align(
                  alignment: AlignmentGeometry.center,
                  child: Text("Or", style: AppStyles.blue18Medium),
                ),
                SizedBox(height: 38),
                buildSignUpGoogleButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }


  // EventlyButton buildSignUpGoogleButton() {
  //   return EventlyButton(
  //     text: "Sign up with Google",
  //     onPress: () async {
  //       final user = await AuthService.signInWithGoogle();
  //       if (user != null && context.mounted) {
  //         Navigator.pushReplacement(
  //           context,
  //           AppRoutes.onBoarding(),
  //         );
  //       }
  //     },
  //     backgroundColor: AppColors.white,
  //     icon: Image.asset("assets/images/google image.png"),
  //     textStyle: AppStyles.blue18Medium,
  //   );
  // }
  EventlyButton buildSignUpGoogleButton() {
    return EventlyButton(
      text: "Sign up with Google",
      onPress: () async {
        final firebaseUser =
        await AuthService.signInWithGoogle();

        if (firebaseUser != null && context.mounted) {
          final userDm = UserDm(
            id: firebaseUser.user!.uid,
            name: firebaseUser.user!.displayName ?? firebaseUser.user!.email!.split('@').first,
            email: firebaseUser.user!.email ?? "",
            favoriteEvents: [],
          );

          // final userFromFirestore = await getOrCreateUser(userDm);
          // UserDm.currentUser = userFromFirestore;

          //UserDm.currentUser = userFromFirestore;

          Navigator.pushReplacement(
            context,
            AppRoutes.onBoarding(),
          );
        }
      },
      backgroundColor: AppColors.white,
      icon: Image.asset("assets/images/google image.png"),
      textStyle: AppStyles.blue18Medium,
    );
  }


  EventlyButton buildSignUpButton() {
    return EventlyButton(
      onPress: () async {
        final email = emailController.text.trim();
        final password = passwordController.text.trim();
        try {
          final credential = await FirebaseAuth.instance
              .createUserWithEmailAndPassword(email: email, password: password);
          UserDm.currentUser=UserDm(id: credential.user!.uid, name: nameController.text, email: email);
          createUserInFirestore(UserDm.currentUser!); // to add user data in firestore
          Navigator.push(context, AppRoutes.onBoarding());
        } on FirebaseAuthException catch (e) {
          if (e.code == 'weak-password') {
            print('The password provided is too weak.');
          } else if (e.code == 'email-already-in-use') {
            print('The account already exists for that email.');
          }
        } catch (e) {
          print(e);
        }
      },
      text: "Sign up",
    );
  }

}
