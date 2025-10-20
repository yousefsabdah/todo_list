import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/core/constants/app_colors.dart';
import 'package:todo/core/utils/extiontions.dart';
import 'package:todo/modules/home/controllers/home_controller.dart';

class DoneList extends StatelessWidget {
  final homeCtrl = Get.find<HomeController>();
  DoneList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => homeCtrl.doneTodos.isNotEmpty
          ? ListView(
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 2.0.wp,
                    horizontal: 5.0.wp,
                  ),
                  child: Text(
                    'Completed(${homeCtrl.doneTodos.length})',
                    style: TextStyle(fontSize: 14.0.sp, color: Colors.grey),
                  ),
                ),
                ...homeCtrl.doneTodos
                    .map(
                      (element) => Dismissible(
                        key: ObjectKey(element),
                        direction: DismissDirection.horizontal,
                  

                        onDismissed: (direction) =>  direction==DismissDirection.startToEnd ? homeCtrl.unDo(element): homeCtrl.deleteDoneTodo(element),
                        secondaryBackground: Container(
                          color: Colors.red[700]!,
                          alignment: Alignment.centerRight,
                          child: Padding(
                            padding: EdgeInsets.only(right: 5.0.wp),
                            child: Icon(Icons.delete, color: Colors.white),
                          ),
                        ),
                          background: Container(
                          color: Colors.blue[700]!,
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.only(left: 5.0.wp),
                            child: Icon(Icons.undo, color: Colors.white),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 3.0.wp,
                            horizontal: 9.0.wp,
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 20,
                                height: 20,
                                child: Icon(Icons.done, color: AppColors.blue),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 4.0.wp,
                                ),
                                child: Text(
                                  element['title'],
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ],
            )
          : Container(),
    );
  }
}
