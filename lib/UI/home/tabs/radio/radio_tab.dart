import 'package:flutter/material.dart';
import 'package:islamy_app/UI/home/tabs/radio/radio_page.dart';
import 'package:islamy_app/Utils/app_color.dart';
import 'package:islamy_app/Utils/app_style.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  bool radioClick = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  radioClick = true;
                  setState(() {});
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    radioClick ? AppColor.primaryColor : AppColor.blackbgColor,
                  ),
                ),
                child: radioClick
                    ? Text('Radio', style: AppStyle.bold16black)
                    : Text('Radio', style: AppStyle.bold16white),
              ),
            ),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  radioClick = false;
                  setState(() {});
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    radioClick ? AppColor.blackbgColor : AppColor.primaryColor,
                  ),
                ),
                child: radioClick
                    ? Text('Reciters', style: AppStyle.bold16white)
                    : Text('Reciters', style: AppStyle.bold16black),
              ),
            ),
          ],
        ),
        RadioPage(isRadio: radioClick),
      ],
    );
  }
}
