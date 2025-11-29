package com.rabbiter.am.controller;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.PageQueryParam;
import com.rabbiter.am.entity.PageResult;
import com.rabbiter.am.entity.Question;
import com.rabbiter.am.entity.User;
import com.rabbiter.am.service.QuestionService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

@RestController
@RequestMapping("/question")
public class QuestionController {
    @Resource
    private QuestionService questionService;

    /**
     *分页条件查询问题列表
     * @param queryQuestionParam
     * @return
     */
    @GetMapping("/QuestionList")
    public Result pageQuestion(PageQueryParam queryQuestionParam){
        PageResult<Question> pageResult = questionService.pageQuestion(queryQuestionParam);
        return Result.success(pageResult);
    }

    /**
     * 根据id查询问题
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    public Result getQuestion(@PathVariable("id") Integer id){
        Question question = questionService.getQuestion(id);
        return Result.success(question);
    }
    /**
     * 添加问题
     * @param question
     * @return
     */
    @PostMapping("/add")
    public Result add(@RequestBody Question question){
        return questionService.add(question);
    }

    /**
     * 分页查询专家列表
     * @param
     * @return
     */
    @GetMapping("/ExpertList")
    public Result ExpertList(@RequestBody PageQueryParam  pageQueryParam){
        PageResult<User> pageResult = questionService.pageUser(pageQueryParam);
        return Result.success(pageResult);
    }

    /**
     * 根据用户id查询个人问题
     * @param id
     * @return
     */
    @GetMapping("/PersonalQuestion")
    public Result PersonalQuestion(Integer id){
        List<Question> pageResult =questionService.searchQuestionByUserId(id);
        return Result.success(pageResult);
    }

    /**
     * 删除问题
     * @param id
     * @return
     */
    @DeleteMapping("/{id}")
    public Result delete( @PathVariable  Integer id){
        questionService.delete(id);
        return Result.success();
    }

    /**
     * 修改问题
     * @param question
     * @return
     */
    @PutMapping("/update")
    public Result update(@RequestBody Question question){
                questionService.update(question);
                return Result.success();
    }

    /**
     * 回复问题
     * @param question
     * @return
     */
    @PutMapping("/answer")
    public Result answer(@RequestBody Question question){
        questionService.update(question);
        return Result.success();
    }


}
