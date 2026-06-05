package com.Lukas.Gasiulis.viko.lt.Lukas.Gasiulis.viko.lt.service;

import com.Lukas.Gasiulis.viko.lt.Lukas.Gasiulis.viko.lt.model.Book;
import com.Lukas.Gasiulis.viko.lt.Lukas.Gasiulis.viko.lt.repository.BookRepository;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class BookService {

    private final BookRepository bookRepository;

    // Dependency Injection (SOLID principas)
    public BookService(BookRepository bookRepository) {
        this.bookRepository = bookRepository;
    }

    public List<Book> getAllBooks() {
        return bookRepository.findAll();
    }

    public Book getBookById(Long id) {
        return bookRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Knyga su ID " + id + " nerasta."));
    }

    public void deleteBook(Long id) {
        if (!bookRepository.existsById(id)) {
            throw new RuntimeException("Trynimo klaida: knyga nerasta.");
        }
        bookRepository.deleteById(id);
    }
}