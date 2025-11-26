package com.rabbiter.am.controller;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.service.StatisticsService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;
/*这段代码是[StatisticsController](file://D:\Download\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\controller\StatisticsController.java#L13-L62)控制器类，用于处理各类统计相关的HTTP GET请求。它通过调用[StatisticsService](file://D:\BaiduNetdiskDownload\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\StatisticsService.java#L24-L347)服务层方法，获取不同维度（如订单、销售额、用户、商品等）的统计数据，并以统一的[Result](file://D:\BaiduNetdiskDownload\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\common\Result.java#L2-L63)格式返回结果。主要功能包括：
1. 获取商户月度订单与销售统计；
2. 获取用户订单与消费统计；
3. 获取年度用户增长统计；
4. 获取热销商品Top5及品类销售占比统计。

所有接口均通过日志记录请求信息，便于追踪和调试。*/
@RestController
@RequestMapping("/statistics")
public class StatisticsController {
    private static final Logger LOGGER = LoggerFactory.getLogger(StatisticsController.class);

    @Autowired
    private StatisticsService statisticsService;
    @GetMapping("/orders/monthly")
    public Result<?> getMonthlyOrderStatistics(@RequestParam(required = false) Long merchantId) {
        LOGGER.info("获取本月订单统计, merchantId: {}", merchantId);
        Map<String, Object> statistics = statisticsService.getMonthlyOrderStatistics(merchantId);
        return Result.success(statistics);
    }
    @GetMapping("/sales/monthly")
    public Result<?> getMonthlySalesStatistics(@RequestParam(required = false) Long merchantId) {
        LOGGER.info("获取本月销售额统计, merchantId: {}", merchantId);
        Map<String, Object> statistics = statisticsService.getMonthlySalesStatistics(merchantId);
        return Result.success(statistics);
    }
    @GetMapping("/user/orders")
    public Result<?> getUserOrderStatistics(@RequestParam Long userId) {
        LOGGER.info("获取用户订单统计, userId: {}", userId);
        Map<String, Object> statistics = statisticsService.getUserOrderStatistics(userId);
        return Result.success(statistics);
    }
    @GetMapping("/user/spending")
    public Result<?> getUserSpendingStatistics(@RequestParam Long userId) {
        LOGGER.info("获取用户消费统计, userId: {}", userId);
        Map<String, Object> statistics = statisticsService.getUserSpendingStatistics(userId);
        return Result.success(statistics);
    }
    @GetMapping("/users/yearly")
    public Result<?> getYearlyUserStatistics() {
        LOGGER.info("获取年度用户统计");
        Map<String, Object> statistics = statisticsService.getYearlyUserStatistics();
        return Result.success(statistics);
    }
    @GetMapping("/products/top5")
    public Result<?> getTopSellingProducts() {
        LOGGER.info("获取热销商品Top5统计");
        Map<String, Object> statistics = statisticsService.getTopSellingProducts();
        return Result.success(statistics);
    }
    @GetMapping("/category/sales")
    public Result<?> getCategorySalesStatistics() {
        LOGGER.info("获取品类销售占比统计");
        Map<String, Object> statistics = statisticsService.getCategorySalesStatistics();
        return Result.success(statistics);
    }
}
