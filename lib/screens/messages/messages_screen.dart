import 'package:flutter/material.dart';
import 'package:medvise/common/widgets/m_appbar.dart';
import 'package:medvise/screens/messages/chat_screen/chat_screen.dart';
import 'package:medvise/utils/color.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  final List<String> _doctorImageUrls = const [
    "assets/doctor1.png",
    "assets/doctor2.png",
    "assets/doctor3.png",
    "assets/doctor1.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MColors.primaryBgColor,
      appBar: MAppbar(title: "Messages"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              _buildSearchBar(),
              const SizedBox(height: 20),
              _buildTopAvatars(),
              const SizedBox(height: 20),
              const Text(
                'Last Chats',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => ChatScreen()),
                  );
                },
                child: _buildMessageList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Search',
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  Widget _buildTopAvatars() {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _doctorImageUrls.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: AddButtonAvatar(),
            );
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(_doctorImageUrls[index - 1]),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMessageList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _doctorImageUrls.length,
      itemBuilder: (context, index) {
        return MessageTile(imageUrl: _doctorImageUrls[index]);
      },
    );
  }
}

class AddButtonAvatar extends StatelessWidget {
  const AddButtonAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        CustomPaint(size: const Size(53, 53), painter: DashedCirclePainter()),
        Container(
          width: 53,
          height: 53,
          padding: const EdgeInsets.all(14.0),
          child: const Icon(Icons.add, color: Colors.grey),
        ),
      ],
    );
  }
}

class DashedCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final double radius = size.width / 2;

    const int dashCount = 20;

    const double dashAngle = (2 * 3.14159) / dashCount;

    const double dashLength = 0.6 * dashAngle;

    for (int i = 0; i < dashCount; i++) {
      final startAngle = i * dashAngle;

      canvas.drawArc(
        Rect.fromCircle(
          center: Offset(size.width / 2, size.height / 2),
          radius: radius,
        ),
        startAngle,
        dashLength,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

class MessageTile extends StatelessWidget {
  final String imageUrl;

  const MessageTile({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          CircleAvatar(radius: 30, backgroundImage: AssetImage(imageUrl)),
          const SizedBox(width: 15),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dr. Leslie Flores',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 5),
                Text(
                  'Ok, doctor. Thanks a lot. I\'ll get the tests...',
                  style: TextStyle(color: Colors.grey),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('20:51', style: TextStyle(color: Colors.grey)),
              SizedBox(height: 5),
            ],
          ),
        ],
      ),
    );
  }
}
