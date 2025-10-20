import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/core/utils/extiontions.dart';
import 'package:todo/modules/home/controllers/home_controller.dart';

class DoingList extends StatelessWidget {
  final homeCtrl = Get.find<HomeController>();
  DoingList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => homeCtrl.doingTodos.isEmpty && homeCtrl.doneTodos.isEmpty
          ? Column(
              children: [
                Padding(
                  padding:  EdgeInsets.symmetric(vertical: 8.0.wp),
                  child: Image.asset(
                    'assets/images/task.png',
                    fit: BoxFit.cover,
                    width: 65.0.wp,
                  ),
                ),
                Text(
                  'add Task',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            )
          : ListView(
              shrinkWrap: true,
              physics: ClampingScrollPhysics(),
              children: [
                ...homeCtrl.doingTodos.map(
                  (element) => Padding(
                    padding:  EdgeInsets.symmetric(vertical: 3.0.wp,horizontal: 9.0.wp),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: Checkbox(
                            value: element['done'],
                            onChanged: (Value) {
                          //      homeCtrl.updateTodos();
                          // homeCtrl.changeTask(null);
                              homeCtrl.doneTodo(element['title']);
                            },
                            fillColor: WidgetStateProperty.resolveWith(
                              (states) => Colors.grey[100],
                            ),
                          ),
                        ),
                        Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 4.0.wp),
                          child: Text(element['title'],overflow: TextOverflow.ellipsis,),
                        ),
                        
                      ],
                    ),
                  ),
                ).toList(),
                if(homeCtrl.doingTodos.isNotEmpty) Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 5.0.wp),
                  child: const Divider(thickness: 2,),
                )
              ],
            ),
    );
  }
}
