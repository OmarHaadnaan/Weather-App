import 'package:flutter/material.dart';

class AdditionalInfoWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subLabel;
  const AdditionalInfoWidget(
      {super.key,
      required this.icon,
      required this.label,
      required this.subLabel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          icon,
          size: 32,
        ),
        const SizedBox(
          height: 10,
        ),
        Text(label),
        const SizedBox(
          height: 10,
        ),
        Text(
          subLabel,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
