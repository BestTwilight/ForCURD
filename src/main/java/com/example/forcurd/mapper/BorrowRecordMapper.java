package com.example.forcurd.mapper;

import com.example.forcurd.domain.entity.BorrowRecord;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface BorrowRecordMapper {

    BorrowRecord findById(Long id);

    int countActiveByBookId(Long id);
}
