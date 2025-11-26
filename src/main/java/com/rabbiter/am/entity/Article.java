package com.rabbiter.am.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.sql.Timestamp;
/*这个Java代码定义了一个名为`Article`的实体类，用于存储文章信息。*/
@Data
public class Article {
    @TableId(type = IdType.AUTO)
    private Long id;

    @NotBlank(message = "资讯标题不能为空")
    private String title;

    @NotBlank(message = "资讯内容不能为空")
    private String content;

    private String summary;

    private String coverImage;

    private Integer viewCount = 0;

    @NotNull(message = "状态不能为空")
    private Integer status = 1;

    private Timestamp createdAt;

    private Timestamp updatedAt;
}
