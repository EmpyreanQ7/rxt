package com.rabbiter.am.controller;

import com.rabbiter.am.entity.Logistics;
import com.rabbiter.am.common.Result;
import com.rabbiter.am.service.LogisticsService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
/*这段代码是物流管理的控制器类，提供创建、更新状态、删除、查询物流信息等接口。
支持按ID、订单ID查询，分页查询及批量删除功能。*/
@RestController
@RequestMapping("/logistics")
public class LogisticsController {
    private static final Logger LOGGER = LoggerFactory.getLogger(LogisticsController.class);

    @Autowired
    private LogisticsService logisticsService;
    @PostMapping
    public Result<?> createLogistics(@RequestBody Logistics logistics) {
        return logisticsService.createLogistics(logistics);
    }
    @PutMapping("/{id}/status")
    public Result<?> updateLogisticsStatus(@PathVariable Long id, @RequestParam Integer status) {
        return logisticsService.updateLogisticsStatus(id, status);
    }
    @DeleteMapping("/{id}")
    public Result<?> deleteLogistics(@PathVariable Long id) {
        return logisticsService.deleteLogistics(id);
    }
    @GetMapping("/{id}")
    public Result<?> getLogisticsById(@PathVariable Long id) {
        return logisticsService.getLogisticsById(id);
    }
    @GetMapping("/order/{orderId}")
    public Result<?> getLogisticsByOrderId(@PathVariable Long orderId) {
        return logisticsService.getLogisticsByOrderId(orderId);
    }
    @GetMapping("/page")
    public Result<?> getLogisticsByPage(
            @RequestParam(required = false) Long orderId,
            @RequestParam(required = false) Long merchantId,
            @RequestParam(required = false) Integer status,
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return logisticsService.getLogisticsByPage(orderId, merchantId, status, currentPage, size);
    }
    @DeleteMapping("/batch")
    public Result<?> deleteBatch(@RequestParam List<Long> ids) {
        return logisticsService.deleteBatch(ids);
    }
    @PutMapping("/{id}/sign")
    public Result<?> signLogistics(@PathVariable Long id) {
        return logisticsService.signLogistics(id);
    }
}
