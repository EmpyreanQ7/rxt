package com.rabbiter.am.enumClass;
/*  这个Java代码定义了一个名为 [AccountStatus](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\enumClass\AccountStatus.java#L1-L23) 的枚举类，用于表示账户状态。

## 枚举详情

- **DISABLED(0)**: 表示禁用状态，数值为0
- **ENABLED(1)**: 表示启用状态，数值为1

## 主要特性

- **私有字段**: 每个枚举常量都有一个 [value](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\enumClass\AccountStatus.java#L5-L5) 字段存储其数值
- **构造函数**: [AccountStatus(int value)](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\enumClass\AccountStatus.java#L7-L9) 用于初始化每个状态的数值
- **获取器方法**: [getValue()](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\enumClass\AccountStatus.java#L11-L13) 返回状态的数值
- **静态转换器**: [fromValue(int value)](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\enumClass\AccountStatus.java#L15-L22) 根据数值返回对应的枚举常量

## 功能说明

[fromValue](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\enumClass\AccountStatus.java#L15-L22) 方法会遍历所有 [AccountStatus](file://D:\AgriculturalMarket\AgriculturalMarketApi%20-%20idea\src\main\java\com\rabbiter\am\enumClass\AccountStatus.java#L1-L23) 枚举值并匹配提供的数值。如果找到匹配项，则返回对应的枚举常量；如果没有找到匹配项，则抛出 `IllegalArgumentException` 异常，提示信息为"未知的账号状? "加上该数值。

这个枚举提供了一种类型安全的方式来处理账户状态，并且可以在数值和枚举常量之间轻松转换。*/

public enum FileType {
    // 文本文件
    TXT("text"),
    // PDF文件
    PDF("pdf"),
    // 图像文件
    IMG("img"),

    // 音频文件
    AUDIO("audio"),
    VIDEO("video"),
    COMMON("common");
    // 视频文件


    private final String typeName;

    FileType(String typeName) {
        this.typeName = typeName;
    }

    public String getTypeName() {
        return typeName;
    }
}
