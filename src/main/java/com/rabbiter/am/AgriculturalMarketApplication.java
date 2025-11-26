package com.rabbiter.am;


import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.rabbiter.am.mapper")
public class AgriculturalMarketApplication {

    public static void main(String[] args) {
        SpringApplication.run(AgriculturalMarketApplication.class, args);
    }

}
