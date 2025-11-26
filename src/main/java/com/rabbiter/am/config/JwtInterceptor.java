package com.rabbiter.am.config;


import com.auth0.jwt.JWT;
import com.auth0.jwt.JWTVerifier;
import com.auth0.jwt.algorithms.Algorithm;
import com.auth0.jwt.exceptions.JWTVerificationException;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.rabbiter.am.entity.User;
import com.rabbiter.am.service.UserService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;
/*这个Java代码是一个JWT拦截器，用于Spring Boot应用中的请求认证。

## 主要功能

- **`@Component`**: 标记为Spring组件，可被自动扫描和注入
- **实现`HandlerInterceptor`接口**: 拦截HTTP请求进行预处理

## 核心处理逻辑

1. **Token获取**:
   - 优先从请求头[token](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\entity\User.java#L25-L26)字段获取
   - 如果没有则从请求参数[token](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\entity\User.java#L25-L26)获取
   - 如果都不存在则返回401状态码和"Token缺失"错误信息

2. **用户验证**:
   - 使用`JWT.decode(token)`解析token获取用户ID
   - 通过`userService.getUserById()`根据ID获取用户信息
   - 如果用户不存在则返回401状态码和"User not found"错误信息

3. **Token验证**:
   - 使用`JWT.require(Algorithm.HMAC256(user.getPassword()))`创建验证器
   - 以用户密码作为密钥验证token有效性
   - 如果验证失败则返回401状态码和"token认证失败，重新登录！"错误信息

4. **成功处理**:
   - 验证成功后记录日志并允许请求继续执行

## 依赖组件

- `auth0`库用于JWT编解码
- [UserService](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\service\UserService.java#L21-L235)用于获取用户信息
- [LOGGER](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\\util\FileUtil.java#L16-L16)用于记录日志信息*/

@Component
public class JwtInterceptor implements HandlerInterceptor {
    public static final Logger LOGGER = LoggerFactory.getLogger(HandlerInterceptor.class);
    @Resource
    private UserService userService;

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        String token = request.getHeader("token");
        if (StringUtils.isBlank(token)) {
            token = request.getParameter("token");
        }
        if (StringUtils.isBlank(token)) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED); // 401状态码
            response.getWriter().print("Token缺失"); // 返回错误信息
            return false;
        }

        User user = null;
        try {
            String userId = JWT.decode(token).getAudience().get(0);
            user = userService.getUserById(Integer.parseInt(userId));
        } catch (Exception e) {
            String errMsg = "token失效，重新登录！";
            LOGGER.error(errMsg + " ,token=" + token, e);
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.getWriter().print(errMsg); // 返回错误信息
            return false;
        }
        if (user == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.getWriter().print("User not found");
            return false;
        }
        try {
            JWTVerifier jwtVerifier = JWT.require(Algorithm.HMAC256(user.getPassword())).build();
            jwtVerifier.verify(token);
        } catch (JWTVerificationException e) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.getWriter().print("token认证失败，重新登录！");
            return false;
        }
        LOGGER.info("验证成功，允许放行。{}",user);
        return HandlerInterceptor.super.preHandle(request, response, handler);
    }
}
