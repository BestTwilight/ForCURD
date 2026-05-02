package com.example.forcurd.mapper;

import com.example.forcurd.domain.entity.Reader;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface ReaderMapper {

    Reader findById(Long id);
}
