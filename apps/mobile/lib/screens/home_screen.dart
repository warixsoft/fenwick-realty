import 'package:flutter/material.dart';
import 'package:fenwick/config.dart';
import 'package:fenwick/money.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> rows = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    if (!supabaseConfigured) { setState(() => loading = false); return; }
    final data = await Supabase.instance.client.from('listings').select().neq('status', 'sold').order('price_cents');
    setState(() { rows = List<Map<String, dynamic>>.from(data); loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('On the market')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : rows.isEmpty
              ? const Center(child: Text('Nothing listed.'))
              : ListView(
                  children: [
                    for (final r in rows)
                      ListTile(
                        title: Text(r['title'] as String),
                        subtitle: Text('${r['suburb']} · ${r['beds']} bed · ${formatCents(r['price_cents'] as int)}'),
                      ),
                  ],
                ),
    );
  }
}
