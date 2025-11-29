package com.rabbiter.am.service;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.entity.PageQueryParam;
import com.rabbiter.am.entity.PageResult;
import com.rabbiter.am.entity.Reserve;

public interface ReserveService {
    void add(Reserve reserve);

    void delete(Integer id);

    void update(Reserve reserve);

    Reserve getById(Integer id);

    PageResult<Reserve> pageReserve(PageQueryParam pageQueryParam);

    void accpet(Integer id);
}
