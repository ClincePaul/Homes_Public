import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/Big_Dialoguebox.dart';
import 'package:homes/Global_Widgets/Selection_Containers_insidelist.dart';

class SearchOperator {
  final String name;
  final String code;
  final IconData icon;

  SearchOperator({
    required this.name,
    required this.code,
    required this.icon,
  });
}

Future<void> showSearchOperatorDialog({
  required BuildContext context,
  required Function(SearchOperator operator) onSelected,
}) {
  final List<SearchOperator> operators = [
    SearchOperator(name: 'Like', code: 'L', icon: Icons.search),
    SearchOperator(name: 'Exact', code: 'E', icon: Icons.drag_handle),
    SearchOperator(name: 'Middle', code: 'M', icon: Icons.all_inclusive),
    SearchOperator(name: 'Starts With', code: 'ES', icon: Icons.first_page),
    SearchOperator(name: 'Ends With', code: 'EM', icon: Icons.last_page),
  ];

  List<SearchOperator> filteredList = List.from(operators);

  return showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          

          return SlideUpDialog(
            width: 350,
            height: 300,
            children: [
              // 🔹 Header
              Container(
                padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 5),
                child: const Row(
                  children: [
                    Icon(Icons.tune, size:20, color: Colors.blueGrey),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "Select Search Operator",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

             

              // 🔹 List
              Expanded(
                child: filteredList.isEmpty
                    ? const Center(
                        child: Text("No Matching Results"),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        itemCount: filteredList.length,
                        itemBuilder: (context, index) {
                          final op = filteredList[index];

                          return InkWell(
                            onTap: () {
                              onSelected(op);
                              Navigator.pop(context);
                            },
                            child: selectioncontainer(
                              context,
                              op.name,
                              op.icon,
                              Icons.arrow_forward_ios,
                              null,
                              Colors.blueGrey.shade800,
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      );
    },
  );
}