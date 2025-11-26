package com.rabbiter.am.mapper;


import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rabbiter.am.entity.User;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UserMapper extends BaseMapper<User> {
}
