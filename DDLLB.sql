--CREACION DEL ESQUEMA--
CREATE SCHEMA library


---CREACION DE ENTIDADES PRINCIPALES--
---TABLAS SIMPLES---

CREATE TABLE library.authors (
    id INT IDENTITY(1,1) PRIMARY KEY,
    first_name NVARCHAR(100) NOT NULL,
    last_name NVARCHAR(100) NOT NULL
)

CREATE TABLE library.books (
    id INT IDENTITY(1,1) PRIMARY KEY,
    id_genre INT NOT NULL,
    isbn NVARCHAR(20) UNIQUE NOT NULL,
    title NVARCHAR(100) NOT NULL,
    its_active BIT DEFAULT 1 NOT NULL,
    date_published DATE NOT NULL
)


CREATE TABLE library.customers(
    id INT IDENTITY(1,1) PRIMARY KEY,
    first_name NVARCHAR(100) NOT NULL,
    last_name NVARCHAR(100) NOT NULL,
    age INT NOT NULL,
    email NVARCHAR(100)  UNIQUE NOT NULL
)


CREATE TABLE library.genres(
    id INT IDENTITY(1,1) PRIMARY KEY,
    name_genre NVARCHAR(100) UNIQUE NOT NULL,
    [description] NVARCHAR(1000) NULL
)


CREATE TABLE library.loans (
    id INT IDENTITY(1,1) PRIMARY KEY,
    id_customer INT NOT NULL,
    date_loan DATE NOT NULL,
    date_devolution DATE NULL,
    loan_active BIT DEFAULT 1 NOT NULL
)

---TABLAS COMPUESTAS---
CREATE TABLE library.authors_books (
    id_author INT NOT NULL,
    id_book INT NOT NULL
)

CREATE TABLE library.loans_books (
    id_loan INT NOT NULL,
    id_book INT NOT NULL,
    return_status BIT DEFAULT 0 NOT NULL
)


---CREACION DE PK COMPUESTAS Y FK---
---CREACION DE FK PARA BOOKS---
ALTER TABLE library.books 
ADD CONSTRAINT FK_B_G
FOREIGN KEY (id_genre) REFERENCES library.genres(id)


---CREACION DE FK PARA LOANS---
ALTER TABLE library.loans
ADD CONSTRAINT FK_L_C
FOREIGN KEY (id_customer) REFERENCES library.customers(id)



---CREACION DE PK COMPUESTA PARA AUTHORS_BOOKS---

ALTER TABLE library.authors_books
ADD CONSTRAINT PK_AB PRIMARY KEY (id_author, id_book)

ALTER TABLE library.authors_books
ADD CONSTRAINT PK_AB_A
FOREIGN KEY (id_author) REFERENCES library.authors(id)

ALTER TABLE library.authors_books
ADD CONSTRAINT PK_AB_B
FOREIGN KEY (id_book) REFERENCES library.books(id)

---CREACION DE PK COMPUESTA PARA LOANS_BOOKS---
ALTER TABLE library.loans_books
ADD CONSTRAINT PK_LB PRIMARY KEY (id_loan, id_book)

ALTER TABLE library.loans_books 
ADD CONSTRAINT FK_LB_L
FOREIGN KEY (id_loan) REFERENCES library.loans (id)

ALTER TABLE library.loans_books
ADD CONSTRAINT FK_LB_B
FOREIGN KEY (id_book) REFERENCES library.books (id)

