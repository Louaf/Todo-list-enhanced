# Todo List Application ✅

> A full-stack todo list application with JWT authentication, built with Node.js, Express.js, Prisma, and PostgreSQL, fully containerized with Docker.

## 📖 About the Project

This is a secure, Dockerized todo management application that allows users to create accounts, authenticate, and manage their personal task lists. The project demonstrates modern backend development practices including containerization, database ORM usage, and JWT-based authentication.

Users can register, log in, and perform CRUD operations on their own todos in an isolated, secure environment.

## 🛠️ Tech Stack

- **Runtime:** Node.js
- **Framework:** Express.js
- **Database:** PostgreSQL
- **ORM:** Prisma
- **Authentication:** JWT (JSON Web Tokens) + bcrypt
- **Containerization:** Docker & Docker Compose
- **Security:** bcrypt password hashing, JWT authentication middleware

## ✨ Features

### Authentication & Authorization

- **User Registration:** Secure signup with bcrypt-encrypted passwords
- **Login System:** JWT-based authentication for secure session management
- **Protected Routes:** Middleware ensures only authenticated users can access their todos
- **User Isolation:** Each user can only view and manage their own tasks

### Todo Management

- **Create Todos:** Add new tasks to your personal list
- **Read Todos:** View all your tasks
- **Update Todos:** Modify existing tasks
- **Delete Todos:** Remove completed or unwanted tasks
- **User-Specific Data:** All CRUD operations are scoped to the authenticated user

### Frontend

- **Single-Page Interface:** Clean HTML interface for registration, login, and todo management
- **Real-time Updates:** Dynamic interaction with the backend API
- **Token Management:** Automatic JWT handling for authenticated requests

## 🚀 Getting Started

Follow these steps to run the project locally on your machine.

### 1. Prerequisites

Make sure you have **Docker Desktop** installed on your system.

```bash
docker --version
```

### 2. Clone the Repository

```bash
git clone https://github.com/your-username/todo-app.git
cd todo-app
```

### 3. Install Dependencies

```bash
npm install
```

### 4. Configuration (.env)

**⚠️ Important:** You need to create a `.env` file in the root directory to store your environment variables.

Create a file named `.env` in the root directory and add the following:

```env
DATABASE_URL="postgresql://postgres:postgres@postgres-db:5432/todoapp?schema=public"
JWT_SECRET=your-super-secret-jwt-key-minimum-32-characters-long
PORT=5003
```

**Security Note:**

