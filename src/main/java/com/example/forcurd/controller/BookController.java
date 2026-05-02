package com.example.forcurd.controller;

import com.example.forcurd.common.ApiResponse;
import com.example.forcurd.domain.entity.Book;
import com.example.forcurd.dto.request.BookCreateRequest;
import com.example.forcurd.dto.request.BookPageQuery;
import com.example.forcurd.service.BookService;
import com.github.pagehelper.PageInfo;
import jakarta.validation.Valid;
import org.apache.ibatis.annotations.Delete;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/books")
public class BookController {

    @Autowired
    private BookService bookService;

    @GetMapping
    public ApiResponse<PageInfo<Book>> pageBooks(BookPageQuery query) {
        return ApiResponse.success(bookService.pageBooks(query));
    }

    @GetMapping("/{id}")
    public ApiResponse<Book> getBookDetail(@PathVariable Long id) {
        return ApiResponse.success(bookService.getBookDetail(id));
    }

    @PostMapping
    public ApiResponse<Long> addBook(@Valid @RequestBody BookCreateRequest request) {
        return ApiResponse.success(bookService.addBook(request));
    }

    @PutMapping("/{id}")
    public ApiResponse<Void> updateBook(@PathVariable Long id, @Valid @RequestBody BookCreateRequest request) {
        bookService.updateBook(id, request);
        return ApiResponse.success();
    }

    @DeleteMapping("/{id}")
    public ApiResponse<Void> deleteBook(@PathVariable Long id) {
        bookService.deleteBook(id);
        return ApiResponse.success();
    }

}










