import 'package:flutter/material.dart';

class ExpandableInteractionCard extends StatefulWidget {
  final String dateTime;
  final String topic;
  final String previewText;
  final String fullText;

  const ExpandableInteractionCard({
    super.key,
    required this.dateTime,
    required this.topic,
    required this.previewText,
    required this.fullText,
  });

  @override
  State<ExpandableInteractionCard> createState() => _ExpandableInteractionCardState();
}

class _ExpandableInteractionCardState extends State<ExpandableInteractionCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => isExpanded = !isExpanded),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade300)
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.dateTime, style: const TextStyle(color: Colors.grey, fontSize: 14)),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(widget.topic, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 18)),
                  Icon(
                    isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_right,
                    color: Colors.grey.shade700,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                isExpanded ? widget.fullText : widget.previewText,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
