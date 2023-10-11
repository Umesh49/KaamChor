import 'package:flutter/material.dart';

import 'checkbox_list_widget.dart';

class SkillsList {
  static List<String> skillsList = [
    "Communication",
    "Problem Solving",
    "Teamwork",
    "Leadership",
    "Time Management",
    "Creativity",
    "Adaptability",
    "Critical Thinking",
    "Decision Making",
    "Customer Service",
    "Research",
    "Attention to Detail",
    "Organization",
    "Multitasking",
    "Technical Skills",
    "Sales",
    "Negotiation",
    "Project Management",
    "Presentation",
    "Data Analysis",
    "Marketing",
    "Coding",
    "Writing",
    "Public Speaking",
    "Financial Management",
    "Problem-Solving",
    "Networking",
  ];
}

class Skills extends StatefulWidget {
  final List<String> selectedSkills;
  final Function(List<String>) onSave;

  const Skills({
    Key? key,
    required this.selectedSkills,
    required this.onSave,
  }) : super(key: key);

  @override
  State<Skills> createState() => _SkillsState();
}

class _SkillsState extends State<Skills> {
  List<String> skills = [];

  void _showCheckboxList(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return CheckboxList(
          title: 'Add Known Skills',
          options: SkillsList.skillsList,
          selectedItems: widget.selectedSkills,
          onSave: (selectedItems) {
            widget.onSave(selectedItems);
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  void _deleteSkill(int index) {
    setState(() {
      widget.selectedSkills.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Known Skills',
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                fontFamily: 'Serif',
              ),
            ),
            ItemList(
              items: widget.selectedSkills,
              onDelete: _deleteSkill,
            ),
            InkWell(
              onTap: () => _showCheckboxList(context),
              child: const Text(
                'Add Known Skills',
                style: TextStyle(
                  color: Colors.teal,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  fontFamily: 'Serif',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
