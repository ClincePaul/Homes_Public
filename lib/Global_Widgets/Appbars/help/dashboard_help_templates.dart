import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Appbars/help/template_design_details_one.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/help/help_contents_model.dart';

class TemplateDesign extends StatefulWidget {
  final LoginModel user;
  final List<HelpTemplate> templates;

  const TemplateDesign({
    super.key,
    required this.user,
    required this.templates,
  });

  @override
  State<TemplateDesign> createState() => _TemplateDesignState();
}

class _TemplateDesignState extends State<TemplateDesign> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: widget.templates.length,
        physics: const AlwaysScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final template = widget.templates[index];

          return Container(
            margin:
                const EdgeInsets.only(bottom: 12, left: 8, right: 8, top: 10),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 254, 235, 255),
              border: Border.all(
                width: 1,
                color: Colors.purple,
              ),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                   // color: const Color.fromARGB(255, 248, 178, 250),
                   color: const Color.fromARGB(255, 248, 219, 238),
                    borderRadius: BorderRadius.circular(0),
                  ),
                  child: Row(
                    children: [
                      const FaIcon(
                        FontAwesomeIcons.database,
                        size: 14,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        template.templatename,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 231, 190, 236),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Text(
                          "${template.policies.length} Policies",
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                LayoutBuilder(builder: (context, constraints) {
                  final isSmallScreen = constraints.maxWidth < 600;

                  return MasonryGridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: template.policies.length == 1
                        ? 1
                        : isSmallScreen
                            ? 1
                            : 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 0,
                    itemCount: template.policies.length,
                    itemBuilder: (context, policyIndex) {
                      final policy = template.policies[policyIndex];

                      return Padding(
                        padding: const EdgeInsets.only(left: 4,right: 4),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              width: 1,
                              color: Colors.black38,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  border: Border.all(
                                    width: 1,
                                    color: Colors.black12,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    const FaIcon(
                                      FontAwesomeIcons.fileLines,
                                      size: 13,
                                      color: Colors.deepPurple,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        policy.helpname,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Text(
                                      "Policy ${policyIndex + 1}",
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blueGrey.shade800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              TemplateDesignDetailsOne(
                                details: policy.details,
                                user: widget.user,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                })
              ],
            ),
          );
        },
      ),
    );
  }
}
