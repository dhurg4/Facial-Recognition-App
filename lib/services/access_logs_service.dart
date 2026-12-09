import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'auth_service.dart';

class AccessLogScreen extends StatelessWidget {
  const AccessLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUser = authService.value.currentUser;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Access Logs',
          style: GoogleFonts.raleway(color: Colors.white, fontSize: 20),
        ),
        backgroundColor: Colors.blueGrey[500],
      ),
      body: currentUser == null
          ? Center(
              child: Text(
                'Please sign in to view access logs.',
                style: GoogleFonts.raleway(fontSize: 16),
              ),
            )
          : StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('access_log')
                  .where('user_id', isEqualTo: currentUser.uid)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('Error: ${snapshot.error}'),
                  );
                }

                final docs = snapshot.data?.docs ?? [];

                if (docs.isEmpty) {
                  return Center(
                    child: Text(
                      'No access logs recorded yet.',
                      style: GoogleFonts.raleway(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: docs.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    final name = data['name'] ?? 'Unknown';
                    final rawTimestamp = data['timestamp'];

                    String formattedTime = 'No timestamp';
                    if (rawTimestamp is Timestamp) {
                      final dt = rawTimestamp.toDate().toLocal();
                      formattedTime =
                          '${dt.day}/${dt.month}/${dt.year} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
                    } else if (rawTimestamp != null) {
                      formattedTime = rawTimestamp.toString();
                    }

                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blueGrey[100],
                        child: Icon(Icons.history, color: Colors.blueGrey[800]),
                      ),
                      title: Text(
                        name,
                        style: GoogleFonts.raleway(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(
                        formattedTime,
                        style: GoogleFonts.raleway(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}