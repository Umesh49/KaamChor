import 'package:flutter/material.dart';

import 'checkbox_list_widget.dart';

class LanguagesList {
  static List<String> languagesList = [
    "English",
    "Spanish",
    "French",
    "German",
    "Chinese (Mandarin)",
    "Japanese",
    "Italian",
    "Portuguese",
    "Russian",
    "Arabic",
    "Hindi",
    "Korean",
    "Dutch",
    "Swedish",
    "Greek",
    "Turkish",
    "Hebrew",
    "Polish",
    "Thai",
    "Vietnamese",
    "Romanian",
    "Ukrainian",
    "Bengali",
    "Filipino (Tagalog)",
    "Swahili",
    "Danish",
    "Norwegian",
  ];
}

class Language extends StatefulWidget {
  final List<String> selectedLanguages;
  final Function(List<String>) onSave;

  const Language({
    Key? key,
    required this.selectedLanguages,
    required this.onSave,
  }) : super(key: key);

  @override
  State<Language> createState() => _LanguageState();
}

class _LanguageState extends State<Language> {
  List<String> languages = [];

  void _showCheckboxList(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return CheckboxList(
          title: 'Add Known Languages',
          options: LanguagesList.languagesList,
          selectedItems: widget.selectedLanguages,
          onSave: (selectedItems) {
            widget.onSave(selectedItems);
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  void _deleteLanguage(int index) {
    setState(() {
      widget.selectedLanguages.removeAt(index);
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
              'Known Languages',
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                fontFamily: 'Serif',
              ),
            ),
            ItemList(
              items: widget.selectedLanguages,
              onDelete: _deleteLanguage,
            ),
            InkWell(
              onTap: () => _showCheckboxList(context),
              child: const Text(
                'Add Known Language',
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
