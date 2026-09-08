import 'package:flutter/material.dart';

class InterExceptionWidgets extends StatefulWidget {
  final VoidCallback onRetry;
  const InterExceptionWidgets({super.key, required this.onRetry});

  @override
  State<InterExceptionWidgets> createState() => _InterExceptionWidgetsState();
}

class _InterExceptionWidgetsState extends State<InterExceptionWidgets> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.cloud_off, size: 100, color: Colors.red),
        const SizedBox(height: 20),
        Text('No Internet Connection'),
        const SizedBox(height: 10),
        ElevatedButton(onPressed: widget.onRetry, child: const Text('Retry')),
      ],
    );
  }
}
