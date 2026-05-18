package com.ld.poetry.dao;

import com.ld.poetry.entity.WeiYan;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Update;

/**
 * <p>
 * 微言表 Mapper 接口
 * </p>
 *
 * @author sara
 * @since 2021-10-26
 */
public interface WeiYanMapper extends BaseMapper<WeiYan> {

    @Update("update wei_yan set like_count=like_count+1 where id=#{id}")
    int incLikeCount(@Param("id") Integer id);

    @Update("update wei_yan set like_count=case when like_count>0 then like_count-1 else 0 end where id=#{id}")
    int decLikeCount(@Param("id") Integer id);

}