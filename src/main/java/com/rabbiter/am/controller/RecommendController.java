package com.rabbiter.am.controller;

import com.rabbiter.am.common.Result;
import com.rabbiter.am.service.RecommendService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
/*这段代码是推荐系统的控制器类，主要功能包括：

1. **获取用户推荐**：通过`@GetMapping("/user/{userId}")`处理GET请求，根据用户ID生成个性化推荐内容

2. **更新推荐数据**：通过`@PostMapping("/update")`处理POST请求，调用服务层更新推荐算法所需的数据

该控制器使用Spring框架实现RESTful API，通过@Autowired注入推荐服务，并使用Slf4j进行日志记录。*/
@RestController
@RequestMapping("/recommend")
public class RecommendController {
    private static final Logger LOGGER = LoggerFactory.getLogger(RecommendController.class);

    @Autowired
    private RecommendService recommendService;
    @GetMapping("/user/{userId}")
    public Result<?> getRecommendations(@PathVariable Long userId) {
        return recommendService.generateRecommendations(userId);
    }
    @PostMapping("/update")
    public Result<?> updateRecommendations() {
        recommendService.updateRecommendations();
        return Result.success();
    }
}
