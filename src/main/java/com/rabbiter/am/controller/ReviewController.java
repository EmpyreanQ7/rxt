package com.rabbiter.am.controller;

import com.rabbiter.am.entity.Review;
import com.rabbiter.am.service.ReviewService;
import com.rabbiter.am.common.Result;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
/*这段代码是商品评价管理的控制器类，提供以下功能：

- [createReview](file://D:\Download\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\ReviewService.java#L33-L62)：创建新评价
- [updateReviewStatus](file://D:\Download\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\ReviewService.java#L64-L82)：更新评价状态
- [deleteReview](file://D:\Download\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\ReviewService.java#L84-L96)：删除评价
- [getReviewById](file://D:\Download\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\ReviewService.java#L98-L107)：根据ID获取评价
- [getReviewsByProductId](file://D:\Download\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\ReviewService.java#L109-L125)：根据商品ID获取评价列表
- [getReviewsByPage](file://D:\Download\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\ReviewService.java#L127-L164)：分页查询评价信息

通过@RestController注解提供RESTful API接口。*/
@RestController
@RequestMapping("/review")
public class ReviewController {
    private static final Logger LOGGER = LoggerFactory.getLogger(ReviewController.class);

    @Autowired
    private ReviewService reviewService;
    @PostMapping
    public Result<?> createReview(@RequestBody Review review) {
        return reviewService.createReview(review);
    }
    @PutMapping("/{id}/status")
    public Result<?> updateReviewStatus(@PathVariable Long id, @RequestParam Integer status) {
        return reviewService.updateReviewStatus(id, status);
    }
    @DeleteMapping("/{id}")
    public Result<?> deleteReview(@PathVariable Long id) {
        return reviewService.deleteReview(id);
    }
    @GetMapping("/{id}")
    public Result<?> getReviewById(@PathVariable Long id) {
        return reviewService.getReviewById(id);
    }
    @GetMapping("/product/{productId}")
    public Result<?> getReviewsByProductId(@PathVariable Long productId, @RequestParam(required = false) Integer status) {
        return reviewService.getReviewsByProductId(productId, status);
    }
    @GetMapping("/page")
    public Result<?> getReviewsByPage(
            @RequestParam(required = false) Long productId,
            @RequestParam(required = false) String productName,
            @RequestParam(required = false) Integer userId,
            @RequestParam(required = false) String username,
            @RequestParam(required = false) Long merchantId,
            @RequestParam(required = false) Integer status,
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return reviewService.getReviewsByPage(productId, productName,userId,username,merchantId, status, currentPage, size);
    }
}

