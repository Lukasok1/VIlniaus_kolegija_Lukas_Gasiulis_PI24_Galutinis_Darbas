package com.Lukas.Gasiulis.viko.lt.Lukas.Gasiulis.viko.lt.repository;

import com.Lukas.Gasiulis.viko.lt.Lukas.Gasiulis.viko.lt.model.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface BookRepository extends JpaRepository<Book, Long> {
}