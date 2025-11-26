package com.rabbiter.am.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rabbiter.am.entity.Article;
import org.apache.ibatis.annotations.Mapper;
/*这段代码是一个MyBatis-Plus的Mapper接口，用于操作Article实体类的数据。
它继承了BaseMapper接口，自动获得了基本的增删改查方法，无需手动编写SQL语句。
@Mapper注解标识这是一个MyBatis映射器接口。*/
@Mapper
public interface ArticleMapper extends BaseMapper<Article> {
}
