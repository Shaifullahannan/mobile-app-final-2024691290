// ============================================================
// RECIPE EXPLORER - ABOUT SCREEN
// FILE: lib/screens/about_screen.dart
//
// PURPOSE:
// 1. Display the student's profile photograph.
// 2. Display the student's name and student ID.
// 3. Show university and course information.
// 4. Explain what the Recipe Explorer application does.
//
// FINAL EXAM:
// Search "EXAM CHANGE HERE" to find editable sections.
// ============================================================


// ============================================================
// SECTION 1: IMPORT FLUTTER
// ============================================================

// Import Flutter's Material Design widgets.
import 'package:flutter/material.dart';


// ============================================================
// SECTION 2: CREATE ABOUT SCREEN
// ============================================================

// StatelessWidget is suitable because this screen displays
// fixed information and does not need to manage changing state.
class AboutScreen extends StatelessWidget {

  // Constructor for the About Screen.
  const AboutScreen({super.key});


  // ==========================================================
  // SECTION 3: BUILD THE USER INTERFACE
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    // Scaffold provides the basic structure of the screen.
    return Scaffold(

      // ======================================================
      // SECTION 4: APP BAR
      //
      // EXAM CHANGE HERE:
      // Change the title displayed at the top.
      // ======================================================

      appBar: AppBar(
        title: const Text('About Me'),
      ),


      // ======================================================
      // SECTION 5: MAIN CONTENT
      // ======================================================

      body: Center(

        // Allows scrolling on smaller mobile screens.
        child: SingleChildScrollView(

          // Adds spacing around the screen content.
          padding: const EdgeInsets.all(24),

          child: Column(

            // Centers the content vertically within the column.
            mainAxisAlignment: MainAxisAlignment.center,

            // Centers the content horizontally.
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [

              // =================================================
              // SECTION 6: PROFILE PHOTOGRAPH
              //
              // EXAM CHANGE HERE:
              // Change the photograph size or image path.
              // =================================================

              const CircleAvatar(

                // Controls the profile photograph size.
                // Increase 65 to make the photograph larger.
                // Decrease 65 to make it smaller.
                radius: 65,

                // Load the photograph from the assets folder.
                backgroundImage: AssetImage(
                  'assets/images/profile.jpg',
                ),
              ),


              // Space below the photograph.
              const SizedBox(height: 25),


              // =================================================
              // SECTION 7: STUDENT NAME
              //
              // EXAM CHANGE HERE:
              // Replace YOUR FULL NAME with your actual name.
              // =================================================

              const Text(
                'Hannan Shaifulla',

                // Center-align the student's name.
                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),


              // Space below the student's name.
              const SizedBox(height: 12),


              // =================================================
              // SECTION 8: STUDENT ID
              //
              // EXAM CHANGE HERE:
              // Replace YOUR STUDENT ID with your actual ID.
              // =================================================

              const Text(
                'Student ID: 2024691290',

                style: TextStyle(
                  fontSize: 18,
                ),
              ),


              // Space below student information.
              const SizedBox(height: 25),


              // =================================================
              // SECTION 9: UNIVERSITY INFORMATION
              //
              // EXAM CHANGE HERE:
              // Modify the university name if required.
              // =================================================

              const Text(
                'Kyungsung University',

                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),


              // Space below the university name.
              const SizedBox(height: 10),


              // =================================================
              // SECTION 10: COURSE INFORMATION
              // =================================================

              const Text(
                'Mobile App Design (Flutter)',

                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Semester: 5th',

                style: TextStyle(
                  fontSize: 16,
                ),
              ),


              // Space before application details.
              const SizedBox(height: 30),


              // =================================================
              // SECTION 11: APPLICATION TITLE
              //
              // EXAM CHANGE HERE:
              // Change the application name displayed here.
              // =================================================

              const Text(
                'About Chef Shaif Book',

                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),


              const SizedBox(height: 12),


              // =================================================
              // SECTION 12: APPLICATION DESCRIPTION
              //
              // EXAM CHANGE HERE:
              // Modify the application description.
              // =================================================

              const Text(
                'Recipe Explorer is a Flutter application '
                'that allows users to explore food categories, '
                'search for recipes, view ingredients and cooking '
                'instructions, and save their favorite meals. '
                'Recipe information is retrieved from TheMealDB API.',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 16,
                  height: 1.6,
                ),
              ),


              // Add spacing at the bottom of the screen.
              const SizedBox(height: 20),

            ],
          ),
        ),
      ),
    );
  }
}