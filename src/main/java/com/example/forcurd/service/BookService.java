package com.example.forcurd.service;

import com.example.forcurd.common.BusinessConflictException;
import com.example.forcurd.common.ResourceNotFoundException;
import com.example.forcurd.domain.entity.Book;
import com.example.forcurd.dto.request.BookCreateRequest;
import com.example.forcurd.dto.request.BookPageQuery;
import com.example.forcurd.mapper.BookMapper;
import com.example.forcurd.mapper.BorrowRecordMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BookService {

    private final BookMapper bookMapper;

    public BookService(BookMapper bookMapper) {
        this.bookMapper = bookMapper;
    }

    @Autowired
    private BorrowRecordMapper borrowRecordMapper;

    public PageInfo<Book> pageBooks(BookPageQuery query) {
        PageHelper.startPage(query.pageOrDefault(), query.sizeOrDefault());
        List<Book> records = bookMapper.findPage(query.keyword(), query.category());
        return new PageInfo<>(records);
    }

    public Book getBookDetail(Long id) {
        Book book = bookMapper.findById(id);
        if (book == null) {
            throw new ResourceNotFoundException("book not found");
        }
        return book;
    }

    public Long addBook(BookCreateRequest request) {
        if (request.availableCount() > request.totalCount()) {
            throw new IllegalArgumentException("availableCount 不能比 totalCount 大");
        }

        Book book = new Book();
        book.setTitle(request.title());
        book.setAuthor(request.author());
        book.setIsbn(request.isbn());
        book.setCategory(request.category());
        book.setTotalCount(request.totalCount());
        book.setAvailableCount(request.availableCount());

        try {
            bookMapper.addBook(book);
        } catch (DuplicateKeyException exception) {
            throw new BusinessConflictException("isbn already exists");
        }
        return book.getId();
    }

    public void updateBook(Long id, BookCreateRequest request) {
        if (request.availableCount() > request.totalCount()) {
            throw new IllegalArgumentException("availableCount cannot be greater than totalCount");
        }

        Book book = new Book();
        book.setId(id);
        book.setTitle(request.title());
        book.setAuthor(request.author());
        book.setIsbn(request.isbn());
        book.setCategory(request.category());
        book.setTotalCount(request.totalCount());
        book.setAvailableCount(request.availableCount());
        try {
            int rows = bookMapper.updateBook(book);
            if (rows == 0) {
                throw new ResourceNotFoundException("book not found");
            }
        } catch (DuplicateKeyException exception) {
            throw new ResourceNotFoundException("book is already exists");
        }
    }

    public void deleteBook(Long id) {

        if (borrowRecordMapper.countActiveByBookId(id) > 0) {
            throw new ResourceNotFoundException("有未归还的图书");
        }

        int rows = bookMapper.deleteBook(id);
        if (rows == 0) {
            throw new ResourceNotFoundException("未找到对应书籍");
        }
    }
}
