package com.rabbiter.am.service;

import org.springframework.stereotype.Service;

import javax.annotation.Resource;

@Service
public class ReserveServiceImpl implements ReserveService{
    @Resource
    private ReserveMapper reserveMapper;
}
