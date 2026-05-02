package com.example.forcurd.mapper;

import com.example.forcurd.domain.entity.Book;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface BookMapper {

    List<Book> findPage(
            @Param("keyword") String keyword,
            @Param("category") String category
    );

    Book findById(Long id);

    int addBook(Book book);

    int updateBook(Book book);

    int deleteBook(@Param("id") Long id);
}
