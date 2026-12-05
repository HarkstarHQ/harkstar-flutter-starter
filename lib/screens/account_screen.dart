import 'package:flutter/material.dart';
import 'package:harkstar_flutter/harkstar_flutter.dart';

import '../session.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final hint = text.bodySmall?.copyWith(color: Colors.black54, height: 1.4);
    final heading = text.labelMedium?.copyWith(color: Colors.black54, letterSpacing: 0.6);

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: ListenableBuilder(
        listenable: session,
        builder: (context, _) {
          final user = session.user;
          return ListView(padding: const EdgeInsets.all(20), children: [
            _Card(children: [
              Text('SIGNED IN', style: heading),
              if (user != null) ...[
                Text(user.name, style: text.titleMedium),
                Text('${user.email} · user id ${user.id}', style: hint),
                OutlinedButton(onPressed: session.signOut, child: const Text('Sign out')),
              ] else ...[
                Text("You're a guest. Everything you do is still tracked, and becomes yours when you sign in.",
                    style: text.bodyMedium),
                FilledButton(onPressed: () => session.signIn(demoUser), child: Text('Sign in as ${demoUser.name}')),
              ],
            ]),
            const SizedBox(height: 16),
            _Card(children: [
              Text('THIS INSTALL', style: heading),
              Text('Anonymous id', style: hint),
              // This install's anonymous id: how your server names a guest (someone not signed in) to
              // send them a push or mute a category. A new one after every sign-out, so ask again then.
              FutureBuilder<String?>(
                key: ValueKey(user?.id),
                future: Harkstar.anonymousId(),
                builder: (context, snapshot) => SelectableText(snapshot.data ?? '…', style: text.bodyMedium),
              ),
              Text('Harkstar library ${Harkstar.version}', style: hint),
              OutlinedButton(onPressed: Harkstar.flush, child: const Text('Send queued events now')),
              Text(
                "Events go out in batches every few seconds. Send them now to see them in the dashboard's Events "
                'page straight away.',
                style: hint,
              ),
            ]),
          ]);
        },
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 8, children: children),
    );
  }
}
