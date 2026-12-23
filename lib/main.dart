
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Chat',
      theme: ThemeData(useMaterial3: true),
      home: const ChatScreen(),
    );
  }
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  String _reply = '';

  void _generateReply() {
    final String input = _textController.text.trim();

    if (input.isEmpty) {
      setState(() {
        _reply = 'Please type: Hi my_name';
      });
      return;
    }

    // Example input: "hello samarth"
    final List<String> words = input.split(' ');

    if (words.length >= 2 &&
        words[0].toLowerCase() == 'hello') {
      final String userName = words.sublist(1).join(' ');

      setState(() {
        _reply = 'Hello, $userName how are you';
      });
    } else {
      setState(() {
        _reply = 'Please write: hi my_name';
      });
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Chat'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter message',
                hintText: 'hello my_name',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _generateReply,
              child: const Text('Reply'),
            ),
            const SizedBox(height: 30),
            if (_reply.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _reply,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
          ],
        ),
      ),
    );
  }
}