import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LeadManagerScreen(),
  ));
}

class LeadManagerScreen extends StatelessWidget {
  const LeadManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F4),
      appBar: AppBar(
        title: const Text("Lead Manager", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 1,
        itemBuilder: (context, index) {
          return const LeadCardDetail();
        },
      ),
    );
  }
}

class LeadCardDetail extends StatelessWidget {
  const LeadCardDetail({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
  margin: const EdgeInsets.only(bottom: 12),

  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(10),
    border: Border(left: BorderSide(color: Colors.red,width: 2)),
    /// 🔥 Card elevation replacement
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.08),
        blurRadius: 6,
        offset: const Offset(0, 3),
      ),
    ],
  ),

  child: ClipRRect(
    borderRadius: BorderRadius.circular(10), // 👈 clipBehavior replace
    child: IntrinsicHeight(
      child: Row(
        children: [
         
          /// 📄 Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Dr Dr Vijaya Kumar R",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),

                  _buildInfo(Icons.person, "Dr Dr Vijaya Kumar R", Colors.blue),
                  _buildInfo(Icons.school, "Partner", Colors.brown),
                  _buildInfo(Icons.email, "vaidya.vijayakumar@gmail.com", Colors.blueAccent),
                  _buildInfo(Icons.phone_android, "9535153324", Colors.black),
                  _buildInfo(Icons.business, "SRI VINAYAKA ENTERPRISES", Colors.grey),
                ],
              ),
            ),
          ),

          /// 🔥 Styled Action Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _actionButton(Icons.share, () {}),

                _actionButton(Icons.copy, () {
                  Clipboard.setData(
                      const ClipboardData(text: "9535153324"));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Copied to clipboard!")),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    ),
  ),
);
  }

  /// 🔴 Info Row (icon + text)
  Widget _buildInfo(IconData icon, String label, Color iconColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 16,
              color: iconColor, // ✅ same color
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  /// 🔥 Stylish Buttons
  Widget _actionButton(IconData icon, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.red.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(
            icon,
            size: 20,
            color: Colors.red,
          ),
        ),
      ),
    );
  }
}