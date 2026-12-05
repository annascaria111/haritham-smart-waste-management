
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:harithamapp/chat_page.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final supabase = Supabase.instance.client;
  final messageController = TextEditingController();

  List<Map<String, dynamic>> residents = [];
  List<Map<String, dynamic>> messages = [];
  Map<String, dynamic>? selectedResident;
  bool loading = true;
  bool sending = false;

  String get myId => supabase.auth.currentUser!.id;

  @override
  void initState() {
    super.initState();
    loadResidents();
  }

  Future<void> loadResidents() async {
    try {
      final data = await supabase.rpc('get_chat_users');

      if (!mounted) return;
      setState(() {
        residents = List<Map<String, dynamic>>.from(data);
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not load users: $e')),
      );
    }
  }

  Future<void> openChat(Map<String, dynamic> resident) async {
    setState(() {
      selectedResident = resident;
      messages = [];
      loading = true;
    });
    await loadMessages();
  }

  Future<void> loadMessages() async {
    if (selectedResident == null) return;

    try {
      final otherId = selectedResident!['id'].toString();

      final sent = await supabase
          .from('collection_messages')
          .select()
          .eq('sender_id', myId)
          .eq('receiver_id', otherId);

      final received = await supabase
          .from('collection_messages')
          .select()
          .eq('sender_id', otherId)
          .eq('receiver_id', myId);

      final combined = [
        ...List<Map<String, dynamic>>.from(sent),
        ...List<Map<String, dynamic>>.from(received),
      ];

      combined.sort((a, b) =>
          (a['created_at'] ?? '').toString().compareTo(
                (b['created_at'] ?? '').toString(),
              ));

      if (!mounted) return;
      setState(() {
        messages = combined;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not load messages: $e')),
      );
    }
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();
    if (text.isEmpty || selectedResident == null || sending) return;

    setState(() => sending = true);

    try {
      await supabase.from('collection_messages').insert({
        'sender_id': myId,
        'receiver_id': selectedResident!['id'],
        'sender_role': 'worker',
        'message': text,
      });

      messageController.clear();
      await loadMessages();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Message failed: $e')),
      );
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        title: Text(selectedResident == null
            ? 'Messages'
            : selectedResident!['full_name'] ?? 'Resident'),
        leading: selectedResident == null
            ? null
            : IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => setState(() {
                  selectedResident = null;
                  messages = [];
                }),
              ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: selectedResident == null
                ? loadResidents
                : loadMessages,
          ),
        ],
      ),
      body: selectedResident == null
          ? loading
              ? const Center(child: CircularProgressIndicator())
              : residents.isEmpty
                  ? const Center(child: Text('No other users found'))
                  : ListView.builder(
                      itemCount: residents.length,
                      itemBuilder: (context, index) {
                        final person = residents[index];
                        return ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.person),
                          ),
                          title: Text(person['full_name'] ?? 'Resident'),
                          subtitle: Text(person['phone'] ?? 'Chat with user'),
                          trailing:
                              const Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () => openChat(person),
                        );
                      },
                    )
          : Column(
              children: [
                Expanded(
                  child: loading
                      ? const Center(child: CircularProgressIndicator())
                      : messages.isEmpty
                          ? const Center(
                              child: Text('Start your conversation!'),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.all(12),
                              itemCount: messages.length,
                              itemBuilder: (context, index) {
                                final msg = messages[index];
                                final mine = msg['sender_id'] == myId;

                                return Align(
                                  alignment: mine
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  child: Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    padding: const EdgeInsets.all(12),
                                    constraints:
                                        const BoxConstraints(maxWidth: 280),
                                    decoration: BoxDecoration(
                                      color: mine
                                          ? Colors.green.shade100
                                          : Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(msg['message'] ?? ''),
                                  ),
                                );
                              },
                            ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: messageController,
                            decoration: const InputDecoration(
                              hintText: 'Type a message...',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: sending ? null : sendMessage,
                          icon: const Icon(Icons.send, color: Colors.green),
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
