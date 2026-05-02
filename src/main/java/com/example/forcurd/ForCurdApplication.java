package com.example.forcurd;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@MapperScan("com.example.forcurd.mapper")
@SpringBootApplication
public class ForCurdApplication {

    public static void main(String[] args) {
        SpringApplication.run(ForCurdApplication.class, args);
    }
}
