
import 'package:flutter/material.dart';
import 'about_page.dart';
import 'contact_page.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: '/',
    routes: {
      '/': (context) => HomePage(),
      '/about': (context) => AboutPage(),
      '/contact': (context) => ContactPage(),
    },
  ));
}

// ----------------- HOME PAGE -----------------
class HomePage extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/about',
                  arguments: "Selamat datang di About Page!",
                );
              },
              child: const Text("Go to About"),
            ),
            ElevatedButton(
              onPressed: () {
              Navigator.pushNamed(context, '/contact');
              },
              child: const Text("Go to Contact"),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Masukkan Judul Halaman Baru",
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                String input = _controller.text.isEmpty
                    ? "Halaman Dinamis"
                    : _controller.text;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DynamicPage(title: input),
                  ),
                );
              },
              child: const Text("Buat Halaman Dinamis"),
            ),
          ],
        ),
      ),
    );
  }
}




// ----------------- DYNAMIC PAGE -----------------
class DynamicPage extends StatelessWidget {
  final String title;
  DynamicPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Back to Home"),
        ),
      ),
    );
  }
}
