# How to Run the E-Book Reader Application

## The Issue
The application cannot be compiled directly with `javac` because it requires **JavaFX modules** and **Maven dependencies** (like BCrypt for password hashing) that are not part of the standard Java library.

## Solution: Install Maven

### Step 1: Download and Install Maven

1. **Download Maven:**
   - Go to: https://maven.apache.org/download.cgi
   - Download the "Binary zip archive" (e.g., `apache-maven-3.9.6-bin.zip`)

2. **Install Maven:**
   - Extract the zip file to a folder like `C:\Program Files\Apache\maven`
   - Add Maven to your PATH:
     - Open System Properties → Environment Variables
     - Add `C:\Program Files\Apache\maven\bin` to your PATH
     - Or add `C:\Program Files\Apache\maven\bin` to your PATH variable

3. **Verify Installation:**
   ```cmd
   mvn -version
   ```

### Step 2: Setup Database

1. **Install MySQL** (if not already installed):
   - Download from: https://dev.mysql.com/downloads/mysql/
   - Install and start MySQL service

2. **Create Database:**
   ```sql
   mysql -u root -p
   CREATE DATABASE ebook_reader;
   USE ebook_reader;
   source database/schema.sql;
   ```

3. **Configure Database Connection:**
   - Edit `src/main/resources/config.properties`
   - Update database credentials:
   ```properties
   db.url=jdbc:mysql://localhost:3306/ebook_reader
   db.username=root
   db.password=your_mysql_password
   ```

### Step 3: Run the Application

Once Maven is installed, simply run:

```cmd
mvn javafx:run
```

This will:
- Download all required dependencies (JavaFX, BCrypt, MySQL connector, etc.)
- Compile the application
- Launch the JavaFX application

## Alternative: Manual JavaFX Setup

If you prefer not to use Maven, you can:

1. **Download JavaFX SDK:**
   - Go to: https://openjfx.io/
   - Download JavaFX 21 for your platform

2. **Extract JavaFX:**
   - Extract to a folder like `C:\javafx\javafx-21`

3. **Run with JavaFX modules:**
   ```cmd
   java --module-path "C:\javafx\javafx-21\lib" --add-modules javafx.controls,javafx.fxml -cp "target/classes;src/main/resources" com.ebookreader.Main
   ```

## Quick Start (Recommended)

1. **Install Maven** (see Step 1 above)
2. **Setup MySQL** (see Step 2 above)
3. **Run the application:**
   ```cmd
   mvn javafx:run
   ```

## What You'll See

Once running, you'll see:
1. **Login Screen** - Create an account or use sample credentials:
   - Email: `john@example.com`
   - Password: `password123`
2. **Library View** - Add books and manage your collection
3. **Reader View** - Read books with bookmarks and notes
4. **Notes View** - Manage all your bookmarks and notes

## Sample Books

The application includes sample books in the `books/` folder:
- `sample_book.txt` - The Great Gatsby
- `pride_and_prejudice.txt` - Pride and Prejudice

## Troubleshooting

### "Maven not found"
- Ensure Maven is installed and in your PATH
- Restart your command prompt after adding Maven to PATH

### "Database connection failed"
- Ensure MySQL is running
- Check database credentials in `config.properties`
- Verify the database exists

### "JavaFX modules not found"
- Use `mvn javafx:run` instead of direct Java compilation
- Or install JavaFX SDK separately

### "Port already in use"
- Change the database port in `config.properties`
- Or stop other MySQL instances

## Why Maven is Required

This application uses several external libraries:
- **JavaFX 21** - For the user interface
- **MySQL Connector** - For database connectivity
- **HikariCP** - For connection pooling
- **BCrypt** - For password hashing
- **EPUBlib** - For EPUB file support

Maven automatically downloads and manages these dependencies, making it much easier than manual setup.

## Next Steps

After successful setup:
1. **Add your own books** - Import .txt or .epub files
2. **Create bookmarks** - Save your reading positions
3. **Add notes** - Take personal notes while reading
4. **Explore features** - Search, themes, and more!

The application is fully functional and ready to use once Maven is installed and the database is set up.
