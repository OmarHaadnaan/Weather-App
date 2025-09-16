import 'package:flutter/material.dart';

class SmallCardWidget extends StatelessWidget {
  final String time;
  final IconData icons;
  final String tempreature;
  const SmallCardWidget(
      {super.key,
      required this.time,
      required this.icons,
      required this.tempreature});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        width: 100,
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              time,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(
              height: 8,
            ),
            Icon(
              icons,
              size: 32,
            ),
            const SizedBox(
              height: 8,
            ),
            Text(
              tempreature,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
