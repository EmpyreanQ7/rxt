package com.rabbiter.am.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import com.rabbiter.am.entity.Order;

@Mapper
public interface OrderMapper extends BaseMapper<Order> {
}
