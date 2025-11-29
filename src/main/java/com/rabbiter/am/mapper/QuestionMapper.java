package com.rabbiter.am.mapper;

import com.rabbiter.am.entity.PageQueryParam;
import com.rabbiter.am.entity.Question;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface QuestionMapper {
    List<Question> pageQuestionQuery(PageQueryParam queryQuestionParam);

    @Select("select * from question where id = #{id}")
    Question getQuestion(Integer id);

    Question add(Question question);
}
