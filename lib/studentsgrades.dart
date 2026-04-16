import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

class StudentGradesPage extends StatefulWidget {
  final String studentId;

  const StudentGradesPage({Key? key, required this.studentId})
      : super(key: key);

  @override
  _StudentGradesPageState createState() => _StudentGradesPageState();
}

class _StudentGradesPageState extends State<StudentGradesPage> {
  Map<String, dynamic>? studentData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchStudentData();
  }

  Future<void> fetchStudentData() async {
    try {
      FirebaseApp secondaryApp = Firebase.app('gradesDatabase');

      FirebaseFirestore gradesDb =
          FirebaseFirestore.instanceFor(app: secondaryApp);

      DocumentSnapshot doc =
          await gradesDb.collection('students').doc(widget.studentId).get();

      if (doc.exists) {
        setState(() {
          studentData = doc.data() as Map<String, dynamic>;
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
        print('No student found with ID: ${widget.studentId}');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print('Error fetching data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.studentId.toUpperCase()}\'s Grades'),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : studentData == null
              ? Center(child: Text('No data available'))
              : ListView(
                  padding: EdgeInsets.all(20),
                  children: [
                    _buildGradeCard('Biology', studentData!['bio'] ?? 0),
                    _buildGradeCard('Math', studentData!['math'] ?? 0),
                    _buildGradeCard(
                        'Mobile Development', studentData!['mobile'] ?? 0),
                    _buildGradeCard('Physics', studentData!['physics'] ?? 0),
                    SizedBox(height: 20),
                    _buildTotalScore(),
                  ],
                ),
    );
  }

  Widget _buildGradeCard(String subject, int grade) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(subject, style: TextStyle(fontWeight: FontWeight.bold)),
        trailing: Text('$grade/100',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: _getGradeColor(grade),
            )),
        subtitle: LinearProgressIndicator(
          value: grade / 100,
          backgroundColor: Colors.grey[200],
          valueColor: AlwaysStoppedAnimation<Color>(_getGradeColor(grade)),
        ),
      ),
    );
  }

  Widget _buildTotalScore() {
    if (studentData == null) return SizedBox();

    int total = (studentData!['bio'] ?? 0) +
        (studentData!['math'] ?? 0) +
        (studentData!['mobile'] ?? 0) +
        (studentData!['physics'] ?? 0);
    double average = total / 4;

    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Total Score',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                )),
            SizedBox(height: 10),
            Text('$total/400',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                )),
            SizedBox(height: 10),
            Text('Average: ${average.toStringAsFixed(1)}/100',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blue[800],
                )),
          ],
        ),
      ),
    );
  }

  Color _getGradeColor(int grade) {
    if (grade >= 90) return Colors.green;
    if (grade >= 80) return Colors.lightGreen;
    if (grade >= 70) return Colors.yellow[700]!;
    if (grade >= 60) return Colors.orange;
    return Colors.red;
  }
}