- Never commit `.env` to Git (it's already in `.gitignore`)
- Use a strong, random JWT_SECRET (at least 32 characters)
- The `DATABASE_URL` uses Docker service names (postgres-db) for container networking

### 5. Generate the Prisma Client

```bash
npx prisma generate
```

### 6. Build Docker Images

```bash
docker compose build
```

### 7. Create and Apply Database Migrations

```bash
docker compose run app npx prisma migrate dev --name init
```

If you need to apply migrations later:

```bash
docker compose run app npx prisma migrate deploy
```

### 8. Start the Application

```bash
docker compose up
```

Or run in detached mode (background):

```bash
docker compose up -d
```

### 9. Access the App

Open `http://localhost:5003` in your browser to access the frontend interface.

You should now be able to:

- Register a new account
- Log in with your credentials
- Create, view, update, and delete your todos

### 10. Additional Docker Commands

**Access PostgreSQL database directly:**

```bash
docker exec -it postgres-db psql -U postgres -d todoapp
```

**Stop containers:**

```bash
docker compose down
```

**Remove all Docker containers and free up space:**

```bash
docker system prune
```

## 📚 API Documentation

You can test the API using the included `todo-app.rest` file with the **REST Client** extension for VS Code, or use tools like **Postman** or **Insomnia**.

### Base URL

```
http://localhost:5003/api
```

### Authentication Endpoints

| Method | Endpoint         | Description                 | Auth Required |
| ------ | ---------------- | --------------------------- | ------------- |
| POST   | `/auth/register` | Register a new user         | No            |
| POST   | `/auth/login`    | Login and receive JWT token | No            |

**Example Registration Request:**

```json
POST /api/auth/register
Content-Type: application/json

{
  "username": "john_doe",
  "email": "john@example.com",
  "password": "securePassword123"
}
```

**Example Login Request:**

```json
POST /api/auth/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "securePassword123"
}
```

### Todo Endpoints (Protected)

All todo endpoints require a valid JWT token in the Authorization header:

```
Authorization: Bearer <your_jwt_token>
```

| Method | Endpoint     | Description                    | Auth Required |
| ------ | ------------ | ------------------------------ | ------------- |
| GET    | `/todos`     | Get all todos for current user | Yes           |
| POST   | `/todos`     | Create a new todo              | Yes           |
| GET    | `/todos/:id` | Get a specific todo            | Yes           |
| PUT    | `/todos/:id` | Update a todo                  | Yes           |
| DELETE | `/todos/:id` | Delete a todo                  | Yes           |

**Example Create Todo Request:**

```json
POST /api/todos
Authorization: Bearer <your_jwt_token>
Content-Type: application/json

{
  "title": "Complete project documentation",
  "description": "Write comprehensive README",
  "completed": false
}
```

## 🔧 Using the REST Client

The `todo-app.rest` file includes pre-configured requests for testing:

1. Install the **REST Client** extension for VS Code
2. Open `todo-app.rest`
3. Click "Send Request" above each HTTP block
4. Copy the JWT token from the login response and replace `{{token}}` placeholders

## 📁 Project Structure

```
todo-app/
├── prisma/
│   ├── schema.prisma           # Database schema definition
│   └── migrations/             # Database migration files
├── public/
│   └── index.html              # Frontend interface
├── src/
│   ├── middlewares/
│   │   └── authMiddleware.js   # JWT verification middleware
│   ├── routes/
│   │   ├── authRoutes.js       # Authentication endpoints
│   │   └── todoRoutes.js       # Todo CRUD endpoints
│   ├── prismaClient.js         # Prisma client setup
│   └── server.js               # Express app entry point
├── .env                        # Environment variables (create this!)
├── .gitignore                  # Git ignore rules
├── docker-compose.yaml         # Docker services configuration
├── Dockerfile                  # Node.js container setup
├── package.json                # Dependencies and scripts
└── todo-app.rest               # API testing file
```

## 🧪 Testing Workflow

### Example User Journey

1. **Register** a new account → Receive success message
2. **Login** with credentials → Receive JWT token
3. **Create todos** → Use JWT token in Authorization header
4. **View all todos** → See your personal task list
5. **Update a todo** → Mark tasks as completed
6. **Delete a todo** → Remove completed tasks

### Database Access

You can directly query the PostgreSQL database using the command:

```bash
docker exec -it postgres-db psql -U postgres -d todoapp
```

Common SQL commands:

```sql
-- View all users
SELECT * FROM "User";

-- View all todos
SELECT * FROM "Todo";

-- View todos with user information
SELECT t.*, u.username FROM "Todo" t JOIN "User" u ON t."userId" = u.id;
```

## Conclusion

This guide covers the main components of the app and how to get it up and running on your local machine. It highlights key considerations for Node.js version compatibility and provides a ready-to-use `todo-app.rest` file for testing. You can now explore the app's functionality, including authentication and CRUD operations on todos!

## 🙏 Acknowledgments

- **Smoljames** - Course instructor and project inspiration ([Backend Full Course - Node.js, Express.js, Prisma, PostgreSQL & Docker](https://www.youtube.com/watch?v=9BD9eK9VqXA))
- **Docker** - For making containerization accessible and efficient
- **Prisma** - For the excellent ORM and migration tools
- **Express.js & Node.js** communities for comprehensive documentation
