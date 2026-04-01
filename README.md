<<<<<<< HEAD
# todo-backend-with-dartfrog
Todo full backend with dartfrog framework of dart
=======
# Todos API

`todos` is a small but cleanly structured REST API built with `Dart Frog`. The application exposes endpoints for creating, reading, updating, and deleting `Todo` objects, while keeping the data access layer abstracted through separate packages.

This project works well as a lightweight CRUD service example because it clearly separates the routing layer, the abstract data source contract, and the in-memory implementation.

## Key Features

- Retrieve all todos with `GET /todos`
- Create a new todo with `POST /todos`
- Retrieve a single todo with `GET /todos/:id`
- Fully update a todo with `PUT /todos/:id`
- Delete a todo with `DELETE /todos/:id`
- JSON serialization and deserialization support for the `Todo` model
- Swappable persistence layer through the `TodosDataSource` interface

## Tech Stack

- Dart SDK `^3.11.0`
- Dart Frog `^1.1.0`
- `json_annotation` and `json_serializable`
- `equatable`
- `uuid`

## Architecture

The project is organized as a small monorepo with three main parts:

### 1. Root API Application

The root application runs the `Dart Frog` server and handles HTTP routing.

- `routes/_middleware.dart`: registers a single `InMemoryTodosDataSource` instance as a dependency and adds request logging
- `routes/todos/index.dart`: collection endpoints (`GET /todos`, `POST /todos`)
- `routes/todos/[id].dart`: item endpoints (`GET`, `PUT`, `DELETE /todos/:id`)

### 2. `todos_data_source` Package

This package contains the domain contract and core model.

- `TodosDataSource`: abstract interface describing CRUD operations
- `Todo`: immutable model with `id`, `title`, `description`, and `isCompleted` fields

### 3. `in_memory_todos_data_source` Package

This package provides an in-memory implementation of the `TodosDataSource` interface.

- Data is stored in a `Map<String, Todo>`
- A `uuid` is generated for each new todo
- All data is lost when the server restarts

## Project Structure

```text
.
├── pubspec.yaml
├── routes/
│   ├── _middleware.dart
│   └── todos/
│       ├── index.dart
│       └── [id].dart
└── packages/
    ├── todos_data_source/
    │   └── lib/src/
    │       ├── models/
    │       └── todos_data_source.dart
    └── in_memory_todos_data_source/
        └── lib/src/
            └── in_memory_todos_data_source.dart
```

## Getting Started

### Requirements

- Dart SDK must be installed
- Installing `dart_frog_cli` is recommended

Install the CLI:

```sh
dart pub global activate dart_frog_cli
```

Install dependencies:

```sh
dart pub get
```

Start the development server:

```sh
dart_frog dev
```

By default, the server runs at `http://localhost:8080`.

## API Documentation

### `GET /todos`

Returns all todos.

Example response:

```json
[
  {
    "id": "2e6c2c7a-3d8a-4f4f-91de-41b3b2c8b991",
    "title": "Write the README",
    "description": "Prepare the project documentation",
    "isCompleted": false
  }
]
```

### `POST /todos`

Creates a new todo. You do not need to send an `id`; the server generates it automatically.

Example request:

```json
{
  "title": "Test the API",
  "description": "Verify the endpoints with Postman",
  "isCompleted": false
}
```

Example response (`201 Created`):

```json
{
  "id": "d57f49b0-ae0d-4e6f-9d08-5cd2f1dd1c92",
  "title": "Test the API",
  "description": "Verify the endpoints with Postman",
  "isCompleted": false
}
```

### `GET /todos/:id`

Returns a single todo by `id`.

If the todo is not found:

```json
{
  "error": "Todo not found"
}
```

### `PUT /todos/:id`

Updates an existing todo. Send the updated values in the request body.

Example request:

```json
{
  "title": "Finish writing the README",
  "description": "Prepare polished project documentation",
  "isCompleted": true
}
```

Example response:

```json
{
  "id": "d57f49b0-ae0d-4e6f-9d08-5cd2f1dd1c92",
  "title": "Finish writing the README",
  "description": "Prepare polished project documentation",
  "isCompleted": true
}
```

### `DELETE /todos/:id`

Deletes the todo.

Response: `204 No Content`

## Quick Testing with `curl`

Create a new todo:

```sh
curl -X POST http://localhost:8080/todos \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Learn Dart Frog",
    "description": "Explore CRUD endpoints in practice",
    "isCompleted": false
  }'
```

Retrieve all todos:

```sh
curl http://localhost:8080/todos
```

Retrieve a single todo:

```sh
curl http://localhost:8080/todos/<id>
```

Update a todo:

```sh
curl -X PUT http://localhost:8080/todos/<id> \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Updated todo",
    "description": "Its status has changed",
    "isCompleted": true
  }'
```

Delete a todo:

```sh
curl -X DELETE http://localhost:8080/todos/<id>
```

## Important Notes

- The current persistence layer is in-memory only, so data is not stored permanently
- Request body validation is minimal
- Authentication, pagination, filtering, and sorting are not implemented
- Error handling for invalid JSON or missing fields is basic

## Suggested Improvements

- Add a PostgreSQL or MongoDB implementation for `TodosDataSource`
- Add DTO or request validation
- Write unit and integration tests
- Add OpenAPI or Swagger documentation
- Prepare Docker support and a deployment pipeline

## License

This project is distributed under the `MIT` License. See the `LICENSE` file for details.
>>>>>>> 5abeee6 (First commit)
