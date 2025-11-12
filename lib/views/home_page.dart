import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/controller/Text_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController textController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.favorite, color: const Color.fromARGB(255, 181, 46, 46)),
        backgroundColor: const Color.fromARGB(255, 210, 200, 212),
        centerTitle: true,
        title: Text('List', style: TextStyle(color: Colors.black)),
      ),
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: TextField(
                controller: textController,
                decoration: InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                final text = textController.text.trim();
                if (text.isNotEmpty) {
                  context.read<TextController>().addText(text);
                   textController.clear();
                }
              },
              child: Text("Add"),
            ),
            
            SizedBox(height: 20),

            Expanded(
              child: Consumer<TextController>(
                builder: (context, value, child) {
                  return ListView.builder(
                    itemCount: value.items.length,
                    itemBuilder: (context, index) {
                      return ListTile(title: Text(value.items[index]));
                    },
                    
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
