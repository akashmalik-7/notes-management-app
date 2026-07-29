import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:notes_management_app/providers/quote_provider.dart';
import 'package:notes_management_app/screens/notes/edit_note_screen.dart';
import 'package:notes_management_app/screens/profile/profile_screen.dart';
import 'package:notes_management_app/widgets/note_card.dart';
import 'package:provider/provider.dart';

import '../../models/note_model.dart';
import '../../providers/note_provider.dart';
import '../notes/add_note_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void showDeleteDialog(BuildContext context, String noteId) {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Note"),

          content: const Text("Are you sure you want to delete this note?"),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text("Cancel"),
            ),

            TextButton(
              onPressed: () async {
                await Provider.of<NoteProvider>(
                  context,
                  listen: false,
                ).deleteNote(noteId);

                Navigator.pop(context);
              },

              child: const Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  final TextEditingController searchController = TextEditingController();

  String searchQuery = "";

  bool newestFirst = true;

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: searchQuery.isEmpty
            ? const Text("My Notes")
            : TextField(
                controller: searchController,

                autofocus: true,

                decoration: const InputDecoration(
                  hintText: "Search notes",

                  border: InputBorder.none,
                ),

                onChanged: (value) {
                  setState(() {
                    searchQuery = value.toLowerCase();
                  });
                },
              ),

        actions: [
          IconButton(
            icon: Icon(searchQuery.isEmpty ? Icons.search : Icons.close),

            onPressed: () {
              setState(() {
                if (searchQuery.isNotEmpty) {
                  searchController.clear();

                  searchQuery = "";
                }
              });
            },
          ),

          PopupMenuButton(
            icon: const Icon(Icons.sort),

            itemBuilder: (context) => [
              const PopupMenuItem(value: "new", child: Text("Newest First")),

              const PopupMenuItem(value: "old", child: Text("Oldest First")),
            ],

            onSelected: (value) {
              setState(() {
                newestFirst = value == "new";
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),

            onPressed: () {
              Navigator.push(
                context,

                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,

            MaterialPageRoute(builder: (_) => const AddNoteScreen()),
          );
        },

        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          Consumer<QuoteProvider>(
            builder: (context, provider, child) {
              if (provider.quote == null && !provider.loading) {
                provider.fetchQuote();
              }

              if (provider.loading) {
                return const Padding(
                  padding: EdgeInsets.all(20),

                  child: CircularProgressIndicator(),
                );
              }

              if (provider.error != null) {
                return Padding(
                  padding: const EdgeInsets.all(20),

                  child: Text(provider.error!),
                );
              }

              return Card(
                margin: const EdgeInsets.all(16),

                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Text(
                        "💡 Daily Quote",

                        style: TextStyle(
                          fontSize: 18,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        provider.quote!.quote,

                        style: const TextStyle(fontSize: 16),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "- ${provider.quote!.author}",

                        style: const TextStyle(fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Expanded(
            child: StreamBuilder<List<NoteModel>>(
              stream: Provider.of<NoteProvider>(
                context,
                listen: false,
              ).getNotes(user!.uid),

              builder: (context, snapshot) {
                // Loading

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                // Error

                if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                }

                // Empty

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Icon(
                          Icons.note_add_outlined,

                          size: 90,

                          color: Colors.grey,
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "No Notes Found",

                          style: TextStyle(
                            fontSize: 20,

                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Create your first note using + button",

                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                List<NoteModel> notes = snapshot.data!;
                // Search Filter

                if (searchQuery.isNotEmpty) {
                  notes = notes.where((note) {
                    return note.title.toLowerCase().contains(searchQuery) ||
                        note.description.toLowerCase().contains(searchQuery);
                  }).toList();
                }
                notes.sort((a, b) {
                  if (newestFirst) {
                    return b.createdAt.compareTo(a.createdAt);
                  } else {
                    return a.createdAt.compareTo(b.createdAt);
                  }
                });

                return RefreshIndicator(
                  onRefresh: () async {
                    setState(() {});
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),

                    itemCount: notes.length,

                    itemBuilder: (context, index) {
                      NoteModel note = notes[index];

                      return NoteCard(
                        note: note,
                        onEdit: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EditNoteScreen(note: note),
                            ),
                          );
                        },

                        onDelete: () {
                          showDeleteDialog(context, note.id);
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
