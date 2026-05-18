package com.ld.poetry.controller;


import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.conditions.query.LambdaQueryChainWrapper;
import com.ld.poetry.aop.LoginCheck;
import com.ld.poetry.config.PoetryResult;
import com.ld.poetry.constants.CommonConst;
import com.ld.poetry.dao.*;
import com.ld.poetry.entity.*;
import com.ld.poetry.service.WebInfoService;
import com.ld.poetry.utils.*;
import com.ld.poetry.utils.cache.PoetryCache;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.util.CollectionUtils;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.*;
import java.util.stream.Collectors;

/**
 * <p>
 * 网站信息表 前端控制器
 * </p>
 *
 * @author sara
 * @since 2021-09-14
 */
@RestController
@RequestMapping("/webInfo")
public class WebInfoController {

    @Value("${store.type}")
    private String defaultType;

    @Autowired
    private WebInfoService webInfoService;

    @Autowired
    private HistoryInfoMapper historyInfoMapper;

    @Autowired
    private CommonQuery commonQuery;

    @Autowired
    private ArticleMapper articleMapper;

    @Autowired
    private CommentMapper commentMapper;

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private TreeHoleMapper treeHoleMapper;

    /**
     * 更新网站信息
     */
    @LoginCheck(0)
    @PostMapping("/updateWebInfo")
    public PoetryResult<WebInfo> updateWebInfo(@RequestBody WebInfo webInfo) {
        webInfoService.updateById(webInfo);

        LambdaQueryChainWrapper<WebInfo> wrapper = new LambdaQueryChainWrapper<>(webInfoService.getBaseMapper());
        List<WebInfo> list = wrapper.list();
        if (!CollectionUtils.isEmpty(list)) {
            list.get(0).setDefaultStoreType(defaultType);
            PoetryCache.put(CommonConst.WEB_INFO, list.get(0));
        }
        return PoetryResult.success();
    }


    /**
     * 获取网站信息
     */
    @GetMapping("/getWebInfo")
    public PoetryResult<WebInfo> getWebInfo() {
        WebInfo webInfo = (WebInfo) PoetryCache.get(CommonConst.WEB_INFO);
        if (webInfo != null) {
            WebInfo result = new WebInfo();
            BeanUtils.copyProperties(webInfo, result);
            result.setRandomAvatar(null);
            result.setRandomName(null);
            result.setWaifuJson(null);

            webInfo.setHistoryAllCount(((Long) ((Map<String, Object>) PoetryCache.get(CommonConst.IP_HISTORY_STATISTICS)).get(CommonConst.IP_HISTORY_COUNT)).toString());
            webInfo.setHistoryDayCount(Integer.toString(((List<Map<String, Object>>) ((Map<String, Object>) PoetryCache.get(CommonConst.IP_HISTORY_STATISTICS)).get(CommonConst.IP_HISTORY_HOUR)).size()));
            return PoetryResult.success(result);
        }
        return PoetryResult.success();
    }

