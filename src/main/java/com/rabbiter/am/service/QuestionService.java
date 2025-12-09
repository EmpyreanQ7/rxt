package com.rabbiter.am.service;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.PageQueryParam;
import com.rabbiter.am.entity.PageResult;
import com.rabbiter.am.entity.Question;
import com.rabbiter.am.entity.User;

import java.util.List;

public interface QuestionService {
    PageResult<Question> pageQuestion(PageQueryParam queryQuestionParam);

    Question getQuestion(Integer id);

    Result add(Question question);

    PageResult<User> pageUser(PageQueryParam pageQueryParam);

    List<Question> searchQuestionByUserId(Integer id);

    void delete(Integer id);

    void update(Question question);

    void answer(Integer id, String answer);
}
