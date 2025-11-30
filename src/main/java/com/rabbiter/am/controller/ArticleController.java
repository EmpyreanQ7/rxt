package com.rabbiter.am.controller;

import com.rabbiter.am.entity.Article;
import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.Comment;
import com.rabbiter.am.service.ArticleService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
/*这段代码是Spring Boot的地址管理控制器，提供RESTful API接口：
功能：处理地址的增删改查操作
主要接口：
POST /address：创建地址
PUT /address/{id}：更新指定ID地址
DELETE /address/{id}：删除指定ID地址
GET /address/{id}：获取指定ID地址
GET /address/user/{userId}：获取用户的所有地址
GET /address/page：分页查询地址列表
DELETE /address/batch：批量删除地址
通过@Autowired注入AddressService实现业务逻辑处理。*/
@RestController
@RequestMapping("/article")
public class ArticleController {
    private static final Logger LOGGER = LoggerFactory.getLogger(ArticleController.class);

    @Autowired
    private ArticleService articleService;

    @PostMapping
    public Result<?> createArticle(@RequestBody Article article) {
        return articleService.createArticle(article);
    }

    @PutMapping("/{id}")
    public Result<?> updateArticle(@PathVariable Long id, @RequestBody Article article) {
        return articleService.updateArticle(id, article);
    }

    @DeleteMapping("/{id}")
    public Result<?> deleteArticle(@PathVariable Long id) {
        return articleService.deleteArticle(id);
    }

    @GetMapping("/{id}")
    public Result<?> getArticleById(@PathVariable Long id) {
        return articleService.getArticleById(id);
    }

    @GetMapping("/page")
    public Result<?> getArticlesByPage(
            @RequestParam(required = false) String title,
            @RequestParam(required = false) Integer status,
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return Result.success(articleService.getArticlesByPage(title, status, currentPage, size));
    }

    @PutMapping("/{id}/status")
    public Result<?> updateArticleStatus(@PathVariable Long id, @RequestParam Integer status) {
        return articleService.updateArticleStatus(id, status);
    }

    @DeleteMapping("/batch")
    public Result<?> deleteBatch(@RequestParam List<Long> ids) {
        return articleService.deleteBatch(ids);
    }


    /**
     * 添加评论
     * @param comment
     * @param articleId
     * @return
     */
    @PostMapping("/context")
    public Result addComment(@RequestBody Comment comment, Long articleId) {
        comment.setArticleId(articleId);
    	return articleService.addComment(comment);
    }

    /**
     * 获取文章的评论
     * @param articleId
     * @return
     */
    @GetMapping("/context")
    public Result getComments(Long articleId) {
        return articleService.getComments(articleId);
    }

    /**
     * 删除评论
     * @param commentId
     * @return
     */
    @DeleteMapping("/context")
    public Result deleteComment(Long commentId) {
        return articleService.deleteComment(commentId);
    }
}
