import 'package:flutter/material.dart';
import 'package:nook/config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class WriteScreen extends StatefulWidget {
  const WriteScreen({super.key});
  @override
  State<WriteScreen> createState() => _WriteScreenState();
}
class _WriteScreenState extends State<WriteScreen> {
  final title = TextEditingController();
  final body = TextEditingController();
  String? message;
  @override
  void dispose() { title.dispose(); body.dispose(); super.dispose(); }
  Future<void> submit() async {
    if (!supabaseConfigured) return;
    try {
      await Supabase.instance.client.rpc('add_note', params: {'title': title.text.trim(), 'body': body.text.trim()});
      setState(() => message = 'Saved');
    } catch (e) { setState(() => message = e.toString()); }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Write')),
      body: ListView(padding: const EdgeInsets.all(24), children: [
        TextField(controller: title, decoration: const InputDecoration(labelText: 'Title')),
        TextField(controller: body, decoration: const InputDecoration(labelText: 'Body')),
        const SizedBox(height: 16),
        FilledButton(onPressed: submit, child: const Text('Save')),
        if (message != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(message!)),
      ]),
    );
  }
}
