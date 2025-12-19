import 'package:flutter/material.dart';
import '../widgets/app_button.dart';
import '../widgets/app_input.dart';
import '../widgets/app_select.dart';

class DemoPage extends StatefulWidget {
  const DemoPage({super.key});

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  final TextEditingController nameController = TextEditingController();
  String selectedValue = 'Option 1';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo UI')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            /// INPUTS
            AppInput(
              controller: nameController,
              label: 'Name',
            ),
            const SizedBox(height: 16),

            AppInput(
              controller: TextEditingController(),
              label: 'Password',
              obscureText: true,
            ),
            const SizedBox(height: 16),

            /// SELECT
            AppSelect(
              value: selectedValue,
              items: const ['Option 1', 'Option 2', 'Option 3'],
              onChanged: (value) {
                setState(() {
                  selectedValue = value!;
                });
              },
            ),
            const SizedBox(height: 24),

            /// BUTTONS
            AppButton(
              label: 'Default Button',
              onPressed: () {},
            ),
            const SizedBox(height: 8),

            AppButton(
              label: 'Filled Button',
              type: AppButtonType.filled,
              backgroundColor: Colors.green,
              onPressed: () {},
            ),
            const SizedBox(height: 8),

            AppButton(
              label: 'Outlined Button',
              type: AppButtonType.online,
              backgroundColor: Colors.red,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
