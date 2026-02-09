import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_test/ui/model/user_dm.dart';
import 'package:evently_test/ui/utils/app_assets.dart';
import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/app_routes.dart';
import 'package:evently_test/ui/utils/app_styles.dart';
import 'package:evently_test/ui/widgets/app_text_field.dart';
import 'package:evently_test/ui/widgets/evently_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../firebase_utils/firestore_utility.dart';
import '../../utils/app_sign_with_google.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController=TextEditingController();
  final passwordController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.offWhite,
        body:
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(AppAssets.evently),
                SizedBox(height: 48,),
                Text("Login to your account",style: AppStyles.blue24SemiBold,),
               SizedBox(height: 24,),
                AppTextField(hint: "Enter your email",prefixIcon: SvgPicture.asset(AppAssets.email),controller: emailController,),
                SizedBox(height: 16,),
                AppTextField(hint: "Enter your password",prefixIcon: SvgPicture.asset(AppAssets.lock),
                  suffixIcon: SvgPicture.asset(AppAssets.eyeSlash),controller: passwordController,),
                SizedBox(height: 8,),
                Text("Forget Password?",
                  textAlign: TextAlign.end,
                  style: AppStyles.blue14SemiBold.copyWith(
                  decoration: TextDecoration.underline
                ),),
                SizedBox(height: 45,),
                buildLoginButton(),
                SizedBox(height: 48,),
                InkWell(
                  onTap: (){
                    Navigator.push(context, AppRoutes.register());
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don’t have an account ? ",style: AppStyles.grey14Regular,),
                      Text("Signup",style: AppStyles.blue14SemiBold.copyWith(
                        decoration: TextDecoration.underline
                      ),)
                    ],
                  ),
                ),
                SizedBox(height: 48,),
                Align(
                    alignment: AlignmentGeometry.center,
                    child: Text("Or",style: AppStyles.blue18Medium,)),
                SizedBox(height: 48,),
                EventlyButton(text: "Login with Google", onPress: () async {
                  final user = await AuthService.signInWithGoogle();
                  if (user != null && context.mounted) {
                    Navigator.pushReplacement(
                      context,
                      AppRoutes.navigation(),
                    );
                  }
                },
                  backgroundColor: AppColors.white,
                  icon: Image.asset("assets/images/google image.png"),
                textStyle: AppStyles.blue18Medium,)

              ],
            ),
          ),
        ),
      ),
    );
  }


  EventlyButton buildLoginButton() {
     return  EventlyButton(onPress: () async {
       try {
         final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
             email: emailController.text.trim(),
             password: passwordController.text.trim(),
         );
         UserDm.currentUser =await getUserDataFromFirestore(credential.user!.uid);
         Navigator.push(context, AppRoutes.navigation());
       } on FirebaseAuthException catch (e) {
         if (e.code == 'user-not-found') {
           print('No user found for that email.');
         } else if (e.code == 'wrong-password') {
           print('Wrong password provided for that user.');
         }
       }
     },text: "Login",);}

}
