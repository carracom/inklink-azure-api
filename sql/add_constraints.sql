ALTER TABLE books
ADD CONSTRAINT fk_books_authors
FOREIGN KEY (id_author)
REFERENCES authors(id_author);

ALTER TABLE books
ADD CONSTRAINT fk_books_publishers
FOREIGN KEY (id_publisher)
REFERENCES publishers(id_publisher);