package com.rabbiter.am.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.User;
import com.rabbiter.am.entity.UserPasswordUpdate;
import com.rabbiter.am.service.UserService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
/*这个Java代码是一个RESTful API控制器，用于管理用户相关的操作。

## 主要功能

- **`@RestController`**: 标记为REST控制器，处理HTTP请求并返回JSON格式响应
- **`@RequestMapping("/user")`**: 设置基础URL路径为`/user`

## 核心API端点

### 用户查询接口
- **`GET /{id}`**: 根据用户ID获取用户信息
- **`GET /username/{username}`**: 根据用户名获取用户信息
- **`GET /role/{role}`**: 根据角色获取用户列表
- **`GET /page`**: 分页获取用户列表，支持按用户名、姓名、角色、状态筛选
- **`GET`**: 获取所有用户列表

### 用户认证接口
- **`POST /login`**: 用户登录验证
- **`GET /forget`**: 忘记密码功能，通过邮箱重置密码

### 用户管理接口
- **`POST /add`**: 创建新用户，检查用户名和邮箱唯一性
- **`PUT /{id}`**: 更新用户信息
- **`PUT /password/{id}`**: 更新用户密码
- **`DELETE /delete/{id}`**: 根据ID删除单个用户，检查关联数据
- **`DELETE /deleteBatch`**: 批量删除用户，检查关联数据

## 依赖组件

- **[UserService](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\UserService.java#L21-L235)**: 用户业务逻辑服务层
- **[Result](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\common\Result.java#L2-L63)**: 统一响应结果封装类
- **[User](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\entity\User.java#L10-L27)**: 用户实体类
- **[UserPasswordUpdate](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\entity\UserPasswordUpdate.java#L6-L12)**: 用户密码更新实体类
- **[LOGGER](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\\util\FileUtil.java#L16-L16)**: 日志记录器

## 特色功能

1. **完整的CRUD操作**: 提供用户增删改查完整功能
2. **数据验证**: 创建用户时检查用户名和邮箱重复
3. **关联数据保护**: 删除用户时检查是否有关联的商家和库存数据
4. **分页支持**: 支持用户列表分页查询
5. **统一响应格式**: 所有接口返回统一的[Result](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\common\Result.java#L2-L63)对象格式*/
@RestController
@RequestMapping("/user")
public class UserController {
    private static final Logger LOGGER = LoggerFactory.getLogger(UserController.class);
    @Autowired
    private UserService userService;
    @GetMapping("/{id}")
    public Result<?> getUserById(@PathVariable int id) {
        User user = userService.getUserById(id);
        if (user != null) {
            return Result.success(user);
        } else {
            return Result.error("-1", "未找到用户");
        }
    }
    @GetMapping("/username/{username}")
    public Result<?> getUserByUsername(@PathVariable String username) {
        User user = userService.getByUsername(username);
        if (user != null) {
            return Result.success(user);
        } else {
            return Result.error("-1", "未找到用户");
        }
    }
    @PostMapping("/login")
    public Result<?> login(@RequestBody User user) {
        //处理登录逻辑
        return userService.login(user);

    }
    @PutMapping("/password/{id}")
    public Result<?> updatePassword(@PathVariable int id, @RequestBody UserPasswordUpdate userPasswordUpdate) {
        boolean success = userService.updatePassword(id, userPasswordUpdate);
        if (success) {
            return Result.success();
        } else {
            return Result.error("-1", "密码修改失败");
        }
    }
    @GetMapping("/forget")
    public Result<?> forgetPassword(@RequestParam String email, @RequestParam String newPassword) {
        boolean success = userService.forgetPassword(email, newPassword);
        if (success) {
            return Result.success();
        } else {
            return Result.error("-1", "忘记密码操作失败");
        }
    }
    @GetMapping("/page")
    public Result<?> getUsersByPage(
            @RequestParam(defaultValue = "") String username,
            @RequestParam(defaultValue = "") String name,
            @RequestParam(defaultValue = "") String role,
            @RequestParam(defaultValue = "") String status,

            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        Page<User> page = userService.getUsersByPage(username, name, role, status, currentPage, size);
        return Result.success(page);
    }
    @GetMapping("/role/{role}")
    public Result<?> getUserByRole(@PathVariable String role) {
        List<User> users = userService.getUserByRole(role);
        if (users != null && !users.isEmpty()) {
            return Result.success(users);
        } else {
            return Result.error("-1", "未找到该角色的用户");
        }
    }
    @DeleteMapping("/deleteBatch")
    public Result<?> deleteBatch(@RequestParam List<Integer> ids) {
        Integer res = userService.deleteBatch(ids);
        if (res>0) {
            return Result.success();
        } else {
            if(res==-1)return Result.error("-1", "删除失败,请检查关联商家");
            if(res==-2)return Result.error("-2","删除失败，请检查关联库存");
            return Result.error("-1", "删除失败");
        }
    }
    @GetMapping
    public Result<?> getAllUsers() {
        List<User> users = userService.getAllUsers();
        if (users != null && !users.isEmpty()) {
            return Result.success(users);
        } else {
            return Result.error("-1", "未找到用户");
        }
    }
    @PostMapping("/add")
    public Result<?> createUser(@RequestBody User user) {
        int res = userService.createUser(user);
        if (res == -1) return Result.error("-1", "用户名已存在");
        if (res == -2) return Result.error("-1", "邮箱已存在！");
        if (res > 0) {
            return Result.success(user);
        } else {
            return Result.error("-1", "创建用户失败");
        }
    }
    @PutMapping("/{id}")
    public Result<?> updateUser(@PathVariable Long id, @RequestBody User user) {
        boolean success = userService.updateUser(id, user);
        if (success) {
            return Result.success(user);
        } else {
            return Result.error("-1", "更新失败");
        }
    }
    @DeleteMapping("/delete/{id}")
    public Result<?> deleteUserById(@PathVariable int id) {
        Integer res = userService.deleteUserById(id);
        if (res>0) {
            return Result.success();
        } else {
            LOGGER.info("delete res:{}",res);
            if(res==-1)return Result.error("-1", "删除失败,请检查关联商家");
            if(res==-2)return Result.error("-2","删除失败，请检查关联库存");
            return Result.error("-1", "删除失败");
        }
    }
}
