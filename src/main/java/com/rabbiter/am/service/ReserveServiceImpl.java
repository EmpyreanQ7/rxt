package com.rabbiter.am.service;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.rabbiter.am.entity.PageQueryParam;
import com.rabbiter.am.entity.PageResult;
import com.rabbiter.am.entity.Reserve;
import com.rabbiter.am.mapper.ReserveMapper;
import com.rabbiter.am.util.JwtTokenUtils;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class ReserveServiceImpl implements ReserveService{
    @Resource
    private ReserveMapper reserveMapper;

    @Override
    public void add(Reserve reserve) {
        reserve.setCreatedAt(Timestamp.valueOf(LocalDateTime.now()));
        reserve.setRequesterId(JwtTokenUtils.getCurrentUser().getId());
        reserveMapper.add(reserve);
    }

    @Override
    public void delete(Integer id) {
        reserveMapper.delete(id);
    }


    @Override
    public void update(Reserve reserve) {
        JwtTokenUtils.getCurrentUser();
        reserve.setRequesterId(JwtTokenUtils.getCurrentUser().getId());
        reserve.setUpdatedAt(Timestamp.valueOf(LocalDateTime.now()));
        reserveMapper.update(reserve);
    }

    @Override
    public Reserve getById(Integer id) {
        return reserveMapper.getById(id);
    }

    @Override
    public PageResult<Reserve> pageReserve(PageQueryParam pageQueryParam) {
        Long id = JwtTokenUtils.getCurrentUser().getId();
        PageHelper.startPage(pageQueryParam.getPage(),pageQueryParam.getPageSize());
        List<Reserve> reserveList = reserveMapper.pageReserve(pageQueryParam, id);
        Page<Reserve> page = (Page<Reserve>)  reserveList;
        return new PageResult<>(page.getTotal(),page.getResult());
    }

    @Override
    public void accpet(Integer id) {
        Reserve reserve = reserveMapper.getById(id);
        reserve.setStatus(1);
        Long id1 = JwtTokenUtils.getCurrentUser().getId();
        reserve.setResponderId(id1);
        reserve.setUpdatedAt(Timestamp.valueOf(LocalDateTime.now()));
        reserveMapper.update(reserve);
    }
}
