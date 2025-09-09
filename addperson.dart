import 'package:flutter/material.dart';
import 'person.dart';

class AddPersonPage extends StatefulWidget {
  final Person? person;
  const AddPersonPage({super.key, this.person});

  @override
  State<AddPersonPage> createState() => _AddPersonPageState();
}

class _AddPersonPageState extends State<AddPersonPage> {
  final TextEditingController _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    if (widget.person != null) {
      _controller.text = widget.person!.name;
    }
  }

  String? nameValidator(String? value) {
    if (value == null || value.trim().isEmpty) return "Name cannot be empty";
    if (value.trim().length < 2) return "Name must be at least 2 letters";
    return null;
  }

  void submitPerson() {
    setState(() {
      _submitted = true;
    });
    if (_formKey.currentState!.validate()) {
      final person = Person(name: _controller.text.trim());
      Navigator.pop(context, person);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          autovalidateMode: _submitted
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.person == null ? "Add Person" : "Edit Person",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: _controller,
                validator: nameValidator,
                decoration: const InputDecoration(
                  hintText: "Enter name",
                  border: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black87)),
                  focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black87)),
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black87)),
                  errorStyle: TextStyle(fontSize: 12, color: Colors.red),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 48,
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: submitPerson,
                  child: Text(
                    widget.person == null ? "Add" : "ok",
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
