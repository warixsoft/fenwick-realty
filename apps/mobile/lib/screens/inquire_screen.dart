import 'package:flutter/material.dart';
import 'package:fenwick/config.dart';
import 'package:fenwick/money.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class InquireScreen extends StatefulWidget {
  const InquireScreen({super.key});
  @override
  State<InquireScreen> createState() => _InquireScreenState();
}

class _InquireScreenState extends State<InquireScreen> {
  List<Map<String, dynamic>> listings = [];
  String? listing;
  String? message;
  final note = TextEditingController(text: 'Can I view this week?');

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  void dispose() {
    note.dispose();
    super.dispose();
  }

  Future<void> load() async {
    if (!supabaseConfigured) return;
    final d = await Supabase.instance.client.from('listings').select().eq('status', 'listed');
    setState(() {
      listings = List<Map<String, dynamic>>.from(d);
      listing = listings.isNotEmpty ? listings.first['id'] as String : null;
    });
  }

  Future<void> submit() async {
    if (listing == null) return;
    try {
      await Supabase.instance.client.rpc('send_inquiry', params: {
        'listing': listing,
        'body': note.text.trim(),
      });
      setState(() => message = 'Sent to the board');
    } catch (e) {
      setState(() => message = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inquire')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          DropdownButtonFormField<String>(
            value: listing,
            items: listings.map((d) => DropdownMenuItem(
              value: d['id'] as String,
              child: Text('${d['title']} · ${formatCents(d['price_cents'] as int)}'),
            )).toList(),
            onChanged: (v) => setState(() => listing = v),
            decoration: const InputDecoration(labelText: 'House'),
          ),
          const SizedBox(height: 12),
          TextField(controller: note, decoration: const InputDecoration(labelText: 'Note')),
          const SizedBox(height: 16),
          FilledButton(onPressed: submit, child: const Text('Send to the board')),
          if (message != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(message!)),
        ],
      ),
    );
  }
}
