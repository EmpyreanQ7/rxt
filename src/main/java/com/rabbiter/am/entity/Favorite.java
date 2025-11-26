package com.rabbiter.am.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import lombok.Data;

import java.sql.Timestamp;
/*购物车收藏实体类，用于保存用户收藏购物车中的商品信息。*/
@Data
public class Favorite {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long userId;
    private Long productId;
    private Integer status;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    @TableField(exist = false)
    private User user;

    @TableField(exist = false)
    private Product product;
}
