package com.rabbiter.am.mapper;

import com.rabbiter.am.entity.PageQueryParam;
import com.rabbiter.am.entity.Reserve;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface ReserveMapper {
    @Insert("insert into reserve(requester_id, responder_id, content, create_time, update_time) values(#{requesterId}, #{responderId}, #{content}, #{createdAt}, #{updatedAt})")
    void add(Reserve reserve);

    @Delete("delete from reserve where id = #{id}")
    void delete(Integer id);


    void update(Reserve reserve);

    @Select("select * from reserve where id = #{id}")
    Reserve getById(Integer id);

    List<Reserve> pageReserve(PageQueryParam pageQueryParam, Long id);

    @Select("update reserve set status = 1, responder_id = #{id1} where id = #{id}")
    void accpet(@Param("id") Integer id,@Param("id1") Long id1);
}
