package com.example.forcurd.dto.request;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

public record BookCreateRequest(
        @NotBlank
        @Size(max = 120)
        String title,

        @NotBlank
        @Size(max = 80)
        String author,

        @NotBlank
        @Size(max = 20)
        String isbn,

        @NotBlank
        @Size(max = 50)
        String category,

        @NotNull
        @Min(0)
        Integer totalCount,

        @NotNull
        @Min(0)
        Integer availableCount
) {
}
