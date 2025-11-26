package com.rabbiter.am.config;

import com.rabbiter.am.util.FileUtil;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.nio.file.Path;
import java.nio.file.Paths;
/*这个Java代码是Spring Boot应用中的静态资源配置类，用于配置图片资源的访问路径。

## 主要功能

- **`@Configuration`**: 标记此类为Spring配置类
- **实现`WebMvcConfigurer`接口**: 用于自定义Spring MVC配置

## 核心配置

1. **资源处理器配置**:
   - 使用`addResourceHandlers()`方法添加资源处理器
   - 通过[FileUtil.FILE_BASE_PATH](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\\util\FileUtil.java#L17-L17)获取项目根路径
   - 构造`img`文件夹的绝对路径

2. **映射规则**:
   - `addResourceHandler("/api/img/**")`: 映射URL路径`/api/img/**`开头的请求
   - `addResourceLocations("file:" + imgFolderPath + "/")`: 将请求映射到本地文件系统的`img`目录

## 工作原理

当用户访问`/api/img/xxx.jpg`这样的URL时，Spring会自动从项目根目录下的`img`文件夹中查找对应的图片文件并返回给客户端，实现了静态图片资源的对外访问功能。

这种配置方式使得应用可以直接通过HTTP请求访问服务器上的图片文件，而无需额外的控制器处理。*/
@Configuration
public class MyInterceptorConfig implements WebMvcConfigurer {

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        Path projectRootPath = null;
        projectRootPath = Paths.get(FileUtil.FILE_BASE_PATH);
        String imgFolderPath = projectRootPath.resolve("img").toAbsolutePath().toString();
        registry.addResourceHandler("/api/img/**").addResourceLocations("file:" + imgFolderPath + "/");
    }

}
