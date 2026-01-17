import 'package:flutter/material.dart';
import '../models/message.dart';
import '../services/api_service.dart';
import '../data/answers.dart';
import '../utils/link_text.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
    State<ChatScreen> createState() => _ChatScreenState();
  }

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Message> _messages = [];
  final List<double> responseTimes = [];

  double getAverageResponseTime() {
    if (responseTimes.isEmpty) return 0.0;
    final total = responseTimes.reduce((a, b) => a + b);
    return total / responseTimes.length;
  }

  @override
  void initState() {
    super.initState();

    _messages.add(
      Message(
        text: "Halo! 👋\nSaya Chatbot Akademik Unpad.\nSilakan ajukan pertanyaan mengenai akademik, fakultas, fasilitas kampus, dan lainnya.",
        isUser: false,
      ),
    );
  }

  void sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(Message(text: text, isUser: true));
    });

    _controller.clear();

    // Waktu Timer Mulai
    final startTime = DateTime.now();
    
    try {
      final result = await ApiService.sendMessage(text);

      final tag = result["tag"];
      final conf = (result["confidence"] as num).toDouble();

      String reply;

      // 🔹 Confidence Threshold
      if (conf < 0.5) {
        reply = "Maaf, saya belum memahami pertanyaan Anda.";
      } else {
        reply = tagAnswers[tag] ??
            "Maaf, jawaban untuk pertanyaan tersebut belum tersedia.";
      }

      setState(() {
        _messages.add(Message(text: reply, isUser: false));
      });
      // Timer Selesai
      final endTime = DateTime.now();
      final responseTime =
          endTime.difference(startTime).inMilliseconds.toDouble();
      responseTimes.add(responseTime);
      // ke console
      debugPrint("Response Time: $responseTime ms");

    } catch (e) {
      setState(() {
        _messages.add(
          Message(
            text: "Terjadi kesalahan saat menghubungi sistem.",
            isUser: false,
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7C500), // warna kuning Unpad (opsional)
        elevation: 2,
        centerTitle: true,
        toolbarHeight: 85, // agar muat logo besar
        title: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/logo-unpad.webp",
              height: 55,      // ukuran logo (ubah sesuai keinginan)
              width: 55,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 10),  // jarak logo dan teks
            const Text(
              "Chatbot Akademik Unpad",
              style: TextStyle(
                fontSize: 22,            // buat teks sedikit lebih besar
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),




      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 10),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];

                return Align(
                  alignment: msg.isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: msg.isUser ? Colors.blue[300] : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: buildLinkText(
                      msg.text,
                    ),
                  ),
                );
              },
            ),
          ),

          // -------- Input Chat Area -------
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Ketik pertanyaan...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  radius: 23,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
