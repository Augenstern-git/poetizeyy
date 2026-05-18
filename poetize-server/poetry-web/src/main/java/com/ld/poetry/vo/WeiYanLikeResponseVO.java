package com.ld.poetry.vo;

import lombok.Data;

import java.util.List;

@Data
public class WeiYanLikeResponseVO {
    private Integer likeCount;
    private Boolean liked;
    private List<String> likeUsers;
}
