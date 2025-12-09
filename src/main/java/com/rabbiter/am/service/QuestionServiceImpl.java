package com.rabbiter.am.service;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.PageQueryParam;
import com.rabbiter.am.entity.PageResult;
import com.rabbiter.am.entity.Question;
import com.rabbiter.am.entity.User;
import com.rabbiter.am.mapper.QuestionMapper;
import com.rabbiter.am.util.JwtTokenUtils;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class QuestionServiceImpl implements QuestionService{
    @Resource
    private QuestionMapper questionMapper;
    @Override
    public PageResult<Question> pageQuestion(PageQueryParam queryQuestionParam) {
        PageHelper.startPage(queryQuestionParam.getPage(),queryQuestionParam.getPageSize());
        List<Question> list = questionMapper.pageQuestionQuery(queryQuestionParam);
        Page<Question> page = (Page<Question>)  list;
        return new PageResult<Question>(page.getTotal(),page.getResult());
    }

    @Override
    public Question getQuestion(Integer id) {
        return questionMapper.getQuestion(id);
    }

    @Override
    public Result add(Question question) {
        question.setCreatedAt(Timestamp.valueOf(LocalDateTime.now()));
        question.setUpdatedAt(Timestamp.valueOf(LocalDateTime.now()));
        User currentUser = JwtTokenUtils.getCurrentUser();
        System.out.println(currentUser.getId());
        if(currentUser == null){
            return Result.error("-1","请先登录");
        }
        question.setAskerId(currentUser.getId());

        questionMapper.add(question);
        return Result.success();
    }

    @Override
    public PageResult<User> pageUser(PageQueryParam pageQueryParam) {
        PageHelper.startPage(pageQueryParam.getPage(),pageQueryParam.getPageSize());
        List<User> expertList = questionMapper.getExpertList(pageQueryParam);
        Page<User> page = (Page<User>)  expertList;
        return new PageResult<User>(page.getTotal(),page.getResult());
    }

    @Override
    public List<Question> searchQuestionByUserId(Integer id) {
        JwtTokenUtils.getCurrentUser();
        return questionMapper.searchQuestionByUserId(id);
    }

    @Override
    public void delete(Integer id) {
        questionMapper.delete(id);
    }

    @Override
    public void update(Question question) {
        question.setUpdatedAt(Timestamp.valueOf(LocalDateTime.now()));
        question.setAnswerId(JwtTokenUtils.getCurrentUser().getId());
         questionMapper.update(question);
    }

    @Override
    public void answer(Integer id, String answer) {
        Long answerId = JwtTokenUtils.getCurrentUser().getId();
        if(answerId == null){
            System.out.println("answerId is null");
        }
        questionMapper.answer(id,answer,answerId);
    }


}
