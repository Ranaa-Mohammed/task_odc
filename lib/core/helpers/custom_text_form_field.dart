import 'package:flutter/material.dart';
import 'package:task_odc/core/constants/app_colors.dart';

class CustomTextFormField extends StatefulWidget {
   const CustomTextFormField({super.key, required this.text, required this.prefixIcon, this.suffixIcon, required this.textInputType
   , this.obscureText = false, required this.controller, required this.textInputAction, this.onPressed});


  final String text;
  final IconData prefixIcon;
    final IconData? suffixIcon;
  final TextEditingController controller;
  final TextInputType textInputType;
  final bool obscureText;
  final TextInputAction textInputAction;
  final void Function()? onPressed;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Container(
        decoration: BoxDecoration(
           borderRadius: BorderRadius.circular(10),
        ),
        child: TextFormField(
          controller: widget.controller,
                  cursorColor: AppColors.primaryColor,
                  keyboardType: widget.textInputType,
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return  'please fill ${widget.text} ';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.greyColor,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.greyColor,
                      ),
                    ),
                    fillColor: AppColors.whiteColor,
                    filled: true,
                    hintText: widget.text,
                    hintStyle: TextStyle(
                      color: AppColors.greyColor,
                    ),
                    prefixIcon: Icon(widget.prefixIcon, color: AppColors.greyColor, ),
                    suffixIcon: IconButton(
                      onPressed: widget.onPressed,
                       icon: Icon(widget.suffixIcon, color: AppColors.greyColor, ),
                       ),
                  ),
                  obscureText: widget.obscureText,
                  textInputAction: widget.textInputAction,
                ),
      ),
    );
  }
}