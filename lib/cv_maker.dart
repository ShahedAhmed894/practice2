// main.dart
import 'package:flutter/material.dart';




// cv_maker_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'cv_maker2.dart';

class CvMakerWidget extends StatefulWidget {
  const CvMakerWidget({super.key});

  @override
  State<CvMakerWidget> createState() => _CvMakerWidgetState();
}

class _CvMakerWidgetState extends State<CvMakerWidget> {
  final _formKey = GlobalKey<FormState>();

  // Personal Information Controllers
  final TextEditingController _firstName = TextEditingController();
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _greeting = TextEditingController();
  final TextEditingController _position = TextEditingController();

  // Professional Summary
  final TextEditingController _summary = TextEditingController();

  // Education Controllers
  final TextEditingController _degree = TextEditingController();
  final TextEditingController _university = TextEditingController();
  final TextEditingController _graduationYear = TextEditingController();
  final TextEditingController _gpa = TextEditingController();

  // Experience Controllers
  final TextEditingController _jobTitle = TextEditingController();
  final TextEditingController _company = TextEditingController();
  final TextEditingController _workDuration = TextEditingController();
  final TextEditingController _jobDescription = TextEditingController();

  // Skills
  final TextEditingController _skills = TextEditingController();

  // Languages
  final TextEditingController _languages = TextEditingController();

  @override
  void dispose() {
    // Dispose all controllers
    _firstName.dispose();
    _lastName.dispose();
    _email.dispose();
    _phone.dispose();
    _address.dispose();
    _greeting.dispose();
    _position.dispose();
    _summary.dispose();
    _degree.dispose();
    _university.dispose();
    _graduationYear.dispose();
    _gpa.dispose();
    _jobTitle.dispose();
    _company.dispose();
    _workDuration.dispose();
    _jobDescription.dispose();
    _skills.dispose();
    _languages.dispose();
    super.dispose();
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.blue, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.blue, width: 2),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.blue[800],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CV Maker", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue[700],
        elevation: 2,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Personal Information Section
              _buildSectionTitle("📋 Personal Information"),
              _buildTextField(
                controller: _firstName,
                label: "First Name",
                hint: "Enter your first name",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your first name';
                  }
                  return null;
                },
              ),
              _buildTextField(
                controller: _lastName,
                label: "Last Name",
                hint: "Enter your last name",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your last name';
                  }
                  return null;
                },
              ),
              _buildTextField(
                controller: _email,
                label: "Email",
                hint: "Enter your email address",
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              _buildTextField(
                controller: _phone,
                label: "Phone Number",
                hint: "Enter your phone number",
                keyboardType: TextInputType.phone,
              ),
              _buildTextField(
                controller: _address,
                label: "Address",
                hint: "Enter your address",
                maxLines: 2,
              ),
              _buildTextField(
                controller: _greeting,
                label: "Professional Greeting",
                hint: "e.g., Dear Hiring Manager",
              ),
              _buildTextField(
                controller: _position,
                label: "Desired Position",
                hint: "Enter the position you're applying for",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter desired position';
                  }
                  return null;
                },
              ),

              // Professional Summary Section
              _buildSectionTitle("💼 Professional Summary"),
              _buildTextField(
                controller: _summary,
                label: "Professional Summary",
                hint: "Write a brief summary about yourself and your career goals",
                maxLines: 4,
              ),

              // Education Section
              _buildSectionTitle("🎓 Education"),
              _buildTextField(
                controller: _degree,
                label: "Degree",
                hint: "e.g., Bachelor of Computer Science",
              ),
              _buildTextField(
                controller: _university,
                label: "University/College",
                hint: "Enter your university or college name",
              ),
              _buildTextField(
                controller: _graduationYear,
                label: "Graduation Year",
                hint: "e.g., 2023",
                keyboardType: TextInputType.number,
              ),
              _buildTextField(
                controller: _gpa,
                label: "GPA (Optional)",
                hint: "e.g., 3.8/4.0",
                keyboardType: TextInputType.number,
              ),

              // Work Experience Section
              _buildSectionTitle("💼 Work Experience"),
              _buildTextField(
                controller: _jobTitle,
                label: "Job Title",
                hint: "e.g., Software Developer",
              ),
              _buildTextField(
                controller: _company,
                label: "Company Name",
                hint: "Enter company name",
              ),
              _buildTextField(
                controller: _workDuration,
                label: "Duration",
                hint: "e.g., Jan 2022 - Present",
              ),
              _buildTextField(
                controller: _jobDescription,
                label: "Job Description",
                hint: "Describe your responsibilities and achievements",
                maxLines: 4,
              ),

              // Skills Section
              _buildSectionTitle("🛠️ Skills"),
              _buildTextField(
                controller: _skills,
                label: "Skills",
                hint: "e.g., Flutter, Dart, Java, Python (separate with commas)",
                maxLines: 3,
              ),

              // Languages Section
              _buildSectionTitle("🌐 Languages"),
              _buildTextField(
                controller: _languages,
                label: "Languages",
                hint: "e.g., English (Fluent), Spanish (Intermediate)",
                maxLines: 2,
              ),

              SizedBox(height: 32),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CvMaker2(
                  firstName: _firstName.text,
                  lastName: _lastName.text,
                  email: _email.text,
                  phone: _phone.text,
                  address: _address.text,
                  greeting: _greeting.text,
                  position: _position.text,
                  summary: _summary.text,
                  degree: _degree.text,
                  university: _university.text,
                  graduationYear: _graduationYear.text,
                  gpa: _gpa.text,
                  jobTitle: _jobTitle.text,
                  company: _company.text,
                  workDuration: _workDuration.text,
                  jobDescription: _jobDescription.text,
                  skills: _skills.text,
                  languages: _languages.text,
                ),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Please fill in all required fields'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        label: Text("Generate CV"),
        icon: Icon(Icons.arrow_forward),
        backgroundColor: Colors.blue[700],
      ),
    );
  }
}

