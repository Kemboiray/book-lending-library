# Book Lending Library

## About

This is a simple book lending library application built with Ruby on Rails. It allows users to browse books, borrow them, and return them. The application also has an admin interface for managing books and users.

This application implements:

* User registration
* User authentication and authorization using `has_secure_password` and Pundit.
* A catalog of books that can be browsed and searched.
* A borrowing system that allows users to borrow and return books.
* An admin interface for managing books, users, and borrowings.
* Background jobs for sending email notifications.
* A Dockerfile for containerized deployment.

## Ruby Version

This project uses Ruby version 3.4.2. It is recommended to set up a Ruby environment using [Mise](https://mise.jdx.dev/getting-started.html).

## Setup and Configuration

Clone this repository and install dependencies:

```bash
bin/bundle install
```

The application is configured using environment variables. The following environment variables are used:

* `RAILS_MASTER_KEY`: The master key for decrypting credentials (`cat ./config/master.key`).
* `ADMIN_EMAIL`: The email address for the default admin user.
* `ADMIN_PASSWORD`: The password for the default admin user.

## Database Creation

The database is created using the following command:

```bash
bin/rails db:create
```

## Database Initialization

The database is initialized with a default admin user by running the following command:

```bash
bin/rails db:seed
```

## How to run the test suite

The test suite can be run using the following command:

```bash
bin/rails test
```

## Services

The application uses the following services:

* **Web Server**: Puma
* **CSS**: Tailwind CSS
* **JavaScript**: Hotwire (Turbo and Stimulus)
* **Background Jobs**: SolidQueue
* **Caching**: SolidCache
* **Action Cable**: SolidCable

## Deployment Instructions

The application can be deployed using Docker and [Kamal](https://kamal-deploy.org/).

```bash
bin/kamal setup
```

