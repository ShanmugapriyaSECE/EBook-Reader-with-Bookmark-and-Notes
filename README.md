# E-Book Reader Application

A modern, feature-rich E-Book Reader application built with Java 17+ and JavaFX 21, featuring a MySQL backend for data synchronization.

## 🚀 Features

### Core Features
- **User Management**: Secure user registration and login with password hashing
- **E-Book Management**: Load and display .txt and .epub books with pagination
- **Bookmarks**: Add, manage, and navigate bookmarks for each book
- **Notes**: Create, edit, and organize personal notes linked to specific pages
- **Database Sync**: All data synchronized with MySQL database
- **Search**: Full-text search within books with highlighting
- **Modern UI**: Clean JavaFX interface with light/dark theme support

### User Interface
- **Login Screen**: Secure authentication with registration
- **Library View**: Book collection with search and filtering
- **Reader View**: Paginated reading with bookmarks and notes panel
- **Notes Management**: Dedicated view for managing all notes and bookmarks
- **Responsive Design**: Modern, intuitive interface with smooth navigation

### Technical Features
- **Connection Pooling**: HikariCP for efficient database connections
- **Password Security**: BCrypt hashing for secure password storage
- **Error Handling**: Comprehensive error handling and user feedback
- **Async Operations**: Background processing for smooth UI experience
- **Configuration**: Flexible configuration via properties file

## 📋 Prerequisites

- **Java 17 or higher**
- **MySQL 8.0 or higher**
- **Maven 3.6 or higher**
- **Git** (for cloning the repository)

## 🛠️ Installation

### 1. Clone the Repository
```bash
git clone <repository-url>
cd EBook-Reader
```

### 2. Database Setup
1. Start your MySQL server
2. Create the database and tables:
```sql
mysql -u root -p < database/schema.sql
```

### 3. Configuration
1. Update `src/main/resources/config.properties` with your database settings:
```properties
db.url=jdbc:mysql://localhost:3306/ebook_reader
db.username=your_username
db.password=your_password
```

### 4. Build and Run
```bash
# Build the project
mvn clean compile

# Run the application
mvn javafx:run

# Or create a JAR file
mvn clean package
java -jar target/ebook-reader-1.0.0.jar
```

## 🗃️ Database Schema

The application uses the following MySQL tables:

- **users**: User accounts and authentication
- **books**: E-book metadata and file information
- **reading_progress**: User reading progress tracking
- **bookmarks**: User bookmarks for each book
- **notes**: User notes linked to specific pages
- **user_settings**: User preferences and settings

## 🎯 Usage

### Getting Started
1. **Launch the application** - The login screen will appear
2. **Create an account** - Click "Sign up" to register a new user
3. **Sign in** - Use your credentials to access the library
4. **Add books** - Click "Add Book" to import .txt or .epub files
5. **Start reading** - Click on any book to open the reader

### Reading Features
- **Navigation**: Use Previous/Next buttons or enter page numbers
- **Bookmarks**: Click the bookmark button to save your current position
- **Notes**: Click the note button to add personal notes
- **Search**: Use the search button to find text within the book
- **Font Size**: Adjust reading font size with the slider

### Library Management
- **Search**: Use the search bar to find books by title or author
- **Filter**: Filter books by file type (TXT, EPUB, or All)
- **View Toggle**: Switch between grid and list view
- **Theme**: Toggle between light and dark themes

### Notes & Bookmarks
- **View All**: Access all your notes and bookmarks
- **Search**: Find specific notes or bookmarks
- **Navigate**: Double-click to jump to the referenced page
- **Manage**: Add, edit, or delete notes and bookmarks

## 🏗️ Project Structure

