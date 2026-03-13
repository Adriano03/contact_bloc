import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1,
          children: [
            CardButton(
              label: 'Bloc Example',
              onPressed: () {
                Navigator.of(context).pushNamed('/bloc/example');
              },
            ),
            CardButton(
              label: 'Example Freezed',
              onPressed: () {
                Navigator.of(context).pushNamed('/bloc/freezed/example');
              },
            ),
            CardButton(
              label: 'Contact',
              onPressed: () {
                Navigator.of(context).pushNamed('/contacts/list');
              },
            ),
            CardButton(
              label: 'Contact Cubit',
              onPressed: () {
                Navigator.of(context).pushNamed('/contact/cubit/list');
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CardButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const CardButton({required this.label, required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      margin: const EdgeInsets.all(2),
      child: Card(
        child: InkWell(
          onTap: onPressed,
          child: Center(child: Text(label, style: Theme.of(context).textTheme.labelMedium)),
        ),
      ),
    );
  }
}
