package com.rabbiter.am.service;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.PageQueryParam;
import com.rabbiter.am.entity.PageResult;
import com.rabbiter.am.entity.Question;

public interface QuestionService {
    PageResult<Question> pageQuestion(PageQueryParam queryQuestionParam);

    Question getQuestion(Integer id);

    Result add(Question question);
}
