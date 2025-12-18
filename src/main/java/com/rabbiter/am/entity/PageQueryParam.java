package com.rabbiter.am.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class PageQueryParam {
    private Integer page;
    private Integer pageSize;
    private String key;
}
