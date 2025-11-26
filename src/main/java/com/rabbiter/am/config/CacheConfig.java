package com.rabbiter.am.config;

import com.github.benmanes.caffeine.cache.Caffeine;
import org.springframework.context.annotation.Bean;

import java.util.concurrent.TimeUnit;
/*这个Java代码是Spring Boot应用中的缓存配置类，具体功能如下：

- **包声明**: `com.rabbiter.am.config` 包含了缓存相关的配置
- **导入依赖**:
  - `com.github.benmanes.caffeine.cache.Caffeine` - Caffeine缓存库的核心构建器
  - `org.springframework.context.annotation.Bean` - Spring Bean注解
  - `java.util.concurrent.TimeUnit` - 时间单位枚举类

- **核心配置方法**:
  - [caffeineConfig()](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\config\CacheConfig.java#L9-L15) 方法使用 `@Bean` 注解声明为Spring管理的Bean
  - 通过 `Caffeine.newBuilder()` 创建缓存实例
  - 设置缓存最大容量为1000个条目
  - 配置写入后10分钟过期策略 (`expireAfterWrite`)
  - 启用统计功能 (`recordStats`) 用于监控缓存性能

这是一个标准的Caffeine缓存配置，适用于需要本地缓存功能的Spring Boot应用程序。*/

public class CacheConfig {

    @Bean
    public Caffeine<Object, Object> caffeineConfig() {
        return Caffeine.newBuilder()
                .maximumSize(1000)
                .expireAfterWrite(10, TimeUnit.MINUTES)
                .recordStats(); // 开启统计功
    }
}
