package com.rabbiter.am.controller;

import com.rabbiter.am.entity.StockIn;
import com.rabbiter.am.entity.StockOut;
import com.rabbiter.am.common.Result;
import com.rabbiter.am.service.StockService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
/*这段代码是[StockController](file://D:\Download\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\controller\StockController.java#L8-L60)类，用于处理库存出入库相关的HTTP请求。主要功能包括：
1. 创建入库/出库记录；
2. 分页查询入库/出库列表，支持多种筛选条件；
3. 作废或删除指定的入库/出库记录。
所有操作通过调用[StockService](file://D:\Download\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\StockService.java#L20-L291)实现业务逻辑，并返回封装在[Result](file://D:\BaiduNetdiskDownload\R053-AgriculturalMarket\源代码\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\common\Result.java#L2-L63)对象中的结果。*/
@RestController
@RequestMapping("/stock")
public class StockController {

    @Autowired
    private StockService stockService;
    @PostMapping("/in")
    public Result<?> createStockIn(@RequestBody StockIn stockIn) {
        return stockService.createStockIn(stockIn);
    }
    @PostMapping("/out")
    public Result<?> createStockOut(@RequestBody StockOut stockOut) {
        return stockService.createStockOut(stockOut);
    }
    @GetMapping("/in/list")
    public Result<?> getStockInList(
            @RequestParam(required = false) Long productId,
            @RequestParam(required = false) String supplier,
            @RequestParam(required = false) Integer status,
            @RequestParam(required = false) Long operatorId,
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return Result.success(stockService.getStockInList(productId, supplier, status, operatorId, currentPage, size));
    }
    @GetMapping("/out/list")
    public Result<?> getStockOutList(
            @RequestParam(required = false) Long productId,
            @RequestParam(required = false) Integer type,
            @RequestParam(required = false) Integer status,
            @RequestParam(required = false) Long operatorId,
            @RequestParam(required = false) String customerName,
            @RequestParam(required = false) String orderNo,
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return Result.success(stockService.getStockOutList(productId, type, status, operatorId, customerName, orderNo, currentPage, size));
    }
    @PutMapping("/in/{id}/invalidate")
    public Result<?> invalidateStockIn(@PathVariable Long id) {
        return stockService.invalidateStockIn(id);
    }
    @PutMapping("/out/{id}/invalidate")
    public Result<?> invalidateStockOut(@PathVariable Long id) {
        return stockService.invalidateStockOut(id);
    }
    @DeleteMapping("/in/{id}")
    public Result<?> deleteStockIn(@PathVariable Long id) {
        return stockService.deleteStockIn(id);
    }
    @DeleteMapping("/out/{id}")
    public Result<?> deleteStockOut(@PathVariable Long id) {
        return stockService.deleteStockOut(id);
    }
}
