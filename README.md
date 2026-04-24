# Spring Boot Product REST API

A complete CRUD REST API for managing Products using Spring Boot, Spring Data JPA, and MySQL.

## Architecture

```
POSTMAN → ProductController → ProductService → ProductRepository → MySQL (mydb)
```

## Project Structure

```
springboot-product/
├── pom.xml
├── setup.sql                          ← Run in MySQL Workbench first
└── src/
    └── main/
        ├── java/net/codejava/
        │   ├── ProductRestApiApplication.java   ← Entry point
        │   ├── Product.java                     ← Entity (Model)
        │   ├── ProductRepository.java           ← Data JPA Repository
        │   ├── ProductService.java              ← Service Layer
        │   └── ProductController.java           ← REST Controller
        └── resources/
            └── application.properties           ← DB config
```

## Setup

### 1. MySQL Database
Open MySQL Workbench and run `setup.sql`:
```sql
CREATE DATABASE IF NOT EXISTS mydb;
USE mydb;
-- (see setup.sql for full script)
```

### 2. application.properties
Update credentials if different:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/mydb
spring.datasource.username=root
spring.datasource.password=admin123
server.port=8081
```

### 3. Run the Application
In Spring Tool Suite (STS):
- Right-click `ProductRestApiApplication.java` → Run As → Spring Boot App

Or via Maven:
```bash
mvn spring-boot:run
```

---

## API Reference

Base URL: `http://localhost:8081`

| Method | Endpoint          | Description              | Body             |
|--------|-------------------|--------------------------|------------------|
| GET    | /products         | List all products        | —                |
| GET    | /products/{id}    | Get product by ID        | —                |
| POST   | /products         | Create new product       | JSON (see below) |
| PUT    | /products/{id}    | Update existing product  | JSON (see below) |
| DELETE | /products/{id}    | Delete product by ID     | —                |

---

## POSTMAN Examples

### GET all products
```
GET http://localhost:8081/products
```
Response:
```json
[
  { "id": 1, "name": "vivo", "price": 33.45 },
  { "id": 2, "name": "oneplus", "price": 444.1 }
]
```

### GET product by ID
```
GET http://localhost:8081/products/1
```

### POST create product
```
POST http://localhost:8081/products
Content-Type: application/json

{
  "name": "Lenovo IdeaPad",
  "price": 4313.45
}
```

### PUT update product
```
PUT http://localhost:8081/products/1
Content-Type: application/json

{
  "id": 1,
  "name": "vivo V25",
  "price": 49.99
}
```

### DELETE product
```
DELETE http://localhost:8081/products/1
```

---

## HTTP Status Codes

| Status | Meaning               |
|--------|-----------------------|
| 200    | OK – success          |
| 404    | Not Found – bad ID    |
| 500    | Server Error          |
