import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  _QuizState createState() => _QuizState();
}

class _QuizState extends State<QuizPage> {
  // Variables d'état
  int currentQuestion = 0; // la question courante du quiz
  int score = 0; // le score qui sera calculé par la suite
  bool quizFinished = false; // pour savoir si le quiz est terminé
  
  // Tableau dynamique qui contiendra le contenu de votre quiz
  final List<Map<String, Object>> quiz = [
    {
      "title": "Question 1",
      "answers": [
        {"answer": "Réponse 1", "correct": false},
        {"answer": "Réponse 2", "correct": false},
        {"answer": "Réponse correcte", "correct": true}
      ]
    },
    {
      "title": "Question 2",
      "answers": [
        {"answer": "Réponse correcte", "correct": true},
        {"answer": "Réponse 4", "correct": false},
        {"answer": "Réponse 5", "correct": false}
      ]
    },
  ];

  // Méthode pour gérer la sélection d'une réponse
  void _answerQuestion(bool isCorrect) {
    setState(() {
      // Calcul du score
      if (isCorrect) {
        score++;
      }
      
      // Passage à la question suivante
      if (currentQuestion < quiz.length - 1) {
        currentQuestion++;
      } else {
        // Quiz terminé - afficher l'écran de résultat
        quizFinished = true;
      }
    });
  }

  // Méthode pour recommencer le quiz
  void _restartQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      quizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Si le quiz est terminé, afficher l'écran de résultat
    if (quizFinished) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Résultat du Quiz'),
          backgroundColor: const Color.fromARGB(255, 29, 130, 11),
          elevation: 4,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icône de résultat
              Icon(
                score == quiz.length ? Icons.emoji_events : Icons.assignment_turned_in,
                size: 80,
                color: score == quiz.length ? Colors.amber : Colors.green,
              ),
              
              SizedBox(height: 30),
              
              // Titre du résultat
              Text(
                score == quiz.length ? 'Félicitations !' : 'Quiz Terminé !',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
              ),
              
              SizedBox(height: 20),
              
              // Score en pourcentage
              Text(
                '${(100 * score / quiz.length).round()}%',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[700],
                ),
              ),
              
              SizedBox(height: 10),
              
              // Score en fraction
              Text(
                'Score: $score/${quiz.length}',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.grey[700],
                ),
              ),
              
              SizedBox(height: 30),
              
              // Message personnalisé selon le score
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  score == quiz.length 
                    ? 'Excellent ! Vous avez répondu correctement à toutes les questions !'
                    : score >= quiz.length / 2
                      ? 'Bon travail ! Continuez à vous améliorer.'
                      : 'Ne vous découragez pas ! Essayez à nouveau.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
              ),
              
              SizedBox(height: 40),
              
              // Bouton pour recommencer
              ElevatedButton(
                onPressed: _restartQuiz,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 29, 130, 11),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  elevation: 4,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  child: Text(
                    'Recommencer le Quiz',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Sinon, afficher l'interface normale du quiz
    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz App'),
        backgroundColor: const Color.fromARGB(255, 29, 130, 11),
        elevation: 4,
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          // Titre de la page avec le numéro de question
          ListTile(
            title: Center(
              child: Text(
                "Question ${currentQuestion + 1}/${quiz.length}",
                style: const TextStyle(
                  fontSize: 22, 
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 7, 99, 211),
                ),
              ),
            ),
          ),
          
          SizedBox(height: 20),
          
          // Affichage du titre de la question
          ListTile(
            title: Center(
              child: Text(
                quiz[currentQuestion]['title'].toString(),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
          
          SizedBox(height: 30),
          
          // Affichage des réponses
          ...(quiz[currentQuestion]['answers'] as List<Map<String, Object>>)
              .map((answer) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: ListTile(
                title: ElevatedButton(
                  onPressed: () {
                    _answerQuestion(answer['correct'] as bool);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 142, 149, 156),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    elevation: 4,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.0),
                    child: Text(
                      answer['answer'].toString(),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
          
          SizedBox(height: 30),
          
          // Affichage du score actuel
          Card(
            color: Colors.green[50],
            child: ListTile(
              title: Center(
                child: Text(
                  "Score actuel: $score/${quiz.length}",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}