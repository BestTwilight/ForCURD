package com.example.forcurd.common;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;

public record PageQuery(
        @Min(1) Integer page,
        @Min(1) @Max(100) Integer size
) {

    public int pageOrDefault() {
        return page == null ? 1 : page;
    }

    public int sizeOrDefault() {
        return size == null ? 10 : size;
    }

    public int offset() {
        return (pageOrDefault() - 1) * sizeOrDefault();
    }
}
