package com.rabbiter.am.controller;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.Reserve;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;

@RestController
@RequestMapping("/reserve")
public class ReserveController {

    @Resource
    private ReserveService reserveService;
    /**
     * 添加预约
     * @return
     */
    @PostMapping("/add")
    public Result add(@RequestBody Reserve reserve) {

        return Result.success();
    }
}
