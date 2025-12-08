Here is a **cleaned, simplified version** of the README with **Flask added as a client** in the architecture.
I kept everything concise, clear, and production-ready.

---

# NestJS Microservices Architecture

A scalable microservices system built with **NestJS**, **gRPC**, **PostgreSQL**, **Redis**, **Kong API Gateway**, and a **Flask client** for consuming APIs and gRPC-backed services.

---

## 🏗️ Architecture Overview
```mermaid

graph TB


    Client[Flask Client Application] --> Kong[Kong API Gateway<br/>Port: 8000]


    Kong --> Auth[Auth Service<br/>Port: 9001]


    Kong --> Post[Post Service<br/>Port: 9002]


    Auth --> PostgreSQL[(PostgreSQL<br/>Port: 5432)]



    Post --> PostgreSQL


    Auth --> Redis[(Redis<br/>Port: 6379)]


    Post --> Redis


    Auth -.->|gRPC| Post

    Post -.->|gRPC| Auth

```
---

## 🚀 Features

### Core Components

* **Flask Client App** – Lightweight Python client consuming the API
* **Auth Service** – User authentication + JWT (NestJS)
* **Post Service** – Post CRUD with user integration (NestJS)
* **Kong API Gateway** – Routing, rate limiting, security
* **PostgreSQL** – Persistent storage
* **Redis** – Caching and token blacklisting
* **gRPC** – Internal service communication

### Highlights

* gRPC microservice communication
* JWT authentication (access + refresh)
* Role-based authorization
* Kong rate limiting per service
* Dockerized architecture
* Prisma migrations
* Health checks and monitoring

---

## 📋 Prerequisites

* Docker & Docker Compose
* Node.js 18+
* Python 3.12+ (for Flask client)
* Git

---

## ⚡ Quick Start

### 1. Clone the Project

```bash
git clone https://github.com/kareemloulah/nestjs-microservices.git
cd nestjs-microservices
```

### 2. Build & Start All Services

```bash
docker-compose up -d --build
```

### 3. Run Prisma Migrations

```bash
docker-compose exec auth-service npm run prisma:migrate
docker-compose exec post-service npm run prisma:migrate
```

### 4. Access the System

| Service      | URL                                            |
| ------------ | ---------------------------------------------- |
| Kong Gateway | [http://localhost:8000](http://localhost:8000) |
| Auth Service | [http://localhost:9001](http://localhost:9001) |
| Post Service | [http://localhost:9002](http://localhost:9002) |
| Flask Client | [http://localhost:5000](http://localhost:5000) |
| PostgreSQL   | localhost:5432                                 |
| Redis        | localhost:6379                                 |

---

## 📡 API Endpoints

### Auth (via Kong)

```
POST /auth/login
POST /auth/signup
GET  /auth/refresh
GET  /auth/user/profile
```

### Post (via Kong)

```
GET    /post/post
POST   /post/post
PUT    /post/post/:id
DELETE /post/post/batch
```

---

## 🔧 Configuration Overview

### Kong Rate Limiting

* **Auth** → 100 req/min
* **Post** → 200 req/min
* **Global** → 300 req/min

### gRPC Ports

* Auth → `50051`
* Post → `50052`

---

## 📊 Monitoring

Health URLs:

```
http://localhost:9001/health
http://localhost:9002/health
http://localhost:8001/status
```

---

## 🔒 Security

* JWT authentication
* Role-based authorization
* Redis token invalidation
* Kong-based rate limiting
* CORS + Helmet security

---

## 🚀 Deployment

```bash
docker-compose -f docker-compose.prod.yml up --build -d
```

Scale horizontally:

```bash
docker-compose up --scale auth-service=3 --scale post-service=3
```

