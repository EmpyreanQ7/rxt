package com.rabbiter.am.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rabbiter.am.entity.Comment;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface CommentMapper extends BaseMapper<Comment> {
    @Select("select c.*,u.name as name from comment c left join user u on c.user_id = u.id where article_id = #{articleId} ")
    List<Comment> getComments(Long articleId);
}