```
EBook-Reader/
├── src/main/java/com/ebookreader/
│   ├── Main.java                          # Application entry point
│   ├── controller/                        # JavaFX controllers
│   │   ├── LoginController.java
│   │   ├── LibraryController.java
│   │   ├── ReaderController.java
│   │   └── NotesController.java
│   ├── model/                            # Data models
│   │   ├── User.java
│   │   ├── Book.java
│   │   ├── Bookmark.java
│   │   └── Note.java
│   ├── dao/                              # Data Access Objects
│   │   ├── UserDAO.java
│   │   ├── BookDAO.java
│   │   ├── BookmarkDAO.java
│   │   └── NoteDAO.java
│   ├── service/                          # Business logic services
│   │   ├── UserService.java
│   │   ├── BookService.java
│   │   └── SyncService.java
│   └── util/                             # Utility classes
│       ├── DBConnection.java
│       ├── PasswordUtils.java
│       └── AlertUtils.java
├── src/main/resources/
│   ├── fxml/                             # JavaFX FXML files
│   │   ├── login.fxml
│   │   ├── library.fxml
│   │   ├── reader.fxml
│   │   └── notes.fxml
│   ├── css/                              # Stylesheets
│   │   ├── style.css
│   │   └── dark-theme.css
│   └── config.properties                 # Configuration file
├── database/
│   └── schema.sql                        # Database schema
├── pom.xml                               # Maven configuration
└── README.md                             # This file
```

## ⚙️ Configuration

The application can be configured via `src/main/resources/config.properties`:

### Database Settings
```properties
db.url=jdbc:mysql://localhost:3306/ebook_reader
db.username=root
db.password=
```

### Application Settings
```properties
app.theme=light
app.font.size=14
app.characters.per.page=2000
```

### Security Settings
```properties
security.password.hashing=true
security.password.algorithm=BCrypt
security.password.bcrypt.rounds=12
```

## 🔧 Development

### Building from Source
```bash
# Clone the repository
git clone <repository-url>
cd EBook-Reader

# Build the project
mvn clean compile

# Run tests
mvn test

# Package the application
mvn clean package
```

### Running in Development Mode
```bash
# Run with Maven
mvn javafx:run

# Or run the Main class directly
mvn exec:java -Dexec.mainClass="com.ebookreader.Main"
```

### Code Style
- Follow Java naming conventions
- Use meaningful variable and method names
- Add Javadoc comments for public methods
- Keep methods focused and single-purpose

## 🐛 Troubleshooting

### Common Issues

**Database Connection Error**
- Ensure MySQL server is running
- Check database credentials in config.properties
- Verify the database 'ebook_reader' exists

**JavaFX Runtime Error**
- Ensure Java 17+ is installed
- Check that JavaFX modules are available
- Try running with: `mvn javafx:run`

**File Loading Error**
- Check file permissions
- Ensure file is not corrupted
- Verify file format is supported (.txt or .epub)

**Memory Issues**
- Increase JVM heap size: `-Xmx2g`
- Close other applications
- Check available system memory

### Logs
Application logs are written to `logs/ebook-reader.log` by default. Check this file for detailed error information.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Make your changes
4. Add tests for new functionality
5. Commit your changes: `git commit -m "Add feature"`
6. Push to the branch: `git push origin feature-name`
7. Submit a pull request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- JavaFX team for the excellent UI framework
- MySQL team for the robust database system
- HikariCP for efficient connection pooling
- BCrypt for secure password hashing
- All contributors and testers

## 📞 Support

For support, please:
1. Check the troubleshooting section above
2. Search existing issues on GitHub
3. Create a new issue with detailed information
4. Contact the development team

## 🔮 Future Enhancements

- PDF support using PDFBox
- Cloud synchronization
- Mobile companion app
- Advanced search with filters
- Reading statistics and analytics
- Social features (sharing, reviews)
- Plugin system for extensions
- Offline mode with local storage
- Multi-language support
- Accessibility improvements

---

**Version**: 1.0.0  
**Last Updated**: December 2024  
**Java Version**: 17+  
**JavaFX Version**: 21
