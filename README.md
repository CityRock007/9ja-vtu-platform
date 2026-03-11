# VTU-Nexus: Automated Airtime & Data Vending System

A robust Virtual Top-Up (VTU) platform featuring a PHP backend API for automated vending and a Flutter mobile interface for end-users.

## 🌟 Key Features
* **Wallet System:** Real-time balance management and transaction logging.
* **API Switching:** Modular backend designed to integrate with multiple VTU providers.
* **Network Validation:** Phone number and network selection verification.
* **Modern UI:** Responsive Flutter design for airtime and data purchases.

## 📂 Project Structure
* `/backend`: Vending logic, API provider integration, and SQL schema.
* `/mobile_app`: Flutter source code (Services, Screens, and Models).

## 🛠️ Setup Instructions
1. Import `backend/vtu_database.sql` into your database.
2. Configure your VTU Provider API Key in `backend/vend_airtime.php`.
3. Update the API `baseUrl` in the Flutter service layer.
4. Run `flutter run` to launch the mobile application.
