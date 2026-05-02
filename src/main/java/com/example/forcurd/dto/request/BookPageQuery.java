package com.example.forcurd.dto.request;

public record BookPageQuery(
        Integer page,
        Integer size,
        String keyword,
        String category
) {

    public int pageOrDefault() {
        return page == null ? 1 : page;
    }

    public int sizeOrDefault() {
        return size == null ? 10 : size;
    }
}
