package com.rabbiter.am.controller;

import com.rabbiter.am.entity.CarouselItem;
import com.rabbiter.am.common.Result;
import com.rabbiter.am.service.CarouselItemService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
/*这段代码是轮播图项的控制器类，提供RESTful API接口：

- `@RestController`标识为控制器，`@RequestMapping("/carousel")`设置基础路径
- 通过@Autowired注入CarouselItemService服务层
- 提供增(create)、改(update)、删(delete)、查(get)等CRUD操作
- 支持根据ID获取单个轮播项、获取所有激活的轮播项、分页查询轮播项列表
- 使用Result统一返回结果格式*/

@RestController
@RequestMapping("/carousel")
public class CarouselItemController {
    private static final Logger LOGGER = LoggerFactory.getLogger(CarouselItemController.class);

    @Autowired
    private CarouselItemService carouselItemService;
    @PostMapping
    public Result<?> createCarouselItem(@RequestBody CarouselItem carouselItem) {
        return carouselItemService.createCarouselItem(carouselItem);
    }
    @PutMapping("/{id}")
    public Result<?> updateCarouselItem(@PathVariable Long id, @RequestBody CarouselItem carouselItem) {
        return carouselItemService.updateCarouselItem(id, carouselItem);
    }
    @DeleteMapping("/{id}")
    public Result<?> deleteCarouselItem(@PathVariable Long id) {
        return carouselItemService.deleteCarouselItem(id);
    }
    @GetMapping("/{id}")
    public Result<?> getCarouselItemById(@PathVariable Long id) {
        return carouselItemService.getCarouselItemById(id);
    }
    @GetMapping("/active")
    public Result<?> getActiveCarouselItems() {
        return carouselItemService.getActiveCarouselItems();
    }
    @GetMapping("/page")
    public Result<?> getCarouselItemsByPage(
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return carouselItemService.getCarouselItemsByPage(currentPage, size);
    }
}
