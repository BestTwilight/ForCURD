package com.example.forcurd.domain.enums;

public enum BorrowStatus {
    BORROWED("borrowed"),
    RETURNED("returned"),
    OVERDUE("overdue");

    private final String value;

    BorrowStatus(String value) {
        this.value = value;
    }

    public String value() {
        return value;
    }
}
