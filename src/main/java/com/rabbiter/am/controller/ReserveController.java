package com.rabbiter.am.controller;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.PageQueryParam;
import com.rabbiter.am.entity.PageResult;
import com.rabbiter.am.entity.Reserve;
import com.rabbiter.am.service.ReserveService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("/reserve")
public class ReserveController {

    @Resource
    private ReserveService reserveService;

    /**
     * 添加预约
     *
     * @return
     */
    @PostMapping("/add")
    public Result add(@RequestBody Reserve reserve) {
        reserveService.add(reserve);
        return Result.success();
    }

    /**
     * 删除预约
     *
     * @param id
     * @return
     */
    @DeleteMapping("/delete")
    public Result delete(Integer id) {
        reserveService.delete(id);
        return Result.success();
    }


    /**
     * 修改预约
     *
     * @param reserve
     * @return
     */
    @PutMapping("/update")
    public Result update(@RequestBody Reserve reserve) {
        if (reserve.getStatus() == 1) {
            return Result.error("-1", "该预约已被受理，不可修改！！！");
        }
        reserveService.update(reserve);
        return Result.success();
    }

    /**
     * 获取预约信息
     *
     * @param id
     * @return
     */
    @GetMapping("/{id}")
    public Result getById(@PathVariable Integer id) {
        Reserve reserve = reserveService.getById(id);
        return Result.success(reserve);
    }

    /**
     * 获取当前用户预约列表
     *
     * @param pageQueryParam
     * @return
     */
    @GetMapping("/PersonalReserve")
    public Result pagePersonalReserve(PageQueryParam pageQueryParam) {
        PageResult<Reserve> pageResult = reserveService.pageReserve(pageQueryParam);
        return Result.success(pageResult);
    }

    /**
     * 接受预约
     *
     * @param id
     * @return
     */
    @PutMapping("/accept")
    public Result accept(Integer id) {
        reserveService.accpet(id);
        return Result.success();
    }


}
