package com.ld.poetry.aop;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

@Target(ElementType.METHOD)
@Retention(RetentionPolicy.RUNTIME)
public @interface SaveCheck {

    /**
     * 每日用户提交次数限制；<=0 表示使用默认配置
     */
    int userMaxCount() default -1;

    /**
     * 每日 IP 提交次数限制；<=0 表示使用默认配置
     */
    int ipMaxCount() default -1;
}
