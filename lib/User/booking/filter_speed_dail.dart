import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';

class SpeedDialFilter extends StatefulWidget {
  final Function(String) onChanged;

  const SpeedDialFilter({Key? key, required this.onChanged}) : super(key: key);

  @override
  State<SpeedDialFilter> createState() => _SpeedDialFilterState();
}

class _SpeedDialFilterState extends State<SpeedDialFilter> {
  String dropdownValue = 'All';

  @override
  Widget build(BuildContext context) {
    return SpeedDial(
      icon: Icons.filter_list,
      activeIcon: Icons.arrow_drop_up,
      overlayColor: Colors.black,
      overlayOpacity: 0.5,
      backgroundColor: Colors.teal,
      children: [
        SpeedDialChild(
          child: const Icon(Icons.all_inbox, color: Colors.purple),
          backgroundColor:
              dropdownValue == 'All' ? Colors.tealAccent : Colors.white,
          label: 'All',
          onTap: () {
            setState(() {
              dropdownValue = 'All';
              widget.onChanged(dropdownValue);
            });
          },
        ),
        SpeedDialChild(
          child: const Icon(Icons.schedule, color: Colors.orange),
          backgroundColor:
              dropdownValue == 'pending' ? Colors.tealAccent : Colors.white,
          label: 'Pending',
          onTap: () {
            setState(() {
              dropdownValue = 'pending';
              widget.onChanged(dropdownValue);
            });
          },
        ),
        SpeedDialChild(
          child: const Icon(Icons.check, color: Colors.green),
          backgroundColor:
              dropdownValue == 'completed' ? Colors.tealAccent : Colors.white,
          label: 'Completed',
          onTap: () {
            setState(() {
              dropdownValue = 'completed';
              widget.onChanged(dropdownValue);
            });
          },
        ),
        SpeedDialChild(
          child: const Icon(Icons.cancel, color: Colors.red),
          backgroundColor:
              dropdownValue == 'cancelled' ? Colors.tealAccent : Colors.white,
          label: 'Cancelled',
          onTap: () {
            setState(() {
              dropdownValue = 'cancelled';
              widget.onChanged(dropdownValue);
            });
          },
        ),
      ],
    );
  }
}
