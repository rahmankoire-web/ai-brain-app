// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../services/ai_brain_api.dart';

class AIBrainScreen extends StatefulWidget {
  const AIBrainScreen({super.key});

  @override
  State<AIBrainScreen> createState() => _AIBrainScreenState();
}

class _AIBrainScreenState extends State<AIBrainScreen> {
  final controller = TextEditingController();
  final messages = <Map<String, String>>[];
  bool loading = false;
  bool connected = false;

  @override
  void initState() {
    super.initState();
    checkConnection();
  }

  Future<void> checkConnection() async {
    final result = await AIBrainAPI.isConnected();
    if (mounted) setState(() => connected = result);
  }

  Future<void> sendMessage() async {
    final message = controller.text.trim();
    if (message.isEmpty || loading) return;

    controller.clear();
    setState(() {
      messages.add({'role': 'You', 'text': message});
      loading = true;
    });

    try {
      final answer = await AIBrainAPI.sendMessage(message);
      if (mounted) {
        setState(() {
          messages.add({'role': 'AI Brain', 'text': answer});
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          messages.add({
            'role': 'System',
            'text': 'Connection failed. Check that the backend is running and its URL is correct.',
          });
        });
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI BRAIN'),
        actions: [
          IconButton(
            onPressed: checkConnection,
            icon: const Icon(Icons.refresh),
            tooltip: 'Check connection',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: connected ? Colors.green.shade100 : Colors.orange.shade100,
            child: Text(
              connected ? 'AI Brain backend connected' : 'Backend not connected',
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: messages.isEmpty
                ? const Center(
                    child: Text(
                      'Welcome to AI Brain.\nSend a message to begin.',
                      textAlign: TextAlign.center,
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final item = messages[index];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['role']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(item['text']!),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          if (loading) const LinearProgressIndicator(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                        hintText: 'Ask AI Brain something...',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),
                  IconButton(
                    onPressed: loading ? null : sendMessage,
                    icon: const Icon(Icons.send),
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
