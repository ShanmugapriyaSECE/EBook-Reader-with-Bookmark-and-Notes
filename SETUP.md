# E-Book Reader - Setup Guide

## Prerequisites

Before running the E-Book Reader application, you need to install the following:

### 1. Java Development Kit (JDK) 17 or higher
- Download from: https://adoptium.net/ or https://www.oracle.com/java/technologies/downloads/
- Verify installation: `java -version`

### 2. Maven (Recommended)
- Download from: https://maven.apache.org/download.cgi
- Extract and add to PATH
- Verify installation: `mvn -version`

### 3. MySQL Database
- Download from: https://dev.mysql.com/downloads/mysql/
- Install and start the MySQL service
- Create a database user (or use root)

## Quick Setup

### Option 1: Using Maven (Recommended)

1. **Setup Database:**
   ```sql
   mysql -u root -p
   source database/schema.sql
   ```

2. **Configure Database Connection:**
   Edit `src/main/resources/config.properties`:
   ```properties
   db.url=jdbc:mysql://localhost:3306/ebook_reader
   db.username=root
   db.password=your_password
   ```

3. **Run the Application:**
   ```bash
   mvn javafx:run
   ```

### Option 2: Using Java Directly

1. **Setup Database** (same as above)

2. **Configure Database Connection** (same as above)

3. **Compile and Run:**
   ```bash
   # Compile
   javac -cp "src/main/java" -d "target/classes" src/main/java/com/ebookreader/*.java src/main/java/com/ebookreader/controller/*.java src/main/java/com/ebookreader/model/*.java src/main/java/com/ebookreader/dao/*.java src/main/java/com/ebookreader/service/*.java src/main/java/com/ebookreader/util/*.java
   
   # Run (may have module issues)
   java -cp "target/classes;src/main/resources" com.ebookreader.Main
   ```

### Option 3: Using the Provided Scripts

**Windows:**
```cmd
run.bat
```

**PowerShell:**
```powershell
.\run.ps1
```

## Troubleshooting

### Common Issues

1. **"Maven not found"**
   - Install Maven and add it to your PATH
   - Or use the Java direct compilation method

2. **"JavaFX modules not found"**
   - Use Maven: `mvn javafx:run`
   - Or install JavaFX separately

3. **"Database connection failed"**
   - Ensure MySQL is running
   - Check database credentials in config.properties
   - Verify the database exists

4. **"Compilation errors"**
   - Ensure you're using JDK 17 or higher
   - Check that all dependencies are available

### Database Setup Details

1. **Start MySQL:**
   ```bash
   # Windows
   net start mysql
   
   # Linux/Mac
   sudo systemctl start mysql
   ```

2. **Create Database:**
   ```sql
   mysql -u root -p
   CREATE DATABASE ebook_reader;
   USE ebook_reader;
   source database/schema.sql;
   ```

3. **Verify Tables:**
   ```sql
   SHOW TABLES;
   SELECT * FROM users;
   ```

## Running the Application

Once everything is set up:

1. **Start the application** using one of the methods above
2. **Create an account** or use the sample account:
   - Email: john@example.com
   - Password: password123
3. **Add books** by clicking "Add Book" and selecting .txt or .epub files
4. **Start reading** by clicking on any book in your library

## Sample Data

The application comes with:
- Sample users (john@example.com, jane@example.com)
- Sample books in the `books/` folder
- Pre-configured database schema

## Features to Try

- **User Registration/Login**
- **Add Books** (.txt and .epub files)
- **Reading Interface** with pagination
- **Bookmarks** - save your reading position
- **Notes** - add personal notes to pages
- **Search** - find text within books
- **Themes** - switch between light and dark modes
- **Library Management** - organize your book collection

## Support

If you encounter issues:
1. Check this troubleshooting guide
2. Verify all prerequisites are installed
3. Check the console output for error messages
4. Ensure database is running and accessible

## Next Steps

After successful setup:
1. Import your own e-books
2. Create bookmarks and notes
3. Explore the search functionality
4. Try different themes
5. Customize settings in config.properties
