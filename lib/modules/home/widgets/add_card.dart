import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:todo/core/constants/app_colors.dart';
import 'package:todo/core/utils/extiontions.dart';
import 'package:todo/models/task.dart';
import 'package:todo/modules/home/controllers/home_controller.dart';
import 'package:todo/modules/widgets/icons.dart';

class addCard extends StatelessWidget {
  final homeCtrl = Get.find<HomeController>();
  addCard({super.key});

  @override
  Widget build(BuildContext context) {
    final icons = getIcons();
    var squareWidth = Get.width - 12.0.wp;
    return Container(
      width: squareWidth / 2,
      height: squareWidth / 2,
      margin: EdgeInsets.all(3.0.sp),
      child: InkWell(
        onTap: () async {
          await Get.defaultDialog(
            
            titlePadding: EdgeInsets.symmetric(vertical:5.0.wp),
            radius: 5,
            title: "task type",
            content: Form(
              key: homeCtrl.formKey,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 3.0.wp),
                    child: TextFormField(
                      controller: homeCtrl.editCtrl,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text("title"),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please enter your task title";
                        }
                        return null;
                      },
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 5.0.wp),
                    child: Wrap(
                      spacing: 2.0.wp,
                      children: icons
                          .map(
                            (e) => Obx(() {
                              final index = icons.indexOf(e);
                              return ChoiceChip.elevated(
                                showCheckmark: false,
                                selectedColor: Colors.grey[200],
                                pressElevation: 0,
                                backgroundColor: Colors.white,
                                label: e,
                                selected: homeCtrl.chipIndex.value == index,
                                onSelected: (bool selected) {
                                  homeCtrl.chipIndex.value = selected
                                      ? index
                                      : 0;
                                },
                              );
                            }),
                          )
                          .toList(),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (homeCtrl.formKey.currentState!.validate()) {
                        int icon =
                            icons[homeCtrl.chipIndex.value].icon!.codePoint;
                        String color = icons[homeCtrl.chipIndex.value].color!
                            .toHex();
                        var task = Task(
                          title: homeCtrl.editCtrl.text,
                          color: color,
                          icon: icon,
                        );
                        Get.back();
                        homeCtrl.addTask(task)
                            ? EasyLoading.showSuccess('Create sucess')
                            : EasyLoading.showError("Duplicate Task");
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      minimumSize: const Size(150, 40),
                    ),
                    child: Text(
                      "Confirm",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

          );
          homeCtrl.editCtrl.clear();
          homeCtrl.changeShapIndex(0);
        },
        child: DottedBorder(
          options: RectDottedBorderOptions(
            dashPattern: [8, 4],
            color: Colors.grey[400]!,
          ),
          child: Center(
            child: Icon(Icons.add, size: 12.0.wp, color: Colors.grey),
          ),
        ),
      ),
    );
  }
}
