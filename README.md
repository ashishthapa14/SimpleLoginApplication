# Login Application

This is a simple Java web application that demonstrates a basic login functionality.

## Technologies Used

*   Java
*   JSP (JavaServer Pages)
*   Servlets
*   Maven
*   Bootstrap
*   MySQL

## How to Build and Run

1.  **Prerequisites:**
    *   Java Development Kit (JDK) 8 or higher
    *   Apache Maven
    *   MySQL database

2.  **Database Setup:**
    *   Create a database named `java_login`.
    *   Create a table named `users` with the following schema:
        ```sql
        CREATE TABLE users (
          id INT AUTO_INCREMENT PRIMARY KEY,
          username VARCHAR(50) NOT NULL,
          password VARCHAR(50) NOT NULL
        );
        ```
    *   Insert a sample user into the `users` table:
        ```sql
        INSERT INTO users (username, password) VALUES ('admin', 'password');
        ```

3.  **Build the project:**
    ```bash
    mvn clean install
    ```

4.  **Run the application:**
    ```bash
    mvn tomcat7:run
    ```

5.  **Access the application:**
    Open your web browser and navigate to `http://localhost:8080/Login`