// cv_maker2.dart

class CvMaker2 extends StatelessWidget {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String address;
  final String greeting;
  final String position;
  final String summary;
  final String degree;
  final String university;
  final String graduationYear;
  final String gpa;
  final String jobTitle;
  final String company;
  final String workDuration;
  final String jobDescription;
  final String skills;
  final String languages;

  const CvMaker2({
    Key? key,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.address,
    required this.greeting,
    required this.position,
    required this.summary,
    required this.degree,
    required this.university,
    required this.graduationYear,
    required this.gpa,
    required this.jobTitle,
    required this.company,
    required this.workDuration,
    required this.jobDescription,
    required this.skills,
    required this.languages,
  }) : super(key: key);

  Widget _buildSectionHeader(String title, IconData icon) {
    return Container(
      margin: EdgeInsets.only(top: 20, bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue[800], size: 20),
          SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue[800],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    if (value.isEmpty) return SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label: ",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsChips(String skillsText) {
    if (skillsText.isEmpty) return SizedBox.shrink();

    List<String> skillsList = skillsText.split(',').map((s) => s.trim()).toList();

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: skillsList.map((skill) => Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.blue[50],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.blue[200]!),
        ),
        child: Text(
          skill,
          style: TextStyle(
            color: Colors.blue[800],
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      )).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Generated CV", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue[700],
        actions: [
          IconButton(
            icon: Icon(Icons.share, color: Colors.white),
            onPressed: () {
              // Add sharing functionality here
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('CV ready to share!')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
            borderRadius: BorderRadius.circular(8),
          ),
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue[700]!, Colors.blue[500]!],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Text(
                      "$firstName $lastName",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (position.isNotEmpty) ...[
                      SizedBox(height: 8),
                      Text(
                        position,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white70,
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                ),
              ),

              // Contact Information
              if (email.isNotEmpty || phone.isNotEmpty || address.isNotEmpty) ...[
                _buildSectionHeader("Contact Information", Icons.contact_phone),
                if (email.isNotEmpty)
                  _buildInfoRow("Email", email),
                if (phone.isNotEmpty)
                  _buildInfoRow("Phone", phone),
                if (address.isNotEmpty)
                  _buildInfoRow("Address", address),
              ],

              // Professional Summary
              if (summary.isNotEmpty) ...[
                _buildSectionHeader("Professional Summary", Icons.person),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Text(
                    summary,
                    style: TextStyle(fontSize: 14, height: 1.5),
                    textAlign: TextAlign.justify,
                  ),
                ),
              ],

              // Education
              if (degree.isNotEmpty || university.isNotEmpty) ...[
                _buildSectionHeader("Education", Icons.school),
                Container(
                  padding: EdgeInsets.all(12),
                  margin: EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.blue[25],
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.blue[100]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (degree.isNotEmpty)
                        Text(
                          degree,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[800],
                          ),
                        ),
                      if (university.isNotEmpty)
                        Text(
                          university,
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                      if (graduationYear.isNotEmpty || gpa.isNotEmpty)
                        Row(
                          children: [
                            if (graduationYear.isNotEmpty)
                              Text("Graduated: $graduationYear"),
                            if (graduationYear.isNotEmpty && gpa.isNotEmpty)
                              Text(" | "),
                            if (gpa.isNotEmpty)
                              Text("GPA: $gpa"),
                          ],
                        ),
                    ],
                  ),
                ),
              ],

              // Work Experience
              if (jobTitle.isNotEmpty || company.isNotEmpty) ...[
                _buildSectionHeader("Work Experience", Icons.work),
                Container(
                  padding: EdgeInsets.all(12),
                  margin: EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.green[25],
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.green[100]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (jobTitle.isNotEmpty)
                        Text(
                          jobTitle,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[800],
                          ),
                        ),
                      if (company.isNotEmpty)
                        Text(
                          company,
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                      if (workDuration.isNotEmpty)
                        Text(
                          workDuration,
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                      if (jobDescription.isNotEmpty) ...[
                        SizedBox(height: 8),
                        Text(
                          jobDescription,
                          style: TextStyle(fontSize: 14, height: 1.4),
                          textAlign: TextAlign.justify,
                        ),
                      ],
                    ],
                  ),
                ),
              ],

              // Skills
              if (skills.isNotEmpty) ...[
                _buildSectionHeader("Skills", Icons.build),
                _buildSkillsChips(skills),
              ],

              // Languages
              if (languages.isNotEmpty) ...[
                _buildSectionHeader("Languages", Icons.language),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange[25],
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.orange[100]!),
                  ),
                  child: Text(
                    languages,
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],

              // Greeting
              if (greeting.isNotEmpty) ...[
                SizedBox(height: 30),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue[200]!),
                  ),
                  child: Text(
                    greeting,
                    style: TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: Colors.blue[800],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],

              SizedBox(height: 30),

              // Footer
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  "Generated with CV Maker App",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.edit),
            backgroundColor: Colors.orange,
            heroTag: "edit",
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              // Add print/save functionality here
              HapticFeedback.lightImpact();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('CV saved successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Icon(Icons.download),
            backgroundColor: Colors.green,
            heroTag: "save",
          ),
        ],
      ),
    );
  }
}