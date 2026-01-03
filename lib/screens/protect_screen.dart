import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class ProtectScreen extends StatelessWidget {
  const ProtectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            auth.isUnlocked ? Icons.lock_open : Icons.lock,
            size: 80,
            color: auth.isUnlocked ? Colors.green : Colors.red,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              await auth.unlockVault();
            },
            child: const Text('Unlock Vault'),
          ),
        ],
      ),
    );
  }
}
