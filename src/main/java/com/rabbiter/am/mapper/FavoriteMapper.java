package com.rabbiter.am.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rabbiter.am.entity.Favorite;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface FavoriteMapper extends BaseMapper<Favorite> {
}
