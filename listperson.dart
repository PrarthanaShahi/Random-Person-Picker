import 'package:flutter/material.dart';
import 'addperson.dart';
import 'person.dart';

class ListPerson extends StatefulWidget {
  const ListPerson({super.key});

  @override
  State<ListPerson> createState() => _ListPersonState();
}

class _ListPersonState extends State<ListPerson> {
  final List<Person> persons = [];
  final List<String> topics = [];
  String? _randomName;
  String? _randomTopic;
  final TextEditingController _topicController = TextEditingController();
  final _topicFormKey = GlobalKey<FormState>();
  bool _topicSubmitted = false;

  @override
  Widget build(BuildContext context) {
    final existingNames = persons.map((p) => p.name).toList();
    final existingTopics = topics.toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            const Text(
              "Person List",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.black),
                  onPressed: () async {
                    final Person? newPerson = await Navigator.push<Person>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddPersonPage(),
                      ),
                    );
                    if (newPerson != null) {
                      setState(() {
                        persons.add(newPerson);
                        _randomName = null;
                      });
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    flex: 1,
                    child: SingleChildScrollView(
                      child: Column(
                        children: List.generate(persons.length, (index) {
                          final person = persons[index];
                          return InkWell(
                            onTap: () async {
                              final Person? updatedPerson = await Navigator.push<Person>(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => AddPersonPage(person: person)),
                              );
                              if (updatedPerson != null) {
                                setState(() {
                                  persons[index] = updatedPerson;
                                  _randomName = null;
                                });
                              }
                            },
                            child: Container(
                              margin: const EdgeInsets.only(top: 8),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.black87),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      person.name,
                                      style: const TextStyle(
                                          fontSize: 16, color: Colors.black),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.close,
                                        color: Colors.black),
                                    onPressed: () {
                                      setState(() {
                                        persons.removeAt(index);
                                        _randomName = null;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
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
                      onPressed: () {
                        if (existingNames.isEmpty) return;
                        existingNames.shuffle();
                        setState(() {
                          _randomName = existingNames.first;
                        });
                      },
                      child: const Text(
                        "Random Person",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  if (_randomName != null)
                    Container(
                      margin: const EdgeInsets.only(top: 12),
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.black26),
                      ),
                      child: Center(
                        child: Text(
                          _randomName!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 32),
                  const Text(
                    "Topics",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Form(
                    key: _topicFormKey,
                    autovalidateMode: _topicSubmitted
                        ? AutovalidateMode.onUserInteraction
                        : AutovalidateMode.disabled,
                    child: TextFormField(
                      controller: _topicController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Topic cannot be empty";
                        }
                        if (value.trim().length < 2) {
                          return "Topic must be at least 2 letters";
                        }
                        return null;
                      },
                      onFieldSubmitted: (_) {
                        setState(() {
                          _topicSubmitted = true;
                        });
                        if (_topicFormKey.currentState!.validate()) {
                          setState(() {
                            topics.add(_topicController.text.trim());
                            _topicController.clear();
                            _randomTopic = null;
                            _topicSubmitted = false;
                          });
                        }
                      },
                      decoration: const InputDecoration(
                        hintText: "Enter topic",
                        border: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.black87)),
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.black87)),
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.black87)),
                        errorStyle:
                            TextStyle(fontSize: 12, color: Colors.red),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    flex: 1,
                    child: SingleChildScrollView(
                      child: Column(
                        children: List.generate(topics.length, (index) {
                          final topic = topics[index];
                          return Container(
                            margin: const EdgeInsets.only(top: 8),
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.black87),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    topic,
                                    style: const TextStyle(
                                        fontSize: 16, color: Colors.black),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close,
                                      color: Colors.black),
                                  onPressed: () {
                                    setState(() {
                                      topics.removeAt(index);
                                      _randomTopic = null;
                                    });
                                  },
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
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
                      onPressed: () {
                        if (existingTopics.isEmpty) return;
                        existingTopics.shuffle();
                        setState(() {
                          _randomTopic = existingTopics.first;
                        });
                      },
                      child: const Text(
                        "Random Topic",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  if (_randomTopic != null)
                    Container(
                      margin: const EdgeInsets.only(top: 12),
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.black26),
                      ),
                      child: Center(
                        child: Text(
                          _randomTopic!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
