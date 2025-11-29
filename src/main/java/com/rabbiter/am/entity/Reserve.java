package com.rabbiter.am.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Timestamp;

/**
 * 预约实体类
 */
@Data
@TableName("appointment")
@AllArgsConstructor
@NoArgsConstructor
public class Reserve {
    /**
     * 预约ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;
    
    /**
     * 预约发起者ID
     */
    private Long requesterId;
    
    /**
     * 被预约者ID
     */
    private Long responderId;
    
    /**
     * 预约内容信息
     */
    private String content;
    
    /**
     * 预约状态
     */
    private Integer status;
    
    /**
     * 创建时间
     */
    private Timestamp createdAt;
    
    /**
     * 更新时间
     */
    private Timestamp updatedAt;
}
