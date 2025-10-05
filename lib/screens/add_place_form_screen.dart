import 'package:favorite_places/widgets/add_place_form.dart';
import 'package:flutter/material.dart';

class AddPlaceFormScreen extends StatelessWidget {
  const AddPlaceFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add new place'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: const AddPlaceForm(),
        ),
      ),
    );
  }
}
