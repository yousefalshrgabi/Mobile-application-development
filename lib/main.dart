import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shared Preferences Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const String _keyUsername = 'username';
  static const String _keyCounter = 'counter';
  String _username = '';
  int _counter = 0;

  final TextEditingController _nameController = TextEditingController();

  bool _isLoading = true; 

  @override
  void initState() {
    super.initState();
    _loadDataFromPrefs();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _loadDataFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _username = prefs.getString(_keyUsername) ?? '';
      _counter = prefs.getInt(_keyCounter) ?? 0;
      _nameController.text = _username;
      _isLoading = false;
    });
  }

  Future<void> _saveUsername() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUsername, _nameController.text.trim());

    setState(() {
      _username = _nameController.text.trim();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم حفظ الاسم بنجاح ✅'),
      ),
    );
  }

  Future<void> _incrementCounter() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _counter++;
    });

    await prefs.setInt(_keyCounter, _counter);
  }

  Future<void> _resetData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUsername);
    await prefs.remove(_keyCounter);

    setState(() {
      _username = '';
      _counter = 0;
      _nameController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shared Preferences Demo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'اسم المستخدم:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'ادخل اسمك هنا',
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _saveUsername,
              child: const Text('حفظ الاسم'),
            ),
            const SizedBox(height: 16),

            Text(
              _username.isEmpty
                  ? 'لا يوجد اسم محفوظ حالياً.'
                  : 'مرحباً، $_username ',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 32),

            const Text(
              'عداد يتم حفظه في SharedPreferences:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                Text(
                  'القيمة الحالية: $_counter',
                  style: const TextStyle(fontSize: 18),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: const Text('زيادة +1'),
                ),
              ],
            ),

            const Spacer(),

            Center(
              child: TextButton(
                onPressed: _resetData,
                child: const Text(
                  'إعادة تعيين البيانات',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
