package com.rabbiter.am.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
/* 用户密码修改 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class UserPasswordUpdate {
    private String oldPassword; // 旧密�?
    private String newPassword; // 新密�?
}
