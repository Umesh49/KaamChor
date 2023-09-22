import 'package:flutter/material.dart';
import 'package:kaamchor/constant/color.dart';

class Language extends StatefulWidget {
  const Language({Key? key}) : super(key: key);

  @override
  State<Language> createState() => _LanguageState();
}

class _LanguageState extends State<Language> {
  List<String> languages = [];

  void _showInputDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return InputDialog(
          title: 'Add Known Language',
          onSave: (language) {
            setState(() {
              if (language.isNotEmpty) {
                languages.add(language);
              }
            });
          },
        );
      },
    );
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
              items: languages,
              onDelete: (index) {
                setState(() {
                  languages.removeAt(index);
                });
              },
            ),
            InkWell(
              onTap: () => _showInputDialog(context),
              child: const Text(
                'Add Known Language',
                style: TextStyle(
                  color: langAddText,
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

class Skill extends StatefulWidget {
  const Skill({Key? key}) : super(key: key);

  @override
  State<Skill> createState() => _SkillState();
}

class _SkillState extends State<Skill> {
  List<String> essentialSkills = [];

  void _showInputDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return InputDialog(
          title: 'Add Essential Skill',
          onSave: (skill) {
            setState(() {
              if (skill.isNotEmpty) {
                essentialSkills.add(skill);
              }
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Essential Skills',
            style: TextStyle(
              fontSize: 17.0,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
          ItemList(
            items: essentialSkills,
            onDelete: (index) {
              setState(() {
                essentialSkills.removeAt(index);
              });
            },
          ),
          InkWell(
            onTap: () => _showInputDialog(context),
            child: const Text(
              'Add Essential Skill',
              style: TextStyle(
                fontFamily: 'Serif',
                color: langAddText,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class InputDialog extends StatefulWidget {
  final String title;
  final Function(String) onSave;

  const InputDialog({
    Key? key,
    required this.title,
    required this.onSave,
  }) : super(key: key);

  @override
  State<InputDialog> createState() => _InputDialogState();
}

class _InputDialogState extends State<InputDialog> {
  final TextEditingController _textFieldController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.title,
        style: const TextStyle(
          fontFamily: 'Serif',
          color: alertBoxTitleColor,
        ),
      ),
      content: Container(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          controller: _textFieldController,
          decoration: InputDecoration(
            hintText: widget.title.toLowerCase(),
            fillColor: alertBoxInsideFillColor,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: alertTextBoxFillColor,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: alertBoxFocusColor,
                width: 2.0,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12.0,
              horizontal: 16.0,
            ),
          ),
        ),
      ),
      actions: <Widget>[
        InkWell(
          onTap: () {
            final input = _textFieldController.text.trim();
            if (input.isNotEmpty) {
              widget.onSave(input);
            }
            _textFieldController.clear();
            Navigator.of(context).pop();
          },
          child: Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: langAlertForeColor,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: const Text(
              'Save',
              style: TextStyle(
                fontFamily: 'Serif',
                color: langAlertBackColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ItemList extends StatelessWidget {
  final List<String> items;
  final Function(int) onDelete;

  const ItemList({super.key, required this.items, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: langskillsBox,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    items[index],
                    style: const TextStyle(
                      color: langskillsBoxText,
                      fontFamily: 'Serif',
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () {
                    onDelete(index);
                  },
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(4.0),
                    child: const Icon(
                      Icons.clear,
                      color: Colors.white,
                      size: 16.0,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