    /**
     * 获取网站统计信息
     */
    @LoginCheck(0)
    @GetMapping("/getHistoryInfo")
    public PoetryResult<Map<String, Object>> getHistoryInfo() {
        Map<String, Object> result = new HashMap<>();

        Map<String, Object> history = (Map<String, Object>) PoetryCache.get(CommonConst.IP_HISTORY_STATISTICS);
        if (history == null) {
            history = new HashMap<>();
            history.put(CommonConst.IP_HISTORY_PROVINCE, historyInfoMapper.getHistoryByProvince());
            history.put(CommonConst.IP_HISTORY_IP, historyInfoMapper.getHistoryByIp());
            history.put(CommonConst.IP_HISTORY_HOUR, historyInfoMapper.getHistoryBy24Hour());
            history.put(CommonConst.IP_HISTORY_COUNT, historyInfoMapper.getHistoryCount());
            PoetryCache.put(CommonConst.IP_HISTORY_STATISTICS, history);
        }
        List<HistoryInfo> infoList = new LambdaQueryChainWrapper<>(historyInfoMapper)
                .select(HistoryInfo::getIp, HistoryInfo::getUserId, HistoryInfo::getNation, HistoryInfo::getProvince, HistoryInfo::getCity)
                .ge(HistoryInfo::getCreateTime, LocalDateTime.now().with(LocalTime.MIN))
                .list();

        result.put(CommonConst.IP_HISTORY_PROVINCE, history.get(CommonConst.IP_HISTORY_PROVINCE));
        result.put(CommonConst.IP_HISTORY_IP, history.get(CommonConst.IP_HISTORY_IP));
        result.put(CommonConst.IP_HISTORY_COUNT, history.get(CommonConst.IP_HISTORY_COUNT));
        List<Map<String, Object>> ipHistoryCount = (List<Map<String, Object>>) history.get(CommonConst.IP_HISTORY_HOUR);
        if (ipHistoryCount == null) {
            ipHistoryCount = new ArrayList<>();
        }
        result.put("ip_count_yest", ipHistoryCount.stream().map(m -> m.get("ip")).distinct().count());
        result.put("username_yest", ipHistoryCount.stream().map(m -> {
            Object userId = m.get("user_id");
            if (userId != null) {
                User user = commonQuery.getUser(Integer.valueOf(userId.toString()));
                if (user != null) {
                    Map<String, String> userInfo = new HashMap<>();
                    userInfo.put("avatar", user.getAvatar());
                    userInfo.put("username", user.getUsername());
                    return userInfo;
                }
            }
            return null;
        }).filter(Objects::nonNull).collect(Collectors.toList()));
        result.put("ip_count_today", infoList.stream().map(HistoryInfo::getIp).distinct().count());
        result.put("username_today", infoList.stream().map(m -> {
            Integer userId = m.getUserId();
            if (userId != null) {
                User user = commonQuery.getUser(userId);
                if (user != null) {
                    Map<String, String> userInfo = new HashMap<>();
                    userInfo.put("avatar", user.getAvatar());
                    userInfo.put("username", user.getUsername());
                    return userInfo;
                }
            }
            return null;
        }).filter(Objects::nonNull).collect(Collectors.toList()));

        List<Map<String, Object>> list = infoList.stream()
                .map(item -> {
                    String province = item.getProvince();
                    if (!StringUtils.hasText(province) && isPrivateIp(item.getIp())) {
                        province = "内网IP";
                    } else {
                        province = PoetryUtil.filterProvince(province);
                    }
                    return province;
                })
                .filter(StringUtils::hasText)
                .collect(Collectors.groupingBy(m -> m, Collectors.counting()))
                .entrySet().stream()
                .map(entry -> {
                    HashMap<String, Object> map = new HashMap<>();
                    map.put("province", entry.getKey());
                    map.put("num", entry.getValue());
                    return map;
                })
                .sorted((o1, o2) -> Long.valueOf(o2.get("num").toString()).compareTo(Long.valueOf(o1.get("num").toString())))
                .collect(Collectors.toList());

        result.put("province_today", list);

        Integer articleCount = new LambdaQueryChainWrapper<>(articleMapper).count();
        Integer commentCount = new LambdaQueryChainWrapper<>(commentMapper).count();
        Integer userCount = new LambdaQueryChainWrapper<>(userMapper).count();
        Integer messageCount = new LambdaQueryChainWrapper<>(treeHoleMapper).count();

        QueryWrapper<Article> viewCountWrapper = new QueryWrapper<>();
        viewCountWrapper.select("ifnull(sum(view_count),0)");
        List<Object> viewCountList = articleMapper.selectObjs(viewCountWrapper);
        Long articleViewCount = 0L;
        if (!CollectionUtils.isEmpty(viewCountList) && viewCountList.get(0) != null) {
            articleViewCount = Long.valueOf(viewCountList.get(0).toString());
        }

        QueryWrapper<HistoryInfo> loginUserWrapper = new QueryWrapper<>();
        loginUserWrapper.select("count(distinct user_id)").isNotNull("user_id");
        List<Object> loginUserList = historyInfoMapper.selectObjs(loginUserWrapper);
        Long loginUserCount = 0L;
        if (!CollectionUtils.isEmpty(loginUserList) && loginUserList.get(0) != null) {
            loginUserCount = Long.valueOf(loginUserList.get(0).toString());
        }

        List<User> latestUsers = new LambdaQueryChainWrapper<>(userMapper)
                .select(User::getId, User::getUsername, User::getAvatar, User::getCreateTime)
                .orderByDesc(User::getCreateTime)
                .last("limit 8")
                .list();

        List<HistoryInfo> recentVisits = new LambdaQueryChainWrapper<>(historyInfoMapper)
                .select(HistoryInfo::getIp, HistoryInfo::getNation, HistoryInfo::getProvince, HistoryInfo::getCity, HistoryInfo::getCreateTime)
                .orderByDesc(HistoryInfo::getCreateTime)
                .last("limit 5")
                .list();

        List<Map<String, Object>> topIpCounts = null;
        if (CollectionUtils.isEmpty(recentVisits)) {
            topIpCounts = historyInfoMapper.getHistoryByIp();
            List<String> ipCandidates = topIpCounts.stream()
                    .map(item -> item.get("ip"))
                    .filter(Objects::nonNull)
                    .map(Object::toString)
                    .limit(5)
                    .collect(Collectors.toList());
            if (!CollectionUtils.isEmpty(ipCandidates)) {
                List<HistoryInfo> latestVisits = new LambdaQueryChainWrapper<>(historyInfoMapper)
                        .select(HistoryInfo::getIp, HistoryInfo::getNation, HistoryInfo::getProvince, HistoryInfo::getCity, HistoryInfo::getCreateTime)
                        .in(HistoryInfo::getIp, ipCandidates)
                        .orderByDesc(HistoryInfo::getCreateTime)
                        .list();
                Map<String, HistoryInfo> latestByIp = new LinkedHashMap<>();
                for (HistoryInfo visit : latestVisits) {
                    if (StringUtils.hasText(visit.getIp()) && !latestByIp.containsKey(visit.getIp())) {
                        latestByIp.put(visit.getIp(), visit);
                    }
                }
                recentVisits = ipCandidates.stream()
                        .map(latestByIp::get)
                        .filter(Objects::nonNull)
                        .collect(Collectors.toList());
            }
        }

        Map<String, Long> ipCountMap = new HashMap<>();
        List<String> recentIps = recentVisits.stream()
                .map(HistoryInfo::getIp)
                .filter(StringUtils::hasText)
                .distinct()
                .collect(Collectors.toList());
        if (!CollectionUtils.isEmpty(recentIps)) {
            List<Map<String, Object>> ipCounts = historyInfoMapper.selectMaps(new QueryWrapper<HistoryInfo>()
                    .select("ip", "count(*) as num")
                    .in("ip", recentIps)
                    .groupBy("ip"));
            ipCountMap = ipCounts.stream()
                    .filter(item -> item.get("ip") != null)
                    .collect(Collectors.toMap(
                            item -> item.get("ip").toString(),
                            item -> Long.valueOf(item.get("num").toString()),
                            (left, right) -> left
                    ));
        } else if (!CollectionUtils.isEmpty(topIpCounts)) {
            ipCountMap = topIpCounts.stream()
                    .filter(item -> item.get("ip") != null && item.get("num") != null)
                    .collect(Collectors.toMap(
                            item -> item.get("ip").toString(),
                            item -> Long.valueOf(item.get("num").toString()),
                            (left, right) -> left
                    ));
        }

        Map<String, Long> finalIpCountMap = ipCountMap;
        List<Map<String, Object>> recentVisitList = recentVisits.stream()
                .map(visit -> {
                    Map<String, Object> item = new HashMap<>();
                    item.put("ip", visit.getIp());
                    String province = visit.getProvince();
                    if (!StringUtils.hasText(province) && isPrivateIp(visit.getIp())) {
                        province = "内网IP";
                    } else {
                        province = PoetryUtil.filterProvince(province);
                    }
                    item.put("province", province);
                    Long num = 0L;
                    if (StringUtils.hasText(visit.getIp())) {
                        Long count = finalIpCountMap.get(visit.getIp());
                        if (count != null) {
                            num = count;
                        }
                    }
                    item.put("num", num);
                    item.put("createTime", visit.getCreateTime());
                    return item;
                })
                .collect(Collectors.toList());

        List<Map<String, Object>> topArticleViews = new LambdaQueryChainWrapper<>(articleMapper)
                .select(Article::getId, Article::getArticleTitle, Article::getViewCount)
                .orderByDesc(Article::getViewCount)
                .last("limit 10")
                .list()
                .stream()
                .map(article -> {
                    Map<String, Object> item = new HashMap<>();
                    item.put("title", article.getArticleTitle());
                    item.put("viewCount", article.getViewCount() == null ? 0 : article.getViewCount());
                    return item;
                })
                .collect(Collectors.toList());

        result.put("article_count", articleCount);
        result.put("article_view_count", articleViewCount);
        result.put("comment_count", commentCount);
        result.put("message_count", messageCount);
        result.put("user_count", userCount);
        result.put("login_user_count", loginUserCount);
        result.put("recent_users", latestUsers);
        result.put("recent_visits", recentVisitList);
        result.put("article_view_top", topArticleViews);

        return PoetryResult.success(result);
    }

