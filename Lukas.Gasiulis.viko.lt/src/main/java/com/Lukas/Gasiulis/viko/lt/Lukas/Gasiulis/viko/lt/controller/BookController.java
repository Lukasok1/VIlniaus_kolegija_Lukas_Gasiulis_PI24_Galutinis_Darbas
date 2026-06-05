package com.Lukas.Gasiulis.viko.lt.Lukas.Gasiulis.viko.lt.controller;

import com.Lukas.Gasiulis.viko.lt.Lukas.Gasiulis.viko.lt.model.Book;
import com.Lukas.Gasiulis.viko.lt.Lukas.Gasiulis.viko.lt.service.BookService;
import org.springframework.hateoas.CollectionModel;
import org.springframework.hateoas.EntityModel;
import org.springframework.hateoas.Link;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.stream.Collectors;
import static org.springframework.hateoas.server.mvc.WebMvcLinkBuilder.*;

@RestController
@RequestMapping("/api/books")
public class BookController {

    private final BookService bookService;

    public BookController(BookService bookService) {
        this.bookService = bookService;
    }

    // Gauti vieną knygą (su HATEOAS nuorodomis)
    @GetMapping("/{id}")
    public EntityModel<Book> getBookById(@PathVariable Long id) {
        Book book = bookService.getBookById(id);

        EntityModel<Book> entityModel = EntityModel.of(book);

        // navigacija
        Link selfLink = linkTo(methodOn(BookController.class).getBookById(id)).withSelfRel();
        Link allBooksLink = linkTo(methodOn(BookController.class).getAllBooks()).withRel("all-books");
        Link deleteLink = linkTo(methodOn(BookController.class).deleteBook(id)).withRel("delete-this-book");

        entityModel.add(selfLink, allBooksLink, deleteLink);

        return entityModel;
    }

    // Gauti visas knygas
    @GetMapping
    public CollectionModel<EntityModel<Book>> getAllBooks() {
        List<EntityModel<Book>> books = bookService.getAllBooks().stream()
                .map(book -> EntityModel.of(book,
                        linkTo(methodOn(BookController.class).getBookById(book.getId())).withSelfRel()))
                .collect(Collectors.toList());

        return CollectionModel.of(books,
                linkTo(methodOn(BookController.class).getAllBooks()).withSelfRel());
    }

    // 3. Ištrinti knygą
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteBook(@PathVariable Long id) {
        bookService.deleteBook(id);
        return ResponseEntity.noContent().build();
    }
}
//http://localhost:8080/swagger-ui/index.html#/book-controller/getBookById
//http://localhost:8080/api/books/1