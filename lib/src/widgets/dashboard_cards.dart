import 'package:flutter/material.dart';
import '../utils/constants.dart';

// class DashboardLeadCard extends StatelessWidget {
//   final String status;
//   final String followupName;
//   final String companyName;
//   final String daysAgo;
//   final String followupStatus;
//   final String details;
//   const DashboardLeadCard({
//     super.key,
//     required this.status,
//     required this.followupName,
//     required this.companyName,
//     required this.daysAgo,
//     required this.followupStatus,
//     required this.details,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 5,),
//       decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(color: Colors.grey.shade300)
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(15),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Chip(
//               label: Text(status,style: TextStyle(color: Colors.orange),),
//               backgroundColor: Colors.amber[100],
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(21,),
//                 side: BorderSide(color: Colors.amber.shade100),
//               ),
//             ),
//             SizedBox(height: 12),
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CircleAvatar(
//                     radius: 25,
//                     backgroundColor: primaryColor,
//                     child: Text('SJ',style: TextStyle(color: Colors.white),)),
//                 SizedBox(width: 10),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(followupName, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                       Text(companyName),
//                       Text(daysAgo, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
//                     ],
//                   ),
//                 ),
//                 Icon(Icons.chevron_right),
//               ],
//             ),
//             SizedBox(height: 12),
//             Row(
//               children: [
//                 Icon(Icons.phone, size: 16),
//                 SizedBox(width: 6),
//                 Text('Call'),
//                 SizedBox(width: 10),
//                 Text(followupStatus, style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
//               ],
//             ),
//             SizedBox(height: 10),
//             Container(
//               padding: EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade100),
//                 color: Colors.grey.shade50,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Text(details),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class DashboardLeadCard extends StatefulWidget {
  final String status;
  final String followupName;
  final String companyName;
  final String daysAgo;
  final String followupStatus;
  final String details;
  final VoidCallback? onCallPressed;

  const DashboardLeadCard({
    super.key,
    required this.status,
    required this.followupName,
    required this.companyName,
    required this.daysAgo,
    required this.followupStatus,
    required this.details,
    required this.onCallPressed
  });

  @override
  State<DashboardLeadCard> createState() => _DashboardLeadCardState();
}

class _DashboardLeadCardState extends State<DashboardLeadCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Chip(
              label: Text(
                widget.status,
                style: const TextStyle(color: Colors.orange),
              ),
              backgroundColor: Colors.amber[100],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(21),
                side: BorderSide(color: Colors.amber.shade100),
              ),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              behavior: HitTestBehavior.opaque,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: primaryColor,
                    child: const Text('SJ', style: TextStyle(color: Colors.white)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.followupName,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Row(
                          children: [
                            Text(widget.companyName),
                            SizedBox(width: 5,),
                            Container(
                              height: 6,
                              width: 6,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey.shade400
                              ),
                            ),
                            SizedBox(width: 4,),
                            Text(widget.daysAgo,
                                style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                          ],
                        ),

                      ],
                    ),
                  ),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(Icons.expand_more),
                  ),
                ],
              ),
            ),
            if (_isExpanded) ...[
               SizedBox(height: 12),
              Row(
                children: [
                  IconButton(onPressed: widget.onCallPressed, icon: Icon(Icons.phone, size: 16)),
                  const SizedBox(width: 6),
                  const Text('Call'),
                  const SizedBox(width: 10),
                  Text(widget.followupStatus,
                      style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade100),
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(widget.details),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