    private boolean isPrivateIp(String ip) {
        if (!StringUtils.hasText(ip)) {
            return false;
        }
        if ("127.0.0.1".equals(ip) || "0:0:0:0:0:0:0:1".equals(ip) || "::1".equals(ip)) {
            return true;
        }
        if (ip.startsWith("10.") || ip.startsWith("192.168.")) {
            return true;
        }
        if (ip.startsWith("172.")) {
            String[] parts = ip.split("\\.");
            if (parts.length > 1) {
                try {
                    int second = Integer.parseInt(parts[1]);
                    return second >= 16 && second <= 31;
                } catch (NumberFormatException e) {
                    return false;
                }
            }
        }
        return false;
    }

    /**
     * 获取赞赏
     */
    @GetMapping("/getAdmire")
    @LoginCheck(0)
    public PoetryResult<List<User>> getAdmire() {
        return PoetryResult.success(commonQuery.getAdmire());
    }

    /**
     * 获取看板娘消息
     */
    @GetMapping("/getWaifuJson")
    public String getWaifuJson() {
        WebInfo webInfo = (WebInfo) PoetryCache.get(CommonConst.WEB_INFO);
        if (webInfo != null && StringUtils.hasText(webInfo.getWaifuJson())) {
            return webInfo.getWaifuJson();
        }
        return "{}";
    }
}
