package com.aaledger;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.aaledger.mapper")
public class AaLedgerApplication {

    public static void main(String[] args) {
        SpringApplication.run(AaLedgerApplication.class, args);
    }
}
