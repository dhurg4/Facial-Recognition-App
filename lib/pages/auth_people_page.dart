import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'add_auth_person_page.dart';
import 'package:fyp_app/services/vid_upload_service.dart';

class AuthorisedPeoplePage extends StatelessWidget {
  const AuthorisedPeoplePage({super.key});

  void _confirmDelete(BuildContext context, String authId, String name, String storagePath, String userId) {
    final service = AuthPeopleService();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete Person', style: GoogleFonts.raleway(fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to remove $name? This will delete their video and all extracted training data.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel', style: GoogleFonts.raleway(color: Colors.grey[700])),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              try {
                await service.deleteAuthorisedPerson(
                  authId: authId,
                  storagePath: storagePath,
                  userId: userId,
                );
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$name deleted successfully.')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Failed to delete: $e')),
                  );
                }
              }
            },
            child: Text('Delete', style: GoogleFonts.raleway(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Authorised List',
          style: GoogleFonts.raleway(color: Colors.white, fontSize: 20),
        ),
        backgroundColor: Colors.blueGrey[500],
      ),
      body: currentUser == null
          ? Center(
              child: Text(
                'Please sign in to view authorised people.',
                style: GoogleFonts.raleway(fontSize: 16),
              ),
            )
          : StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('auth_people')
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
                      'No authorised people added yet.',
                      style: GoogleFonts.raleway(fontSize: 16, color: Colors.grey[600]),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: docs.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    final authId = docs[index].id;
                    final name = data['name'] ?? 'Unnamed';
                    final storagePath = data['storage_path'] ?? '';

                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blueGrey[100],
                        child: Icon(Icons.person, color: Colors.blueGrey[800]),
                      ),
                      title: Text(
                        name,
                        style: GoogleFonts.raleway(fontWeight: FontWeight.w600, fontSize: 16),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () => _confirmDelete(
                          context,
                          authId,
                          name,
                          storagePath,
                          currentUser.uid,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blueGrey[500],
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text('Add Person', style: GoogleFonts.raleway(color: Colors.white)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddAuthorisedPersonPage()),
          );
        },
      ),
    );
  }
}