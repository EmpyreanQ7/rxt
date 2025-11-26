package com.rabbiter.am.controller;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.Order;
import com.rabbiter.am.mapper.OrderMapper;
import com.rabbiter.am.service.OrderService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
/*这段代码是订单管理的控制器类，提供创建、更新、删除、查询订单等RESTful接口。
主要功能包括：下单、支付、退款、修改地址、分页查询、批量删除等操作，
并通过[OrderService](file://D:\Download\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\OrderService.java#L23-L446)处理业务逻辑，[OrderMapper](file://D:\BaiduNetdiskDownload\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\mapper\OrderMapper.java#L6-L8)进行数据访问。*/
@RestController
@RequestMapping("/order")
public class OrderController {
    private static final Logger LOGGER = LoggerFactory.getLogger(OrderController.class);

    @Autowired
    private OrderService orderService;
    @Autowired
    private OrderMapper orderMapper;
    @PostMapping
    public Result<?> createOrder(@RequestBody Order order) {
        return orderService.createOrder(order);
    }
    @PutMapping("/{id}/status")
    public Result<?> updateOrderStatus(@PathVariable Long id, @RequestParam Integer status) {
        return orderService.updateOrderStatus(id, status);
    }
    @PutMapping("/{id}/pay")
    public Result<?> pay(@PathVariable Long id) {
        return orderService.payOrder(id);
    }
    @DeleteMapping("/{id}")
    public Result<?> deleteOrder(@PathVariable Long id) {
        return orderService.deleteOrder(id);
    }
    @GetMapping("/{id}")
    public Result<?> getOrderById(@PathVariable Long id) {
        return orderService.getOrderById(id);
    }
    @GetMapping("/user/{userId}")
    public Result<?> getOrdersByUserId(@PathVariable Long userId) {
        return orderService.getOrdersByUserId(userId);
    }
    @GetMapping("/page")
    public Result<?> getOrdersByPage(
            @RequestParam(required = false) Long userId,
            @RequestParam(required = false) Long id,
            @RequestParam(required = false) String status,

            @RequestParam(required = false) Long merchantId,
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return orderService.getOrdersByPage(userId, id,status,merchantId, currentPage, size);
    }
    @PostMapping("/{id}/refund")
    public Result<?> refundOrder(@PathVariable Long id, @RequestParam String reason) {
        return orderService.refundOrder(id, reason);
    }
    @DeleteMapping("/batch")
    public Result<?> deleteBatch(@RequestParam List<Long> ids) {
        return orderService.deleteBatch(ids);
    }
    @PutMapping("/{id}/address")
    public Result<?> updateOrderAddress(
            @PathVariable Long id,
            @RequestParam String name,
            @RequestParam String address,
            @RequestParam String phone) {
        return orderService.updateOrderAddress(name,id, address, phone);
    }
    // 更新订单信息
    @PutMapping("/{id}")
    public Result<?> updateOrder(
            @PathVariable Long id,
            @RequestBody Order order) {
        return orderService.updateOrder(id, order);
    }
    @GetMapping("/{id}/logistics")
    public Result<?> getOrderLogistics(@PathVariable Long id) {
        return orderService.getOrderLogistics(id);
    }
    @PutMapping("/{id}/handle-refund")
    public Result<?> handleRefund(
            @PathVariable Long id,
            @RequestParam Integer status,
            @RequestParam String remark) {
        return orderService.handleRefund(id, status, remark);
    }

    /**
     * 获取订单状态
     */
    @GetMapping("/{id}/status")
    public Result<Integer> getOrderStatus(@PathVariable Long id) {
        // 查询订单
        Order order = orderMapper.selectById(id);
        if (order == null) {
            return Result.error("-1","订单不存在");
        }
        // 返回订单状态
        return Result.success(order.getStatus());
    }
}
