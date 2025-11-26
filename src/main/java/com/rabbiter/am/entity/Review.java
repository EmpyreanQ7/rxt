package com.rabbiter.am.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import lombok.Data;

import java.sql.Timestamp;
/*商品评价*/
@Data
public class Review {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long userId;
    private Long productId;
    private Integer rating;
    private String content;
    private Integer status;
    private Timestamp createdAt;

    @TableField(exist = false)
    private User user;

    @TableField(exist = false)
    private Product product;
}
