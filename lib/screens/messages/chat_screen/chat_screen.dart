import 'package:flutter/material.dart';
import 'package:medvise/screens/messages/chat_screen/widgets/message_bubble.dart';
import 'package:medvise/screens/messages/messages_screen.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => MessagesScreen()),
            );
          },
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dr. Leslie Flores', style: TextStyle(fontSize: 18)),
            Row(
              children: [
                Icon(Icons.circle, color: Colors.green, size: 12),
                SizedBox(width: 4),
                Text(
                  'Online',
                  style: TextStyle(fontSize: 12, color: Colors.green),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.phone), onPressed: () {}),
          IconButton(icon: const Icon(Icons.videocam), onPressed: () {}),
        ],
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: const [
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      '20:00',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ),
                ),
                MessageBubble(
                  text:
                      "Hi doctor, I've been feeling really tired lately, even after a full night's sleep.",
                  isMe: true,
                ),
                SizedBox(height: 10),
                Center(
                  child: Text(
                    '20:46',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
                MessageBubble(
                  text:
                      "Have you been experiencing any other symptoms, like headaches or dizziness?",
                  isMe: false,
                ),
                MessageBubble(
                  text: "A little dizziness sometimes. but nothing too severe.",
                  isMe: true,
                ),
                SizedBox(height: 10),
                Center(
                  child: Text(
                    '20:47',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
                MessageBubble(
                  text:
                      "It could be due to stress, dehydration, or even a vitamin deficiency. I recommend a blood test to check your levels and make sure everything is fine.",
                  isMe: false,
                ),
                MessageBubble(
                  text:
                      "In the meantime, try to stay hydrated, eat a balanced diet, and get some light exercise.",
                  isMe: false,
                ),
                SizedBox(height: 10),
                Center(
                  child: Text(
                    '20:51',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
                MessageBubble(
                  text: "Ok, doctor. Thanks a lot! I'll get the test done.",
                  isMe: true,
                ),
              ],
            ),
          ),
          _buildMessageInput(context),
        ],
      ),
    );
  }

  Widget _buildMessageInput(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10.0),
      color: Colors.white,
      child: Row(
        children: [
          const Icon(Icons.attach_file, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Type your message',
                hintStyle: const TextStyle(color: Colors.grey),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.mic, color: Colors.grey),
          const SizedBox(width: 8),
          Icon(Icons.send, color: Theme.of(context).primaryColor),
        ],
      ),
    );
  }
}
