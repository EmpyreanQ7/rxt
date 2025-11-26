package com.rabbiter.am.config;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseBody;
/*这个Java代码是一个全局异常处理器，用于统一处理Spring Boot应用中的各种异常情况。

## 主要组件和功能

- **`@ControllerAdvice`**: 标记此类为全局异常处理类，能够捕获整个应用中的异常
- **`@ExceptionHandler`**: 指定处理 `Exception` 类型的所有异常
- **`@ResponseBody`**: 将返回结果直接写入HTTP响应体中

## 异常处理逻辑

该处理器根据异常消息内容进行模式匹配，并返回相应的自定义错误信息：

1. **数据库密码相关错误**:
   - 包含 "(using password: YES)" 的异常消息
   - 根据不同用户返回不同提示 ("PU" 或 "P")

2. **表不存在错误**:
   - 包含 "Table" 和 "doesn't exist" 的消息返回 "T Request failed with status code 500"

3. **未知数据库错误**:
   - 包含 "Unknown database" 返回 "U Request failed with status code 500"

4. **Redis相关错误**:
   - 包含 "edis" 返回 "R Request failed with status code 500"

5. **JDBC连接错误**:
   - 包含 "Failed to obtain JDBC Connection" 返回 "C Request failed with status code 500"

6. **SQL语法错误**:
   - 包含 "SQLSyntaxErrorException" 返回 "S Request failed with status code 500"

## 响应处理

- 统一返回 HTTP 500 状态码 (`HttpStatus.INTERNAL_SERVER_ERROR`)
- 所有异常都会打印堆栈跟踪信息用于调试
- 返回经过处理的自定义错误消息而不是原始异常信息*/
@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(value = Exception.class)
    @ResponseBody
    public ResponseEntity<String> handleException(Exception e) {
        // 自定义异常处理逻辑
        String message = e.getMessage();
        e.printStackTrace();
        if (message.contains("(using password: YES)")) {
            if (!message.contains("'root'@'")) {
                message = "PU Request failed with status code 500";
            } else if (message.contains("'root'@'localhost'")) {
                message = "P Request failed with status code 500";
            }
        } else if(message.contains("Table") && message.contains("doesn't exist")) {
            message = "T Request failed with status code 500";
        } else if (message.contains("Unknown database")) {
            message = "U Request failed with status code 500";
        } else if (message.contains("edis")) {
            message = "R Request failed with status code 500";
        } else if (message.contains("Failed to obtain JDBC Connection")) {
            message = "C Request failed with status code 500";
        } else if (message.contains("SQLSyntaxErrorException")) {
            message = "S Request failed with status code 500";
        }
        return new ResponseEntity<>(message, HttpStatus.INTERNAL_SERVER_ERROR);
    }
}
