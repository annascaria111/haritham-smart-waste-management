
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:harithamapp/login.dart';
import 'package:harithamapp/chat_page.dart';

class WorkerDashboard extends StatefulWidget {
  const WorkerDashboard({super.key});

  @override
  State<WorkerDashboard> createState() => _WorkerDashboardState();
}

class _WorkerDashboardState extends State<WorkerDashboard> {
  final supabase = Supabase.instance.client;

  bool loading = true;
  List<Map<String, dynamic>> requests = [];
  String workerCode = 'HKS001';

  @override
  void initState() {
    super.initState();
    loadWorkerRequests();
  }

  Future<void> loadWorkerRequests() async {
    try {
      final user = supabase.auth.currentUser;

      if (user == null) return;

      final worker = await supabase
          .from('worker_details')
          .select('worker_code')
          .eq('worker_id', user.id)
          .maybeSingle();

      final data = await supabase
          .from('collection_requests')
          .select()
          .eq('assigned_worker', user.id)
          .order('created_at', ascending: false);

      if (!mounted) return;

      setState(() {
        workerCode = worker?['worker_code'] ?? 'HKS001';
        requests = List<Map<String, dynamic>>.from(data);
        loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => loading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading requests: $error')),
      );
    }
  }

  Future<void> completeRequest(String requestId) async {
  try {
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception('Worker is not logged in.');
    }

    final updatedRows = await supabase
        .from('collection_requests')
        .update({'status': 'Completed'})
        .eq('id', requestId)
        .eq('assigned_worker', user.id)
        .select();

    if (updatedRows.isEmpty) {
      throw Exception(
        'No request was updated. Check the worker ID and Supabase update permissions.',
      );
    }

    await loadWorkerRequests();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Collection marked as completed!'),
      ),
    );
  } catch (error) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Update failed: $error')),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Worker Dashboard',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF2E7D32),
        actions: [
  // Refresh button
  IconButton(
    icon: const Icon(Icons.refresh, color: Colors.white),
    onPressed: loadWorkerRequests,
  ),

  // Logout button
  IconButton(
    icon: const Icon(Icons.logout, color: Colors.white),
    tooltip: 'Logout',
    onPressed: () async {
      await Supabase.instance.client.auth.signOut();

      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
        (route) => false,
      );
    },
  ),
],
      ),
      body: RefreshIndicator(
        onRefresh: loadWorkerRequests,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              color: const Color(0xFFE8F5E9),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFF2E7D32),
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: const Text(
                  'Welcome, Haritha Karma Sena Worker!',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Worker Code: $workerCode'),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'My Assigned Collection Requests',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (loading)
              const Center(child: CircularProgressIndicator())
            else if (requests.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'No collection requests assigned yet.',
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            else
              ...requests.map((request) {
                final status = request['status']?.toString() ?? 'Pending';
                final id = request['id']?.toString() ?? '';

                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          request['waste_type']?.toString() ?? 'Waste',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text('Location: ${request['address'] ?? 'Not provided'}'),
                        Text('Status: $status'),
                        if (request['description'] != null)
                          Text('Description: ${request['description']}'),
                        const SizedBox(height: 12),
                        if (status.toLowerCase() != 'completed')
                          ElevatedButton(
                            onPressed: id.isEmpty
                                ? null
                                : () => completeRequest(id),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2E7D32),
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Mark as Completed'),
                          )
                        else
                          const Chip(
                            label: Text('Completed'),
                            backgroundColor: Color(0xFFE8F5E9),
                          ),
                      ],
                    ),
                  ),
                );
              }),
         Card(
  child: ListTile(
    leading: const Icon(Icons.chat, color: Color(0xFF2E7D32)),
    title: const Text(
      'Messages',
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
    subtitle: const Text('Chat with residents'),
    trailing: const Icon(Icons.arrow_forward_ios),
   onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ChatPage(),
    ),
  );
},
  ),
),
          ],
        ),
      ),
    );
  }
}
