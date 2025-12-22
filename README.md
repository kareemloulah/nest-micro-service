Here is a **cleaned, simplified version** of the README with **Flask added as a client** in the architecture.
I kept everything concise, clear, and production-ready.

---

# NestJS Microservices Architecture

A scalable microservices system built with **NestJS**, **gRPC**, **PostgreSQL**, **Redis**, **Kong API Gateway**, and a **Flask client** for consuming APIs and gRPC-backed services.

---

## 🏗️ Architecture Overview
```mermaid
graph TB
    subgraph Cloud[AWS Cloud / EKS Cluster]
        style Cloud fill:#fafbfc,stroke:#999,stroke-width:2px

        subgraph IngressLayer[Ingress & Routing]
            direction TB
            ELB[AWS Load Balancer] -->|HTTP/80| CLIENT_SVC[Service: LoadBalancer]
            CLIENT_SVC -->|Traffic| FLASK[Flask Client<br/>Python Pod]
        end

        subgraph Apps[Microservices Layer]
            direction TB
            FLASK -->|Internal HTTP| KONG[Kong API Gateway<br/>Pod]
            
            KONG -->|/auth| AUTH[Auth Service<br/>NestJS Pod]
            KONG -->|/post| POST[Post Service<br/>NestJS Pod]
            
            AUTH <-->|gRPC: 50051/50052| POST
        end

        subgraph Data[Data Persistence Layer]
            direction TB
            
            subgraph RedisHA[Redis HA]
                REDIS[(Redis<br/>StatefulSet)]
            end
            
            subgraph PostgresHA[PostgreSQL Cluster]
                DB_W{Writer Service<br/>postgres-primary}
                DB_R{Reader Service<br/>postgres-read}
                
                DB_0[(Pod-0<br/>Primary)]
                DB_1[(Pod-1<br/>Replica)]
                DB_2[(Pod-2<br/>Replica)]
                
                DB_W -->|Writes| DB_0
                DB_R -->|Reads| DB_0
                DB_R -->|Reads| DB_1
                DB_R -->|Reads| DB_2
                
                DB_0 -->|WAL Streaming| DB_1
                DB_0 -->|WAL Streaming| DB_2
            end
        end

        AUTH --> REDIS
        POST --> REDIS
        
        AUTH --> DB_W
        AUTH --> DB_R
        POST --> DB_W
        POST --> DB_R
    end
```

## 💾 Database High Availability Architecture

The system implements a production-grade **PostgreSQL Streaming Replication** setup on Kubernetes.

```mermaid
graph LR
    subgraph K8s_Services[K8s Service Layer]
        WP[postgres-primary<br/>Target: pod-0]
        RP[postgres-read<br/>Target: all pods]
    end

    subgraph StatefulSet[StatefulSet: postgress-ss]
        direction TB
        
        P0[Pod-0: PRIMARY<br/>Read-Write]
        P1[Pod-1: REPLICA<br/>Read-Only]
        P2[Pod-2: REPLICA<br/>Read-Only]
        
        P0 -->|Streaming Replication| P1
        P0 -->|Streaming Replication| P2
    end

    subgraph Storage[AWS EBS / PVs]
        V0[PVC-0<br/>ebs-gp3] --- P0
        V1[PVC-1<br/>ebs-gp3] --- P1
        V2[PVC-2<br/>ebs-gp3] --- P2
    end

    App[Microservices] -->|Writes| WP
    WP --> P0
    
    App -->|Reads| RP
    RP -.->|Load Balance| P0
    RP -.->|Load Balance| P1
    RP -.->|Load Balance| P2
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

