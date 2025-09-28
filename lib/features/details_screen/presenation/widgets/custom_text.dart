import 'package:flutter/material.dart';

class ExpandableTextCustom extends StatefulWidget {
  const ExpandableTextCustom({super.key});

  @override
  State<ExpandableTextCustom> createState() => _ExpandableTextCustomState();
}

class _ExpandableTextCustomState extends State<ExpandableTextCustom> {
  bool isExpanded = false; // بيتحكم إذا كان النص مفتوح أو مختصر

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff2C1E51),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.description,
                color: Color.fromARGB(255, 208, 46, 28)),
            const SizedBox(width: 8),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Text(
                  'Demon Slayer: Kimetsu no Yaiba follows Tanjiro, a kind-hearted boy who becomes a demon slayer after his family is slaughtered by demons.',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                  overflow: TextOverflow.fade,
                  maxLines: isExpanded ? null : 2, // لو false يظهر سطرين بس
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
