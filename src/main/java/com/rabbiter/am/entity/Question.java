package com.rabbiter.am.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Timestamp;

/**
 * 问题咨询实体类
 */
@Data
@TableName("question")
@AllArgsConstructor
@NoArgsConstructor
public class Question {
    /**
     * 问题ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;
    
    /**
     * 提问者ID
     */
    private Long askerId;
    
    /**
     * 回答者ID
     */
    private Long answerId;
    
    /**
     * 问题内容
     */
    private String question;
    
    /**
     * 回答内容
     */
    private String answer;
    
    /**
     * 回答状态
     */
    private String status;
    
    /**
     * 创建时间
     */
    private Timestamp createdAt;
    
    /**
     * 更新时间
     */
    private Timestamp updatedAt;

    private String questionerName;

}
