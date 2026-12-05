import 'package:harithamapp/complaint.dart';
import 'payment.dart';
import 'request.dart';
import 'package:flutter/material.dart';
import 'package:harithamapp/chat_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:harithamapp/login.dart';

class ResidentDashboard extends StatelessWidget {
  const ResidentDashboard({super.key});

  static const Color darkGreen = Color(0xFF2E7D32);
  static const Color lightBackground = Color(0xFFF7F9F7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBackground,
      appBar: AppBar(
        backgroundColor: darkGreen,
        foregroundColor: Colors.white,
        title: const Text(
          'Haritham',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
       actions: [
  IconButton(
    icon: const Icon(Icons.notifications_outlined),
    onPressed: () {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Notifications')),
      );
    },
  ),
  IconButton(
    icon: const Icon(Icons.logout),
    tooltip: 'Logout',
    onPressed: () async {
      await Supabase.instance.client.auth.signOut();

      if (!context.mounted) return;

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Resident! 🌱',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Keep your surroundings clean and green.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: darkGreen,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.recycling, color: Colors.white, size: 38),
                  SizedBox(height: 12),
                  Text(
                    'Waste Collection',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Manage your waste collection requests easily.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
            const Text(
              'Quick Services',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.15,
              children: [
                _serviceCard(
                  context,
                  Icons.local_shipping_outlined,
                  'Request Pickup',
                ),
                
                _serviceCard(
                  context,
                  Icons.payment_outlined,
                  'Payments',
                ),
                _serviceCard(
  context,
  Icons.chat,
  'Messages',
),
                _serviceCard(
                  context,
                  Icons.report_problem_outlined,
                  'Complaints',
                ),
              ],
            ),

            const SizedBox(height: 25),
            const Text(
              'Collection Information',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(
                  Icons.calendar_month,
                  color: darkGreen,
                  size: 30,
                ),
                title: const Text('Collection Schedule'),
                subtitle: const Text('Check your upcoming collection day'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Collection schedule coming soon'),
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

  Widget _serviceCard(
    BuildContext context,
    IconData icon,
    String title,
  ) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
      onTap: () {
  if (title == 'Request Pickup') {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const RequestPage(),
    ),
  );
} else if (title == 'Payments') {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const PaymentPage(),
    ),
  );
} else if (title == 'Complaints') {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ComplaintPage(),
    ),
  );
} else if (title == 'Messages') {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => ChatPage(),
    ),
  );
} else {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('$title selected')),
  );
}
},
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 38, color: darkGreen),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
