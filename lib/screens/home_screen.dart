import 'package:contact_c15/screens/user_card.dart';
import 'package:contact_c15/utils/app_colors.dart';
import 'package:contact_c15/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

import 'add_user_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const routeName = 'HomeScreen' ;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, String>> users = [];

  Future<void> _navigateToAddUser() async {
    final result = await Navigator.pushNamed(context, AddUserScreen.routeName);

    if (result != null && result is Map<String, String>) {
      setState(() {
        users.add(result);
      });
    }
  }

  Future<void> _confirmDeleteAll() async {
    if (users.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No contacts to delete')),
      );
      return;
    }

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete all?'),
        content: const Text('Are you sure you want to delete all contacts?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Delete')),
        ],
      ),
    );

    if (ok == true) {
      setState(() => users.clear());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("Route", style: AppTextStyles.title),
      ),
      body: users.isEmpty
          ? const Center(
        child: Text(
          "There Is No Contacts Added Here",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      )
          : Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.72,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: users.length,
          itemBuilder: (context, index) {
            return UserCard(
              name: users[index]['name']!,
              email: users[index]['email']!,
              phone: users[index]['phone']!,
              image: users[index]['image']!,
              onDelete: () {
                setState(() {
                  users.removeAt(index);
                });
              },
            );
          },
        ),
      ),


      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [

          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SizedBox(
              width: 60,
              height: 60,
              child: FloatingActionButton(
                heroTag: 'fab_delete_all',
                tooltip: 'Delete all',
                backgroundColor: AppColors.deleteButton,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                onPressed: _confirmDeleteAll,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
            ),
          ),

          SizedBox(
            width: 60,
            height: 60,
            child: FloatingActionButton(
              heroTag: 'fab_add',
              tooltip: 'Add contact',
              backgroundColor: AppColors.buttonColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              onPressed: _navigateToAddUser,
              child: const Icon(Icons.add, color: Colors.black),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
