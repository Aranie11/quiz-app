import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const PathSelectionScreen(),
    );
  }
}

// ---------------- PATH SELECTION ----------------
class PathSelectionScreen extends StatelessWidget {
  const PathSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Choose a Path")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            PathCard(
              title: "Networking",
              image: "assets/networking.jpg",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => QuizScreen(
                    title: "Networking",
                    questions: networkingQuestions,
                  ),
                ),
              ),
            ),
            PathCard(
              title: "Programming",
              image: "assets/programming.jpg",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => QuizScreen(
                    title: "Programming",
                    questions: programmingQuestions,
                  ),
                ),
              ),
            ),
            PathCard(
              title: "IoT",
              image: "assets/iot.jpg",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => QuizScreen(
                    title: "IoT",
                    questions: iotQuestions,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- PATH CARD ----------------
class PathCard extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback onTap;

  const PathCard({
    super.key,
    required this.title,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        leading: Image.asset(image, width: 50),
        title: Text(title, style: const TextStyle(fontSize: 20)),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }
}

// ---------------- QUIZ SCREEN ----------------
class QuizScreen extends StatefulWidget {
  final String title;
  final List<Map<String, Object?>> questions;

  const QuizScreen({
    super.key,
    required this.title,
    required this.questions,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int index = 0;
  int score = 0;

  void checkAnswer(int selected) {
    if (selected == widget.questions[index]['answer']) {
      score++;
    }

    if (index < widget.questions.length - 1) {
      setState(() => index++);
    } else {
      showResult();
    }
  }

  void showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Quiz Finished"),
        content: Text("Score: $score / ${widget.questions.length}"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Back to Paths"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.questions[index];

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (index + 1) / widget.questions.length,
            ),
            const SizedBox(height: 20),

            if (q['image'] != null)
              Image.asset(q['image'] as String, height: 150),

            const SizedBox(height: 20),
            Text(
              q['question'] as String,
              style: const TextStyle(fontSize: 22),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            ...(q['options'] as List<String>).asMap().entries.map(
                  (e) => Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ElevatedButton(
                      onPressed: () => checkAnswer(e.key),
                      child: Text(e.value),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

// ---------------- QUESTIONS ----------------

final List<Map<String, Object?>> networkingQuestions = [
  {
    'question': 'What device connects networks?',
    'options': ['Switch', 'Router', 'Hub', 'Repeater'],
    'answer': 1,
    'image': 'assets/router.jpg',
  },
  {
    'question': 'OSI model layers?',
    'options': ['5', '6', '7', '8'],
    'answer': 2,
    'image': null,
  },
  {
    'question': 'Common IP version?',
    'options': ['IPv2', 'IPv4', 'IPv5', 'IPv1'],
    'answer': 1,
    'image': null,
  },
  {
    'question': 'Private IP?',
    'options': ['8.8.8.8', '192.168.1.1', '1.1.1.1', '172.32.0.1'],
    'answer': 1,
    'image': null,
  },
  {
    'question': 'Web protocol?',
    'options': ['FTP', 'HTTP', 'SMTP', 'SNMP'],
    'answer': 1,
    'image': null,
  },
];

final List<Map<String, Object?>> programmingQuestions = [
  {
    'question': 'What does HTML stand for?',
    'options': [
      'Hyper Text Markup Language',
      'High Text Machine Language',
      'Hyperlinks Text Mark Language',
      'None'
    ],
    'answer': 0,
    'image': 'assets/html.png',
  },
  {
    'question': 'Styling language?',
    'options': ['HTML', 'CSS', 'Java', 'Python'],
    'answer': 1,
  
  },
  {
    'question': 'Flutter uses?',
    'options': ['Java', 'Dart', 'Kotlin', 'Swift'],
    'answer': 1,
    'image': null,
  },
  {
    'question': 'OOP stands for?',
    'options': [
      'Object Oriented Programming',
      'Open Object Program',
      'Optional Output Process',
      'None'
    ],
    'answer': 0,
    'image': null,
  },
  {
    'question': 'Not a language?',
    'options': ['Python', 'Java', 'HTML', 'C++'],
    'answer': 2,
    'image': null,
  },
];

final List<Map<String, Object?>> iotQuestions = [
  {
    'question': 'IoT stands for?',
    'options': [
      'Internet of Things',
      'Input of Tools',
      'Internet of Technology',
      'None'
    ],
    'answer': 0,
    'image': 'assets/iot.png',
  },
  {
    'question': 'IoT board?',
    'options': ['Arduino', 'Printer', 'Router', 'Monitor'],
    'answer': 0,
    'image': null,
  },
  {
    'question': 'IoT uses?',
    'options': ['Sensors', 'Actuators', 'Internet', 'All'],
    'answer': 3,
    'image': null,
  },
  {
    'question': 'IoT protocol?',
    'options': ['MQTT', 'FTP', 'SMTP', 'POP'],
    'answer': 0,
    'image': null,
  },
  {
    'question': 'Smart home is?',
    'options': ['AI', 'IoT', 'ML', 'Blockchain'],
    'answer': 1,
    'image': null,
  },
];
