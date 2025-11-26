package com.rabbiter.am.config;

import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import com.fasterxml.jackson.datatype.jsr310.deser.LocalDateTimeDeserializer;
import com.fasterxml.jackson.datatype.jsr310.ser.LocalDateTimeSerializer;
import org.springframework.boot.autoconfigure.jackson.Jackson2ObjectMapperBuilderCustomizer;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
/*这个Java代码是Spring Boot应用中的Jackson配置类，用于自定义`LocalDateTime`类型的JSON序列化和反序列化格式。

## 主要功能

- **`@Configuration`**: 标记此类为Spring配置类
- **[DATE_TIME_PATTERN](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\config\JacksonConfig.java#L15-L15)**: 定义日期时间格式为"yyyy-MM-dd HH:mm:ss"
- **[jsonCustomizer()](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\config\JacksonConfig.java#L17-L32)**: 创建`Jackson2ObjectMapperBuilderCustomizer` Bean来自定义Jackson行为

## 核心配置

1. **创建JavaTimeModule**:
   - 使用`JavaTimeModule`模块来处理JSR310时间类型

2. **配置LocalDateTime序列化/反序列化**:
   - `LocalDateTimeSerializer`: 将`LocalDateTime`对象序列化为"yyyy-MM-dd HH:mm:ss"格式的字符串
   - `LocalDateTimeDeserializer`: 将"yyyy-MM-dd HH:mm:ss"格式的字符串反序列化为`LocalDateTime`对象

3. **注册模块**:
   - 将配置好的module添加到Jackson的builder中

这样配置后，应用中所有的`LocalDateTime`字段在JSON转换时都会使用指定的日期格式，确保前后端数据格式的一致性。*/
@Configuration
public class JacksonConfig {

    private static final String DATE_TIME_PATTERN = "yyyy-MM-dd HH:mm:ss";

    @Bean
    public Jackson2ObjectMapperBuilderCustomizer jsonCustomizer() {
        return builder -> {
            // 创建 JavaTimeModule
            JavaTimeModule module = new JavaTimeModule();

            // 配置 LocalDateTime 的序列化器和反序列化
            LocalDateTimeSerializer serializer = new LocalDateTimeSerializer(DateTimeFormatter.ofPattern(DATE_TIME_PATTERN));
            LocalDateTimeDeserializer deserializer = new LocalDateTimeDeserializer(DateTimeFormatter.ofPattern(DATE_TIME_PATTERN));

            module.addSerializer(LocalDateTime.class, serializer);
            module.addDeserializer(LocalDateTime.class, deserializer);

            builder.modules(module);
        };
    }
}
