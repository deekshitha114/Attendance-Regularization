# Student Attendance Regularization System

A Java EE web application for a **Student Attendance Regularization System** built using **Struts 2**, **MongoDB**, and **Maven**. Run locally using the **Jetty** servlet container.

## Features
- **CRUD Operations**: Add, view, edit, update, and delete attendance regularization requests.
- **Auto-Approval Business Logic Engine**:
  - **Approval Status**:
    - `Approved` if Proof is **Yes** and Reason is **Medical**, **College Event**, or **Technical Event**.
    - `Rejected` if Proof is **No**.
    - `Pending` for any other case.
  - **Attendance Status**:
    - `Regularized` if Approval is **Approved**.
    - `Not Regularized` if Approval is **Rejected**.
    - `Under Review` if Approval is **Pending**.
- **Interactive Dashboard**:
  - Live aggregate statistics (Total, Approved, Rejected, Pending, Regularized, Not Regularized, Under Review).
  - Subject-wise, Department-wise, Reason-wise, and Proof-wise breakdown bars.
  - Comprehensive Department Summary Table.
- **UI Theme**: Premium light-mode glassmorphism theme styled with curated slate typography and smooth gradients.

---

## Tech Stack
- **Framework**: Struts 2 (v6.x)
- **Database**: MongoDB (Local instance at `mongodb://localhost:27017`)
- **Server**: Jetty (v9.x)
- **Build Tool**: Maven

---

## How to Run

### Prerequisites
1. **Java JDK 17** (or higher) installed.
2. **MongoDB** installed and running on port `27017`.

### Execution Steps
1. Clone this repository:
   ```bash
   git clone https://github.com/deekshitha114/Attendance-Regularization.git
   cd Attendance-Regularization
   ```
2. Run the application using Maven and the Jetty plugin:
   ```bash
   mvn jetty:run
   ```
3. Open your browser and navigate to:
   ```
   http://localhost:8080/
   ```

### View Data in MongoDB Compass
You can connect your **MongoDB Compass** instance directly to the database:
- **Connection URI**: `mongodb://localhost:27017/student_attendance`
- **Database**: `student_attendance`
- **Collection**: `regularization_requests`
