package com.rabbiter.am.controller;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.Address;
import com.rabbiter.am.service.AddressService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
/*这段代码是Spring Boot的地址管理控制器，提供RESTful API接口：
功能：处理地址的增删改查操作
主要接口：
POST /address：创建地址
PUT /address/{id}：更新指定ID地址
DELETE /address/{id}：删除指定ID地址
GET /address/{id}：获取指定ID地址
GET /address/user/{userId}：获取用户的所有地址
GET /address/page：分页查询地址列表
DELETE /address/batch：批量删除地址
通过@Autowired注入AddressService实现业务逻辑处理。*/
@RestController
@RequestMapping("/address")
public class AddressController {
    private static final Logger LOGGER = LoggerFactory.getLogger(AddressController.class);

    @Autowired
    private AddressService addressService;

    @PostMapping
    public Result<?> createAddress(@RequestBody Address address) {
        return addressService.createAddress(address);
    }

    @PutMapping("/{id}")
    public Result<?> updateAddress(@PathVariable Long id, @RequestBody Address address) {
        return addressService.updateAddress(id, address);
    }

    @DeleteMapping("/{id}")
    public Result<?> deleteAddress(@PathVariable Long id) {
        return addressService.deleteAddress(id);
    }

    @GetMapping("/{id}")
    public Result<?> getAddressById(@PathVariable Long id) {
        return addressService.getAddressById(id);
    }

    @GetMapping("/user/{userId}")
    public Result<?> getAddressesByUserId(@PathVariable Long userId) {
        return addressService.getAddressesByUserId(userId);
    }

    @GetMapping("/page")
    public Result<?> getAddressesByPage(
            @RequestParam(required = false) Long userId,
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return addressService.getAddressesByPage(userId, currentPage, size);
    }

    @DeleteMapping("/batch")
    public Result<?> deleteBatch(@RequestParam List<Long> ids) {
        return addressService.deleteBatch(ids);
    }
}
