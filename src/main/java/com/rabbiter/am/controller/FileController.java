package com.rabbiter.am.controller;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.enumClass.FileType;
import com.rabbiter.am.service.FileService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;
/*这段代码是Spring Boot的文件上传控制器：

1. **单图片上传**：`/upload/img`接口接收单个MultipartFile文件，调用FileService处理图片上传

2. **多文件上传**：`/uploadMultiple`接口接收多个MultipartFile文件，批量上传后返回成功或失败结果

3. **依赖注入**：通过@Autowired注入FileService服务类处理具体业务逻辑*/
@RequestMapping("/file")
@RestController
public class FileController {

    @Autowired
    private FileService fileService;
    private static final Logger LOGGER = LoggerFactory.getLogger(FileController.class);
    @PostMapping("/upload/img")
    public Result<?> upLoad(@RequestParam("file") MultipartFile file) {
      return   fileService.upLoad(file, FileType.IMG);
    }
    @PostMapping("/uploadMultiple")
    public Result<?> uploadMultiple(@RequestParam("files") List<MultipartFile> files) {
        List<String> strings = fileService.uploadMultiple(files);
        return !strings.isEmpty() ? Result.success(strings):Result.error("-1","文件上传失败");
    }
}





