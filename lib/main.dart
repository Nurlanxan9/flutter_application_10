import 'package:flutter/material.dart';

void main() => runApp(const GfgCloneApp());

class GfgCloneApp extends StatelessWidget {
  const GfgCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GeekforGeeks – User Data Management',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      home: const GfgPage(),
    );
  }
}

class User {
  String name, email, mobile, address;
  User(this.name, this.email, this.mobile, this.address);
}

class GfgPage extends StatefulWidget {
  const GfgPage({super.key});
  @override
  State<GfgPage> createState() => _GfgPageState();
}

class _GfgPageState extends State<GfgPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _mobile = TextEditingController();
  final _address = TextEditingController();

  final List<User> _rows = [];

  void _add() {
    setState(() {
      _rows.add(
        User(
          _name.text.trim(),
          _email.text.trim(),
          _mobile.text.trim(),
          _address.text.trim(),
        ),
      );
      _name.clear();
      _email.clear();
      _mobile.clear();
      _address.clear();
    });
  }

  Future<void> _editName(int i) async {
    final ctrl = TextEditingController(text: _rows[i].name);
    final res = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Enter the updated name:'),
        content: TextField(controller: ctrl, autofocus: true),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, ctrl.text.trim()),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (res != null && res.isNotEmpty) {
      setState(() => _rows[i].name = res);
    }
  }

  void _delete(int i) => setState(() => _rows.removeAt(i));

  @override
  Widget build(BuildContext context) {
    final g = Colors.green.shade700;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  const Text(
                    'GeekforGeeks',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w800,
                      fontSize: 28,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'User Data Management',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),

                 
                  _label('Name:'),
                  _input(_name, hint: 'Enter Name...'),
                  _label('Email ID:'),
                  _input(_email, hint: 'Enter Email...'),
                  _label('Mobile Details:'),
                  _input(
                    _mobile,
                    hint: 'Enter Mobile Details...',
                    keyboard: TextInputType.phone,
                  ),
                  _label('Address:'),
                  _input(_address, hint: 'Enter Address...'),
                  const SizedBox(height: 8),
                  Center(
                    child: FilledButton(
                      onPressed: _add,
                      child: const Text('Add'),
                    ),
                  ),
                  const SizedBox(height: 18),

                  
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: g, width: 2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      children: [
                        Container(
                          color: g,
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 12,
                          ),

                          child: Row(
                            children: const [
                              _Head('Name'),
                              _Head('Email'),
                              _Head('Mobile Details'),
                              _Head('Address'),
                              _Head('Action', flex: 2),
                            ],
                          ),
                        ),
                        if (_rows.isEmpty)
                          const SizedBox(height: 80)
                        else
                          Column(
                            children: List.generate(_rows.length, (i) {
                              final u = _rows[i];
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 12,
                                ),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    _Cell(u.name),
                                    _Cell(u.email),
                                    _Cell(u.mobile),
                                    _Cell(u.address),
                                    Expanded(
                                      flex: 2,
                                      child: Row(
                                        children: [
                                          FilledButton(
                                            onPressed: () => _editName(i),
                                            child: const Text('Edit'),
                                          ),
                                          const SizedBox(width: 8),
                                          OutlinedButton(
                                            onPressed: () => _delete(i),
                                            child: const Text('Delete'),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String t) => Padding(
    padding: const EdgeInsets.only(top: 8, bottom: 6),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Text(t, style: const TextStyle(fontWeight: FontWeight.w600)),
    ),
  );

  Widget _input(
    TextEditingController c, {
    String? hint,
    TextInputType? keyboard,
  }) {
    return TextField(
      controller: c,
      keyboardType: keyboard,
      decoration: InputDecoration(
        hintText: hint,
        isDense: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }
}

class _Head extends StatelessWidget {
  final String text;
  final int flex;
  const _Head(this.text, {this.flex = 1, super.key});
  @override
  Widget build(BuildContext context) => Expanded(
    flex: flex,
    child: Text(
      text,
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
    ),
  );
}

class _Cell extends StatelessWidget {
  final String text;
  final int flex;
  const _Cell(this.text, {this.flex = 1, super.key});
  @override
  Widget build(BuildContext context) => Expanded(flex: flex, child: Text(text));
}
