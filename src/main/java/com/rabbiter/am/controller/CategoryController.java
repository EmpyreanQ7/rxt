package com.rabbiter.am.controller;

import com.rabbiter.am.entity.Category;
import com.rabbiter.am.common.Result;
import com.rabbiter.am.service.CategoryService;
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
@RequestMapping("/category")
public class CategoryController {
    private static final Logger LOGGER = LoggerFactory.getLogger(CategoryController.class);

    @Autowired
    private CategoryService categoryService;
    @PostMapping
    public Result<?> createCategory(@RequestBody Category category) {
        return categoryService.createCategory(category);
    }
    @PutMapping("/{id}")
    public Result<?> updateCategory(@PathVariable Long id, @RequestBody Category category) {
        return categoryService.updateCategory(id, category);
    }
    @DeleteMapping("/{id}")
    public Result<?> deleteCategory(@PathVariable Long id) {
        return categoryService.deleteCategory(id);
    }
    @GetMapping("/{id}")
    public Result<?> getCategoryById(@PathVariable Long id) {
        return categoryService.getCategoryById(id);
    }
    @GetMapping("/page")
    public Result<?> getCategoriesByPage(
            @RequestParam(required = false) String name,
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return categoryService.getCategoriesByPage(name, currentPage, size);
    }
    @GetMapping("/all")
    public Result<?> getAllCategories() {
        return categoryService.getAllCategories();
    }
    @DeleteMapping("/batch")
    public Result<?> deleteBatch(@RequestParam List<Long> ids) {
        return categoryService.deleteBatch(ids);
    }
}
