package com.rabbiter.am.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rabbiter.am.entity.Cart;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface CartMapper extends BaseMapper<Cart> {
    int deleteBatchIds(@Param("ids") List<Long> ids);
}
