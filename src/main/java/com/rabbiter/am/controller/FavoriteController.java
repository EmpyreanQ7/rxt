package com.rabbiter.am.controller;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.Favorite;
import com.rabbiter.am.service.FavoriteService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
/*这段代码是Spring Boot的CategoryController控制器类，用于处理商品分类相关的RESTful API请求。主要功能包括：

1. **增删改查操作**：提供创建、更新、删除、按ID查询分类接口
2. **分页查询**：支持按名称模糊查询并分页返回分类列表
3. **批量删除**：支持传入多个ID进行批量删除操作
4. **获取全部数据**：提供获取所有分类的接口

通过@Autowired注入CategoryService实现具体业务逻辑。*/
@RestController
@RequestMapping("/favorite")
public class FavoriteController {
    private static final Logger LOGGER = LoggerFactory.getLogger(FavoriteController.class);

    @Autowired
    private FavoriteService favoriteService;
    @PostMapping
    public Result<?> createFavorite(@RequestBody Favorite favorite) {
        return favoriteService.createFavorite(favorite);
    }
    @PutMapping("/{userId}/{productId}/status")
    public Result<?> updateFavoriteStatus(@PathVariable Long userId, @PathVariable Long productId, @RequestParam Integer status) {
        return favoriteService.updateFavoriteStatus(userId, productId, status);
    }
    @DeleteMapping("/{id}")
    public Result<?> deleteFavorite(@PathVariable Long id) {
        return favoriteService.deleteFavorite(id);
    }
    @GetMapping("/{id}")
    public Result<?> getFavoriteById(@PathVariable Long id) {
        return favoriteService.getFavoriteById(id);
    }
    @GetMapping("/user/{userId}")
    public Result<?> getFavoritesByUserId(@PathVariable Long userId) {
        return favoriteService.getFavoritesByUserId(userId);
    }
    @GetMapping("/page")
    public Result<?> getFavoritesByPage(
            @RequestParam(required = false) Long userId,
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return favoriteService.getFavoritesByPage(userId, currentPage, size);
    }
    @DeleteMapping("/batch")
    public Result<?> deleteBatch(@RequestParam List<Long> ids) {
        return favoriteService.deleteBatch(ids);
    }
}
