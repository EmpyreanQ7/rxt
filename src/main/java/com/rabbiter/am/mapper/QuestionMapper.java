package com.rabbiter.am.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.PageQueryParam;
import com.rabbiter.am.entity.Question;
import com.rabbiter.am.entity.User;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;

public interface QuestionMapper {
    List<Question> pageQuestionQuery(PageQueryParam queryQuestionParam);

    @Select("select * from question where id = #{id}")
    Question getQuestion(Integer id);

    void add(Question question);

    @Select("select * from user where role = 'EXPERT'")
    List<User> getExpertList(PageQueryParam pageQueryParam);

    @Select("select * from question where asker_id = #{id} or answer_id = #{id}")
    List<Question> searchQuestionByUserId(Integer id);

    @Select("delete from question where id = #{id}")
    void delete(Integer id);

    void update(Question question);

    void answer(@Param("id") Integer id, @Param("answer") String answer,@Param("answerId") Long answerId);
}
