import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/vault_provider.dart';

class VaultScreen extends StatefulWidget {
  const VaultScreen({super.key});

  @override
  State<VaultScreen> createState() => _VaultScreenState();
}

class _VaultScreenState extends State<VaultScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController secretController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final vault = Provider.of<VaultProvider>(context);

    // 🔒 LOCKED STATE
    if (!auth.isUnlocked) {
      return const Center(
        child: Text(
          'Vault Locked 🔒\nUnlock from Protect tab',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    // 🔓 UNLOCKED STATE
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // 🔐 LOCK BUTTON (NEW)
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              icon: const Icon(Icons.lock),
              label: const Text('Lock Vault'),
              onPressed: () {
                auth.lockVault();
              },
            ),
          ),

          const SizedBox(height: 16),

          // TITLE INPUT
          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),

          // SECRET INPUT
          TextField(
            controller: secretController,
            decoration: const InputDecoration(
              labelText: 'Secret / Password',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),

          // SAVE BUTTON
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty &&
                    secretController.text.isNotEmpty) {
                  vault.addItem(
                    titleController.text,
                    secretController.text,
                  );

                  titleController.clear();
                  secretController.clear();
                }
              },
              child: const Text('Save to Vault'),
            ),
          ),

          const SizedBox(height: 20),

          // SAVED DATA LIST
          Expanded(
            child: vault.items.isEmpty
                ? const Center(child: Text('No data saved yet'))
                : ListView.builder(
                    itemCount: vault.items.length,
                    itemBuilder: (context, index) {
                      final item = vault.items[index];
                      return Card(
                        child: ListTile(
                          title: Text(item.title),
                          subtitle: Text(item.secret),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              vault.deleteItem(index);
                            },
                          ),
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
