import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/components/custom_text_field/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class CustomTextfieldWithPopup extends StatefulWidget {
  const CustomTextfieldWithPopup({
    super.key,
    required this.items,
    this.onChanged,
    this.icons,
    this.fillColor,
    this.popupColor,
    this.hintText,
    this.controller, this.validator,
  });

  final List<String> items;
  final ValueChanged<String>? onChanged;
  final IconData? icons;
  final Color? fillColor;
  final Color? popupColor;
  final String? hintText;
  final TextEditingController? controller;  
  final String? Function(String?)? validator;


  @override
  CustomTextfieldWithPopupState createState() =>
      CustomTextfieldWithPopupState();
}

class CustomTextfieldWithPopupState extends State<CustomTextfieldWithPopup> {
  final GlobalKey<PopupMenuButtonState<String>> _popupMenuKey = GlobalKey();

  void _showPopupMenu() {
    final dynamic state = _popupMenuKey.currentState;
    state?.showButtonMenu(); // Open the popup menu
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showPopupMenu,
      child: AbsorbPointer(
        child: CustomTextField( 
          validator: widget.validator,
          fillColor: widget.fillColor ?? AppColors.white,
          hintText: widget.hintText ?? AppStrings.tabHere,
          textEditingController: widget.controller,
          readOnly: true,
          suffixIcon: PopupMenuButton<String>(
            key: _popupMenuKey,
            color: widget.popupColor ?? AppColors.white,
            icon: Icon(
              widget.icons ?? Icons.arrow_drop_down,
              color: AppColors.primary,
            ),
            onSelected: (String value) {
              setState(() {
                widget.controller?.text = value;
              });
            },
            itemBuilder: (context) => widget.items.map((String item) {
              return PopupMenuItem<String>(
                value: item,
                child: CustomText(
                  textAlign: TextAlign.center,
                  text: item,
                  color: AppColors.black,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w300,
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
