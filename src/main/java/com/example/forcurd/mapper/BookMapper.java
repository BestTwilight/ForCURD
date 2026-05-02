package com.example.forcurd.mapper;

import com.example.forcurd.domain.entity.Book;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface BookMapper {

    Book findById(Long id);
}
