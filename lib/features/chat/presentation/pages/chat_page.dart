import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';

import '../../../invoice/presentation/pages/create_invoice.dart';

void main() => runApp(MaterialApp(
  home: FinalChatApp(),
  debugShowCheckedModeBanner: false,
));

class FinalChatApp extends StatefulWidget {
  @override
  _FinalChatAppState createState() => _FinalChatAppState();
}

class _FinalChatAppState extends State<FinalChatApp> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final AudioRecorder _audioRecorder = AudioRecorder();
  final ImagePicker _picker = ImagePicker();

  bool _isWriting = false;
  bool _isRecording = false;

  List<Map<String, dynamic>> _messages = [
    {"content": "Hello! Jhon abraham", "isMe": true, "time": "08:20 AM", "sender": "You", "type": "text"},
    {"content": "Hello ! Maria How are you?", "isMe": false, "time": "08:25 AM", "sender": "Benjamin", "type": "text"},
    {"content": "Doing Well! What you think about work?", "isMe": true, "time": "08:30 AM", "sender": "You", "type": "text"},
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    _audioRecorder.dispose();
    super.dispose();
  }

  // --- تفعيل الصور ---
  Future<void> _pickImage(ImageSource source) async {
    final XFile? image = await _picker.pickImage(source: source);
    if (image != null) {
      setState(() {
        _messages.add({
          "content": image.path,
          "isMe": true,
          "time": TimeOfDay.now().format(context),
          "sender": "You",
          "type": "image"
        });
      });
      _scrollToBottom();
    }
  }

  // --- تفعيل الصوت ---
  Future<void> _toggleRecording() async {
    if (await _audioRecorder.hasPermission()) {
      if (_isRecording) {
        final path = await _audioRecorder.stop();
        setState(() {
          _isRecording = false;
          _messages.add({
            "content": "Audio Message",
            "isMe": true,
            "time": TimeOfDay.now().format(context),
            "sender": "You",
            "type": "audio",
            "path": path
          });
        });
      } else {
        final directory = await getApplicationDocumentsDirectory();
        final path = '${directory.path}/rec_${DateTime.now().millisecondsSinceEpoch}.m4a';
        await _audioRecorder.start(const RecordConfig(), path: path);
        setState(() => _isRecording = true);
      }
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSubmitted(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add({
        "content": text,
        "isMe": true,
        "time": TimeOfDay.now().format(context),
        "sender": "You",
        "type": "text"
      });
      _isWriting = false;
    });
    _controller.clear();
    _scrollToBottom();
  }

   Widget _buildOrderTimer() {
    return Container(
      height: 105,
      width: double.infinity,
      margin: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 100,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Order Remaining Time",
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: Color(0xFF333333))),
      SizedBox(height: 15,),

          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _timerGroup("2", "4", "Minutes"),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Center(child: Text(":", style: TextStyle(fontWeight: FontWeight.bold))),
              ),
              _timerGroup("1", "1", "Seconds"),
            ],
          ),

        ],
      ),
    );
  }

  Widget _timerGroup(String d1, String d2, String label) {
    return Column(
      children: [
        Row(
          children: [
            _timerBox(d1),
            const SizedBox(width:5),
            _timerBox(d2),
          ],
        ),
        const SizedBox(height: 2),
        Text(label, style:   TextStyle(fontSize: 10,fontWeight: FontWeight.w500, color: Colors.grey)),
      ],
    );
  }

  Widget _timerBox(String val) => Container(
    width: 32, height: 35,
    decoration: BoxDecoration(color: Color(0xffECECFF), borderRadius: BorderRadius.circular(4)),
    child: Center(child: Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
  );

  Widget _buildDateDivider(String text) => Center(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: const Color(0xFF0D0D1B), borderRadius: BorderRadius.circular(6)),
      child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
    ),
  );

  Widget _buildChatBubble(Map<String, dynamic> msg) {
    bool isMe = msg['isMe'];
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (!isMe) Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: Text(msg['sender'], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
            decoration: BoxDecoration(
              color: isMe ? const Color(0xFF0D0D1B) : const Color(0xFFE8E8FF),
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(12),
                topRight: const Radius.circular(12),
                bottomLeft: isMe ? const Radius.circular(12) : Radius.circular(0),
                bottomRight: isMe ? Radius.circular(0) : const Radius.circular(12),
              ),
            ),
            child: _buildMessageContent(msg),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageContent(Map<String, dynamic> msg) {
    bool isMe = msg['isMe'];
    if (msg['type'] == 'image') {
      return Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.file(File(msg['content']), fit: BoxFit.cover),
          ),
          const SizedBox(height: 4),
          Text(msg['time'], style: TextStyle(color: isMe ? Colors.white70 : Colors.grey, fontSize: 10)),
        ],
      );
    }
    if (msg['type'] == 'audio') {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.play_arrow, color: isMe ? Colors.white : Colors.black),
          const Text(" Voice Message ", style: TextStyle(fontSize: 12)),
          Text(msg['time'], style: const TextStyle(fontSize: 9)),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(msg['content'], style: TextStyle(color: isMe ? Colors.white : const Color(0xFF1A1A40), fontSize: 13)),
        const SizedBox(height: 4),
        Text(msg['time'], style: TextStyle(color: isMe ? Colors.white70 : Colors.grey, fontSize: 9)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white, elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 14), onPressed: () {}),
          ),
        ),
        title: Row(
          children: [
            const CircleAvatar(backgroundImage: AssetImage('assets/images/person.jpg'), radius: 18),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Benjamin", style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold)),
                Text("Active now", style: TextStyle(color: Color(0xff797C7B), fontSize: 10)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.assignment_outlined, color: Colors.black, size: 20), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert, color: Colors.black, size: 20), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          _buildOrderTimer(),
          _buildDateDivider("Today"),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _messages.length,
              itemBuilder: (context, index) => _buildChatBubble(_messages[index]),
            ),
          ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(icon: const Icon(Icons.attach_file, color: Colors.black54), onPressed: () => _pickImage(ImageSource.gallery)),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: TextField(
                    controller: _controller,
                    onChanged: (val) => setState(() => _isWriting = val.isNotEmpty),
                    decoration: const InputDecoration(hintText: "Write your message", border: InputBorder.none, hintStyle: TextStyle(fontSize: 13)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (_isWriting)
                GestureDetector(
                  onTap: () => _handleSubmitted(_controller.text),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(color: Color(0xFF0D0D1B), shape: BoxShape.circle),
                    child: const Icon(Icons.send, color: Colors.white, size: 18),
                  ),
                )
              else
                Row(
                  children: [
                    IconButton(icon: const Icon(Icons.camera_alt_outlined, color: Colors.black54), onPressed: () => _pickImage(ImageSource.camera)),
                    GestureDetector(
                      onLongPress: _toggleRecording, // تسجيل عند الضغط المطول
                      onLongPressUp: _toggleRecording, // إيقاف عند رفع الإصبع
                      child: Icon(_isRecording ? Icons.stop_circle : Icons.mic_none, color: _isRecording ? Colors.red : Colors.black54),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {

              Navigator.push(context, MaterialPageRoute(builder: (context) =>InvoiceScreen() ,));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0D0D1B),
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text("Create an Invoice", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}