CREATE TABLE authors (
    id_author      INT IDENTITY(1,1) PRIMARY KEY,
    name           VARCHAR(100) NOT NULL,
    lastname       VARCHAR(100) NOT NULL
);

CREATE TABLE publishers (
    id_publisher   INT IDENTITY(1,1) PRIMARY KEY,
    name           VARCHAR(150) NOT NULL
);

CREATE TABLE users (
    id_user        INT IDENTITY(1,1) PRIMARY KEY,
    name           VARCHAR(100) NOT NULL,
    lastname       VARCHAR(100) NOT NULL,
    email          VARCHAR(255) NOT NULL UNIQUE,
    password       VARCHAR(255) NOT NULL,
    active         BIT NOT NULL DEFAULT 1,
    admin          BIT NOT NULL DEFAULT 0
);

CREATE TABLE books (
    id_book            INT IDENTITY(1,1) PRIMARY KEY,
    title              VARCHAR(200) NOT NULL,
    description        TEXT NULL,
    isbn               VARCHAR(20) NULL UNIQUE,
    genre              VARCHAR(50) NOT NULL,
    publication_year   SMALLINT NOT NULL,
    pages              INT NULL,
    available          BIT NOT NULL DEFAULT 1,
    id_author          INT NOT NULL,
    id_publisher       INT NOT NULL
);