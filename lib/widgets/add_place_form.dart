import 'package:favorite_places/models/place.dart';
import 'package:favorite_places/providers/place_provider.dart';
import 'package:favorite_places/utils/validate_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddPlaceForm extends ConsumerStatefulWidget {
  const AddPlaceForm({super.key});

  @override
  ConsumerState<AddPlaceForm> createState() => _AddPlaceFormState();
}

class _AddPlaceFormState extends ConsumerState<AddPlaceForm> {
  final _formKey = GlobalKey<FormState>();
  String _currentTitle = '';

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      ref.read(PlaceProvider.notifier).addPlace(Place(title: _currentTitle));
      Navigator.pop(context);
    }
  }

  void _onCameraTap() {}

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            initialValue: _currentTitle,
            validator: validatePlaceTitle,
            onSaved: (value) {
              _currentTitle = value!;
            },
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              label: const Text(
                'Title',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            height: 250,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(width: 1, color: Colors.white30),
            ),
            child: TextButton.icon(
              onPressed: _onCameraTap,
              label: const Text('Take a picture'),
              icon: const Icon(Icons.camera),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _onSubmit,
                label: const Text('Add'),
                icon: Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
