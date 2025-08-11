import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FollowUpCardExpandable extends StatefulWidget {
  final String name;
  final String avatarUrl;
  final String title;
  final String description;
  final DateTime date;

  const FollowUpCardExpandable({
    super.key,
    required this.name,
    required this.avatarUrl,
    required this.title,
    required this.description,
    required this.date,
  });

  @override
  State<FollowUpCardExpandable> createState() => _FollowUpCardExpandableState();
}

class _FollowUpCardExpandableState extends State<FollowUpCardExpandable> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final onlyDate = DateTime(now.year, now.month, now.day);
    final cardDate = DateTime(widget.date.year, widget.date.month, widget.date.day);
    final isOverdue = cardDate.isBefore(onlyDate);
    final bgColor = isOverdue ? Colors.red[50] : Colors.yellow[50];


    return Container(
      margin: const EdgeInsets.symmetric(horizontal:0, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar and Name
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                child: Image.asset(widget.avatarUrl),
              ),
              const SizedBox(width: 8),
              Text(
                widget.name,
                style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 16),
              )
            ],
          ),
          const SizedBox(height: 12),

          // Expandable Box
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.title,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 6),
                  Text(
                    widget.description,
                    maxLines: _isExpanded ? null : 2,
                    overflow:
                    _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        DateFormat('dd/MM/yyyy').format(widget.date),
                        style: const TextStyle(fontSize: 13),
                      ),
                      const Spacer(),
                      Icon(
                        _isExpanded
                            ? Icons.expand_less
                            : Icons.chevron_right,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
