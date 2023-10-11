import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class CheckboxList extends StatefulWidget {
  final String title;
  final List<String> options;
  final List<String> selectedItems;
  final Function(List<String>) onSave;

  const CheckboxList({
    Key? key,
    required this.title,
    required this.options,
    required this.selectedItems,
    required this.onSave,
  }) : super(key: key);

  @override
  State<CheckboxList> createState() => _CheckboxListState();
}

class _CheckboxListState extends State<CheckboxList> {
  List<String> selectedItems = [];

  @override
  void initState() {
    selectedItems = widget.selectedItems.toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Container(
            color: appBarColor,
            padding: const EdgeInsets.only(top: 30, left: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                buildBackButton(context),
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: appBarText,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 4.0),
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onSave(selectedItems);
                    },
                    child: const Text(
                      'Save',
                      style: TextStyle(
                        fontFamily: 'Serif',
                        fontSize: 14,
                        color: Colors.teal,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.options.length,
              itemBuilder: (context, index) {
                final option = widget.options[index];
                final isSelected = selectedItems.contains(option);
                return CheckboxListTile(
                  title: Text(
                    option,
                    style: const TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 16,
                    ),
                  ),
                  value: isSelected,
                  onChanged: (value) {
                    setState(() {
                      if (value != null) {
                        if (value) {
                          selectedItems.add(option);
                        } else {
                          selectedItems.remove(option);
                        }
                      }
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ItemList extends StatelessWidget {
  final List<String> items;
  final Function(int) onDelete;

  const ItemList({Key? key, required this.items, required this.onDelete})
      : super(key: key);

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
                    color: Colors.teal,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    items[index],
                    style: const TextStyle(
                      color: Colors.white,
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
