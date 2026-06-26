# 📚 Smart Library Management System

A **Smart Library Management System** developed using **Java, JSP, Hibernate, MySQL, HTML, CSS, and Bootstrap**. This application automates library operations by providing an efficient platform to manage books, members, issue/return transactions, and fine calculations through a user-friendly web interface.

---

## 🚀 Features

- 🔐 Admin Login Authentication
- 📖 Book Management (Add, Update, Delete, Search)
- 👤 Member Management
- 📚 Book Issue & Return
- 💰 Automatic Fine Calculation
- 🔍 Search Books by Title, Author, or ISBN
- 📊 Dashboard with Library Statistics
- 📦 Book Availability Tracking
- 📱 Responsive User Interface
- 🗄️ MySQL Database Integration

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| Java | Backend Development |
| JSP | Dynamic Web Pages |
| Hibernate | ORM Framework |
| MySQL | Database |
| HTML5 | Structure |
| CSS3 | Styling |
| Bootstrap | Responsive UI |
| Apache Tomcat | Web Server |
| Maven | Dependency Management |

---

## 📂 Project Structure

```
Smart-Library-Management-System/
│
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   ├── controller/
│   │   │   ├── dao/
│   │   │   ├── entity/
│   │   │   ├── service/
│   │   │   └── util/
│   │   │
│   │   ├── resources/
│   │   │   └── hibernate.cfg.xml
│   │   │
│   │   └── webapp/
│   │       ├── css/
│   │       ├── js/
│   │       ├── images/
│   │       ├── WEB-INF/
│   │       └── *.jsp
│
├── database/
│   └── library_management.sql
│
├── pom.xml
└── README.md
```

---

## ⚙️ Installation

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/your-username/smart-library-management-system.git
```

### 2️⃣ Import Project

- Open **Eclipse** or **Spring Tool Suite (STS)**
- Import as **Existing Maven Project**

### 3️⃣ Configure MySQL

Create a database:

```sql
CREATE DATABASE library_management;
```

Import the SQL file from the `database` folder.

---

### 4️⃣ Configure Hibernate

Update your `hibernate.cfg.xml` file:

```xml
<property name="hibernate.connection.url">
jdbc:mysql://localhost:3306/library_management
</property>

<property name="hibernate.connection.username">
root
</property>

<property name="hibernate.connection.password">
your_password
</property>
```

---

### 5️⃣ Run the Project

- Deploy on **Apache Tomcat**
- Open:

```
http://localhost:8080/SmartLibraryManagementSystem/
```

---

## 📸 Screenshots

> Add screenshots of the following pages:

- Login Page
- Dashboard
- Book Management
- Member Management
- Issue Book
- Return Book
- Fine Management

Example:

```
screenshots/
├── login.png
├── dashboard.png
├── books.png
├── issue-book.png
├── return-book.png
```

---

## 🗄️ Database Tables

- Admin
- Books
- Members
- Issue_Book
- Return_Book
- Fine

---

## 🔑 Default Admin Login

```
Username: admin
Password: admin123
```

> Change the default credentials before deploying to production.

---

## 🎯 Future Enhancements

- QR Code Based Book Issue
- Barcode Scanner Integration
- Email Notifications
- Student Login Portal
- Book Reservation System
- PDF Report Generation
- Role-Based Authentication
- REST API Integration

---

## 🤝 Contributing

Contributions are welcome!

1. Fork the repository
2. Create your feature branch

```bash
git checkout -b feature-name
```

3. Commit your changes

```bash
git commit -m "Added new feature"
```

4. Push to GitHub

```bash
git push origin feature-name
```

5. Open a Pull Request

---

## 📜 License

This project is licensed under the **MIT License**.

---

## 👨‍💻 Author

**Aditya Bhagwan Chavan**

- 🎓 B.Tech Computer Science Engineering (AI & Analytics)
- 🏫 MIT ADT University, Pune

### GitHub

https://github.com/Chavan0705

### LinkedIn

https://www.linkedin.com/in/aditya-chavan-25075a292

---

⭐ If you found this project helpful, please consider giving it a **Star** on GitHub!
