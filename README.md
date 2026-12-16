 🩸 Unified Blood Donor Application

**A centralized mobile application for blood donation and emergency blood management.**

The Unified Blood Donor Application is a full-stack mobile application developed to connect blood donors, hospitals, blood banks, and administrators through a unified platform. It aims to simplify blood requests, improve donor coordination, and support timely blood availability during emergencies.

 📌 Project Overview

Finding compatible blood donors during emergencies can be challenging due to delays in communication, limited availability information, and fragmented coordination.

This project addresses these challenges by providing a centralized platform where hospitals can raise blood requests, donors can respond to requests, and blood banks can manage their inventory.

The application also incorporates a **rule-based AI donor matching and prioritization mechanism** to identify suitable donors based on blood group compatibility, eligibility, availability, and geographical proximity.

 🎯 Project Objectives

- Develop a centralized platform for blood donation and emergency blood management.
- Connect donors, hospitals, and blood banks through a single application.
- Simplify blood request and inventory management.
- Improve donor identification through compatibility-based matching.
- Support location-based donor and hospital discovery.
- Enhance communication through in-app and email notifications.

 👥 Key Modules

| Module | Description |
|---|---|
| **Donor** | Registration, profile management, availability, donation history, and blood request responses. |
| **Hospital** | Hospital management, emergency blood requests, request tracking, and donor discovery. |
| **Blood Bank** | Blood inventory management, stock monitoring, and hospital request handling. |
| **Admin** | Hospital and blood bank management, verification, and administrative monitoring. |

 🤖 AI-Based Donor Matching

The application includes a rule-based AI matching and prioritization mechanism to recommend suitable donors for emergency blood requirements.

The matching process considers:

- Blood group compatibility
- Donor eligibility
- Donor availability
- Geographical proximity
- Donor ranking and priority

This approach helps hospitals identify suitable potential donors more efficiently. It is a rule-based mechanism, not a trained machine learning model.

 🏗️ System Architecture

The application follows a **client-server architecture**, with a Flutter mobile frontend communicating with a Java Spring Boot backend through REST APIs. MySQL is used for persistent data storage.

       FLUTTER MOBILE APPLICATION
                  |
               REST APIs
                  |
          SPRING BOOT BACKEND
                  |
       -----------------------
       |          |          |
    Security   Business   AI-Based
     & JWT     Services   Matching
       |          |          |
       -----------------------
                  |
              JPA / ORM
                  |
                MySQL


 🛠️ Technology Stack

| Layer | Technologies |
|---|---|
| **Frontend** | Flutter, Dart |
| **Backend** | Java 21, Spring Boot 3.5.15 |
| **Database** | MySQL 8 |
| **ORM** | Spring Data JPA, Hibernate |
| **Authentication** | Spring Security, JWT |
| **Password Security** | BCrypt |
| **Build Tool** | Maven |
| **Maps** | OpenStreetMap, Flutter Map |
| **Location Services** | Geolocator |
| **Email Notifications** | SMTP |
| **State Management** | Provider |

 🔐 Security

- JWT-based authentication.
- Role-based access control.
- Password hashing using BCrypt.
- Protected backend APIs.
- Environment-based configuration for sensitive credentials.

 ⚙️ Installation and Setup

 Prerequisites

- Java Development Kit (JDK 21)
- Maven
- MySQL Server 8
- Flutter SDK and Dart SDK
- Android Studio or Visual Studio Code
- Git

 Setup Instructions

| Step | Section | Instructions |
|---|---|---|
| 1 | Clone Repository | `git clone https://github.com/priyadharshinib2603/Unified-Blood-Donor-Application.git` |
| 2 | Navigate to Project | `cd Unified-Blood-Donor-Application` |
| 3 | Backend Setup | Navigate to `backend` and create a MySQL database. |
| 4 | Configure Backend | Refer to `src/main/resources/application-example.properties` and configure `DB_URL`, `DB_USERNAME`, `DB_PASSWORD`, `JWT_SECRET`, `MAIL_USERNAME`, and `MAIL_PASSWORD`. |
| 5 | Run Backend | Execute `mvn spring-boot:run` inside the backend directory. |
| 6 | Frontend Setup | Open another terminal and navigate to `frontend/smart_blood_flutter_new`. |
| 7 | Install Dependencies | Execute `flutter pub get`. |
| 8 | Run Application | Connect a device or start an emulator and execute `flutter run`. |

**Frontend API Configuration**

Before running the Flutter application, update the backend base URL in the API service files under `lib/core/api/` and the respective feature service folders to match your development environment.

- Android Emulator: Use the host machine's emulator-accessible address.
- Physical Android Device: Use your computer's local network IP address.
- Ensure the backend server is running and accessible from the device.

**Note:** Configure your own local credentials using environment variables. Never commit passwords, JWT secrets, or other sensitive configuration to the repository.

 🚀 Future Scope

- Cloud deployment and production hosting.
- Enhanced analytics and reporting.
- Further improvements to donor matching and prioritization.
- Additional monitoring and notification capabilities.

 👩‍💻 Developed By

**Priyadharshini B**
B.Sc. Computer Science  


GitHub: [@priyadharshinib2603](https://github.com/priyadharshinib2603)

*Unified Blood Donor Application — Connecting Donors, Hospitals, and Blood Banks to Support Timely Blood Availability.*
