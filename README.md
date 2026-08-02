# 🫀 Organ Donation Management System

A web-based **Organ Donation Management System** developed using **ASP.NET Web Forms**, **VB.NET**, and **SQL Server LocalDB**. The system helps manage organ donors, patients, and organ donation requests through an easy-to-use web interface.

---

## 📌 Project Overview

The Organ Donation Management System is designed to simplify the process of managing organ donors and patients. It provides separate modules for donor registration, patient registration, and administrative management.

This project was developed as an academic project to demonstrate full-stack web development using Microsoft's ASP.NET Web Forms framework.

---

## ✨ Features

- 👤 Donor Registration
- 🏥 Patient Registration
- 🔑 Admin Login
- 📋 Manage Donor Records
- 📋 Manage Patient Records
- 💾 SQL Server Database Integration
- 📱 Responsive User Interface
- ✅ Form Validation
- 📊 CRUD Operations
- 🔍 Organ & Blood Group Management

---

## 🛠 Technologies Used

### Frontend
- HTML5
- CSS3
- Bootstrap
- JavaScript

### Backend
- ASP.NET Web Forms
- VB.NET

### Database
- SQL Server LocalDB (.mdf)

### Development Tools
- Visual Studio
- SQL Server Management Studio (SSMS)
- Git
- GitHub

---

## 📂 Project Structure

```
Organ-Donation-Management-System
│
├── App_Data/
├── App_Code/
├── css/
├── js/
├── img/
├── fonts/
├── donor.aspx
├── donor.aspx.vb
├── patient.aspx
├── patient.aspx.vb
├── admin.aspx
├── login_admin.aspx
├── home.master
├── Web.config
└── README.md
```

---

## 🗄 Database

Database used:

```
A071.mdf
```

SQL Server LocalDB is used for storing:

- Donor Details
- Patient Details
- Admin Details

---

## 🚀 Installation

### Clone Repository

```bash
git clone https://github.com/sahilbrahmbhatt7/Organ-Donation-Management-System.git
```

### Open Project

- Open Visual Studio
- Click **Open Website**
- Select the project folder

### Configure Database

- Place the database (.mdf) inside the **App_Data** folder.
- Verify the connection string in **Web.config**.

Example:

```xml
<connectionStrings>
<add name="ConString"
connectionString="Data Source=(LocalDB)\MSSQLLocalDB;
AttachDbFilename=|DataDirectory|\A071.mdf;
Integrated Security=True"
providerName="System.Data.SqlClient"/>
</connectionStrings>
```

### Run

Press

```
Ctrl + F5
```

or

```
Start Without Debugging
```

---

## 📸 Screenshots

Add screenshots here.

### Home Page

```
images/home.png
```

### Donor Registration

```
images/donor.png
```

### Patient Registration

```
images/patient.png
```

### Admin Dashboard

```
images/admin.png
```

---

## 🎯 Future Enhancements

- Email Notifications
- OTP Verification
- Organ Availability Tracking
- Search & Filter
- Dashboard Analytics
- Authentication & Authorization
- Cloud Database
- Deployment on IIS / Azure

---

## 👨‍💻 Author

**Brahmbhatt Sahil**

GitHub

https://github.com/sahilbrahmbhatt7

---

## 📄 License

This project is developed for educational and learning purposes.

---

## ⭐ Support

If you found this project useful, please consider giving it a ⭐ on GitHub.

```
⭐ Star this repository if you like it!
```
