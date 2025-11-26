package com.rabbiter.am.config;
import com.alibaba.druid.pool.DruidDataSource;
import com.alibaba.druid.pool.ExceptionSorter;
import org.mybatis.spring.annotation.MapperScan;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.sql.SQLException;
import java.util.Properties;
/*这个Java代码是Spring Boot应用的数据源配置类，主要功能包括：

## 主要组件

- **DataSourceConfiguration**: 数据源配置类，使用 `@Configuration` 注解标记
- **CustomExceptionSorter**: 自定义异常排序器，实现 `ExceptionSorter` 接口

## 核心功能

### 数据源配置
- 使用 `@Value` 注解从配置文件读取数据库连接信息：
  - [jdbcDriver](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\config\DataSourceConfiguration.java#L20-L21): 数据库驱动类名
  - [jdbcUrl](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\config\DataSourceConfiguration.java#L22-L23): 数据库连接URL
  - [jdbcUsername](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\config\DataSourceConfiguration.java#L24-L25): 数据库用户名
  - [jdbcPassword](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\config\DataSourceConfiguration.java#L26-L27): 数据库密码

- 通过 [createDataSource()](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\config\DataSourceConfiguration.java#L29-L50) 方法创建 `DruidDataSource` 实例：
  - 设置基本的数据库连接属性
  - `setDefaultAutoCommit(false)`: 关闭自动提交事务
  - `setBreakAfterAcquireFailure(true)`: 获取连接失败后中断
  - `setFailFast(true)`: 快速失败模式
  - `setConnectionErrorRetryAttempts(0)`: 连接错误不重试
  - 使用自定义异常处理器 [CustomExceptionSorter](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\config\DataSourceConfiguration.java#L54-L68)

### 异常处理
- **CustomExceptionSorter**:
  - [isExceptionFatal()](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\config\DataSourceConfiguration.java#L56-L62): 将所有 `SQLException` 视为致命异常并打印堆栈信息
  - [configFromProperties()](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\config\DataSourceConfiguration.java#L64-L67): 空实现，不需要额外配置

### MyBatis集成
- 使用 `@MapperScan("com.rabbiter.sms.dao")` 注解配置MyBatis Mapper接口的扫描路径

这是一个典型的基于Druid连接池的数据库配置方案，具有完善的异常处理机制。*/
/**
 * Description
 * Author: rabbiter
 * Date: 2020/2/26 23:39
 **/
@Configuration
// 配置mybatis的扫描路径
@MapperScan("com.rabbiter.sms.dao")
public class DataSourceConfiguration {
  @Value("${spring.datasource.driver-class-name}")
  private String jdbcDriver;
  @Value("${spring.datasource.url}")
  private String jdbcUrl;
  @Value("${spring.datasource.username}")
  private String jdbcUsername;
  @Value("${spring.datasource.password}")
  private String jdbcPassword;

  @Bean(name="dataSource")
  public DruidDataSource createDataSource() throws Exception {
    DruidDataSource dataSource = new DruidDataSource();
    dataSource.setDriverClassName(jdbcDriver);
    dataSource.setUrl(jdbcUrl);
    dataSource.setUsername(jdbcUsername);
    dataSource.setPassword(jdbcPassword);

    // 关闭连接后不自动commit
    dataSource.setDefaultAutoCommit(false);
    // 设置连接异常处理
    dataSource.setBreakAfterAcquireFailure(true);
    // 将SQLException抛出重要配置
    dataSource.setFailFast(true);
    dataSource.setConnectionErrorRetryAttempts(0);
    // 配置自定义的异常处理器
    dataSource.setExceptionSorter(new CustomExceptionSorter());

    // 关闭Druid连接池内部的异常处理
//    dataSource.setFilters("stat");
    return dataSource;
  }

}

class CustomExceptionSorter implements ExceptionSorter {

  @Override
  public boolean isExceptionFatal(SQLException e) {
    // 将所有异常视为致命异常，即抛出到上层
    // 打印异常堆栈信息
    e.printStackTrace();
    return true;
  }

  @Override
  public void configFromProperties(Properties properties) {
    // 配置信息可以为空
  }
}
