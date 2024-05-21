import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static const name = 'snackbar_screen';
  const SnackbarScreen({super.key});

  void showCustomSnackbar(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Hola mundo')));
  }

  void openDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('¿Are you sure?'),
        content: const Text(
            'In officia consequat veniam eu eiusmod reprehenderit qui laboris est. Eiusmod enim fugiat aute ullamco duis. Cillum fugiat nisi consequat aute cupidatat labore elit nisi exercitation deserunt ex. Est irure ex et dolor aute voluptate do esse.'),
        actions: [
          TextButton(
              onPressed: () => context.pop(), child: const Text('Cancel')),
          FilledButton(
              onPressed: () => context.pop(), child: const Text('Acept'))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Snackbars and dialogs'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
                onPressed: () {
                  showAboutDialog(context: context, children: [
                    const Text('lorems ipsumb cosequated ut fugiat.')
                  ]);
                },
                child: const Text('licencies use')),
            FilledButton.tonal(
                onPressed: () {
                  openDialog(context);
                },
                child: const Text('show dialog screen')),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            showCustomSnackbar(context);
          },
          icon: const Icon(Icons.remove_red_eye_outlined),
          label: const Text('Show Snackbar')),
    );
  }
}
