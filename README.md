# Movie Ticketing System Documentation

## Team Members:
1.Sharmeen Momin (smomin@ncsu.edu)

2.Udita Raychaudhury (uraycha@ncsu.edu)

3.Niharika Maruvanahalli Suresh (nmaruva@ncsu.edu)

## Hosted Site:  
Movie Ticketing System - [[Link to your hosted website]
](http://152.7.177.50:8080/)
---

### Introduction
Welcome to the Movie Ticketing System documentation! This system is designed for multiplex chains, allowing users to browse available movies, purchase tickets, and view showtimes, while also providing admin functionalities to manage users, movies, shows, and tickets.

---

### System Overview
The Movie Ticketing System is a web application that simplifies the process of browsing movies and purchasing tickets. Below is an overview of the key components of the system:

---

### **User Roles**
- **Admin:** The admin has full control over the system and can perform CRUD operations on movies, shows, users, and tickets.
- Admin login details:
  
        email id: admin@example.com
        password: SecurePass123

- **User:** Users can browse available movies, view their booking history, and purchase tickets for available shows.

---

### **Core Features**

#### **Admin Functions:**
- **Login:** Admin logs in using their username (email) and password.
- **Profile Management:** Admin can edit their profile but cannot change ID, username, or password.
- **Movie Management:** Admin can create, view, edit, or delete movies.
- **Show Management:** Admin can create, view, edit, or delete shows for each movie.
- **User Management:** Admin can create, view, edit, and delete user accounts.
- **Ticket Management:** Admin can view, create, edit, and delete tickets.
- **View All Users:** Admin can view all registered users on the platform.
- **View All Bookings:** Admin can list all tickets booked by users.

#### **User Functions:**
- **User Registration and Login:** Users can sign up and log in to the system securely.
- **Profile Management:** Users can edit their profiles, but they cannot update their ID.
- **Browse Movies:** Users can see a list of available movies with their details (title, genre, rating, etc.).
- **View Shows:** Users can view available shows for a selected movie, including showtimes and seat availability.
- **Ticket Purchase:** Users can book tickets for available shows.
- **Booking History:** Users can view their past bookings and cancel them.
- **Cancel Tickets:** Users can cancel a ticket, adjusting seat availability accordingly.

---

### **Movie**
The Movie component stores information about movies in the system, such as:
- **ID**
- **Title**
- **Genre**
- **Duration (minutes)**
- **Language**
- **Rating (G, PG, R, etc.)**
- **Release Date**

---

### **Show**
Each movie will have multiple showings (shows), and users can choose a show to book tickets for:
- **Show ID**
- **Movie ID**
- **Date**
- **Time**
- **Seats Available**
- **Ticket Price**

---

### **Ticket**
Tickets represent bookings for shows and contain details of the purchase:
- **Ticket ID**
- **User ID**
- **Show ID**
- **Confirmation Number**
- **Status** (Booked/Cancelled)

---

### **General Requirements**
- **User Page:** The home page allows users to:
    - View and edit their profiles.
    - Browse available movies and view detailed show information.
    - Purchase tickets for available movies.
    - View booking history and cancel tickets if needed.
  
- **Admin Page:** The admin home page allows the admin to:
    - Edit their profile.
    - View and manage users, movies, shows, and tickets.
  
- **Booking Process:** The ticket purchase page allows users to:
    - Select a movie.
    - Choose a show.
    - View available seats.
    - Proceed with the booking by providing necessary information (e.g., credit card details).
    - Display total charges before completing the transaction.

- **Seat Availability:** After booking or canceling a ticket, the seat count for a show is updated accordingly.

- **Validations:** The system ensures that all fields have valid values (e.g., valid email format, price cannot be negative).

---

### **Bonus Features**
**Extra Credit Options (5 points each):**
- **Search Function for Admin:** Implement a search function to find users who booked tickets for a particular movie. Display the show details they booked.
- **Multiple Screens per Movie:** Implement the ability to have multiple screens for a movie. Each screen can host multiple showings for that movie.

---
