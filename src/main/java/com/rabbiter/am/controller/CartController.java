package com.rabbiter.am.controller;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.Cart;
import com.rabbiter.am.service.CartService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
/*这段代码是购物车功能的控制器类，负责处理购物车相关HTTP请求：

- `@RestController`标识为RESTful控制器
- `@RequestMapping("/cart")`设置统一路径前缀
- 提供添加、更新、删除单个/批量商品，查询用户购物车，分页查询等功能
- 通过[CartService](file://D:\Download\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\CartService.java#L20-L193)调用具体业务逻辑
- 使用`Result<?>`统一封装返回结果
- 集成日志记录功能*/
@RestController
@RequestMapping("/cart")
public class CartController {
    private static final Logger LOGGER = LoggerFactory.getLogger(CartController.class);

    @Autowired
    private CartService cartService;
    @PostMapping
    public Result<?> addToCart(@RequestBody Cart cart) {
        return cartService.addToCart(cart);
    }
    @PutMapping("/{id}")
    public Result<?> updateCartItem(@PathVariable Long id, @RequestParam Integer quantity) {
        return cartService.updateCartItem(id, quantity);
    }
    @DeleteMapping("/{id}")
    public Result<?> deleteCartItem(@PathVariable Long id) {
        return cartService.deleteCartItem(id);
    }
    @GetMapping("/user/{userId}")
    public Result<?> getCartByUserId(@PathVariable Long userId) {
        return cartService.getCartByUserId(userId);
    }
    @DeleteMapping("/clear/{userId}")
    public Result<?> clearCart(@PathVariable Long userId) {
        return cartService.clearCart(userId);
    }
    @GetMapping("/page")
    public Result<?> getCartByPage(
            @RequestParam(required = false) Long userId,
            @RequestParam(required = false) String productName,
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return cartService.getCartByPage(userId, productName, currentPage, size);
    }
    @DeleteMapping("/batch")
    public Result<?> deleteBatch(@RequestParam List<Long> ids) {
        return cartService.deleteBatch(ids);
    }
}
