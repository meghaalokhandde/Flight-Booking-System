# Flight Booking System

Simple Java Servlet + JSP + MySQL flight booking web application targeting **Java 17** and **Apache Tomcat 9**.

## Included Features
- **Admin Login & Role Protection**: Admin dashboard, add/update/delete flights, view all bookings, and inspect all transactions.
- **Customer Login & Signup**: Self-service registration, login, logout, and session-protected pages.
- **Search Flights**: Filter by departure city, destination city, and date.
- **Book a Ticket**: Choose flight, passenger name, seat count, and payment method. Runs inside a MySQL transaction that decrements available seats and records a `PAYMENT` transaction.
- **Cancel Ticket**: Customers (or admin) can cancel confirmed tickets. Atomically restores seats and records a `REFUND` transaction.
- **Transactions**: Full history of `PAYMENT` and `REFUND` records with unique reference numbers (`PAY-...`, `REF-...`).
- **Delete Flight**: Available from both `Manage Flights` and the inline `Delete` button on `All Flights` / `Search`. Existing booking/transaction history is preserved (`flight_label` snapshot, `fid` set to `NULL`).

## Demo Accounts (after importing `sql/schema.sql`)
- **Admin:** `admin@flight.com` / `admin123`
- **Customer:** `user@flight.com` / `user123`

## Setup Instructions
1. **Create the MySQL database:**
   ```bash
   mysql -u root -p < sql/schema.sql
   ```
   By default `DBConnection.java` connects to `jdbc:mysql://localhost:3306/flight` with user `root` and password `root`.
   You can override with environment variables `DB_URL`, `DB_USER`, and `DB_PASS`.

2. **Build the WAR with Maven:**
   ```bash
   mvn clean package
   ```
   This produces `target/flightbookingsystem.war` (with `mysql-connector-j` bundled inside `WEB-INF/lib/`).

3. **Deploy to Apache Tomcat 9:**
   Copy `target/flightbookingsystem.war` into Tomcat's `webapps/` folder and start Tomcat, then open:
   `http://localhost:8080/flightbookingsystem/`

   *(If opening in Eclipse without Maven, add `mysql-connector-j-8.4.0.jar` into `src/main/webapp/WEB-INF/lib/` and run on Apache Tomcat v9.0.)*
