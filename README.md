## Quick Start

1. Install [Java 21+](https://adoptium.net/), [Node.js 18+](https://nodejs.org/), and [MySQL 8+](https://dev.mysql.com/downloads/).
2. Clone this repo: `git clone https://github.com/ombade628/Wallet-Banking-System.git`
3. Copy `.env.example` to `.env` and fill in your MySQL password & username.
4. Double-click `run-all.bat` if windows.
5. The browser opens automatically at `http://localhost:3000`.

**Login:** `badeom628@javabank.com` / `password`


# JavaBank - Full Stack Banking System

## Prerequisites
- Java 21+
- Node.js 18+
- MySQL 8.0+ (running locally)
- Maven (or use the included `mvnw` wrapper)





### 1. Clone the repo
git clone https://github.com/ombade628/Wallet-Banking-System.git
cd Wallet-Banking-System

### 2. Configure the database
Create a `.env` file in the root folder (copy from `.env.example`):


### 3. Install frontend dependencies
cd javabank-frontend
npm install
cd ..

### 4. Run the app
Double-click `run-all.bat` (Windows) — it starts both backend and frontend automatically.

### Default login
- Email: badeom628@javabank.com
- Password: password

### API
- Backend: http://localhost:8080
- Frontend: http://localhost:3000
- Health check: http://localhost:8080/actuator/health