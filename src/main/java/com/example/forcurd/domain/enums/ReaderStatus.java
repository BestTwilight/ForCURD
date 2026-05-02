package com.example.forcurd.domain.enums;

public enum ReaderStatus {
    ACTIVE("active"),
    DISABLED("disabled");

    private final String value;

    ReaderStatus(String value) {
        this.value = value;
    }

    public String value() {
        return value;
    }
}
