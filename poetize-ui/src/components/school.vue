<template>
  <div class="school-container">

    <!-- 顶部区域 -->
    <div class="top">
      <div class="top_center">
        <div class="top_left">
          <img src="/assets/school/logo_2.png" alt="学校logo" />
          <div class="top-text">
            <div class="zjzz">湖南省芷江民族职业中专学校</div>
            <div class="zjzz_english">
              HUNAN ZHIJIANG VOCATIONNAL SECONDARY SCHOOL
            </div>
          </div>
        </div>
        <div class="top_right">
          <div class="right_top">
            <input
              type="text"
              class="search"
              placeholder="请输入您要搜索的内容..."
            />
            <button class="subtxt" @click="showMessage">搜索</button>
          </div>
          <div class="right_bottom">
            <ul class="xiaoxun">
              <li>厚德</li>
              <li>重技</li>
              <li>乐学</li>
              <li>善思</li>
            </ul>
          </div>
        </div>
      </div>
    </div>

    <!-- 导航栏 -->
    <div class="nav" v-if="false">
      <div class="nav_center">
        <ul :class="{ 'mobile-menu-active': mobileMenuVisible }">
          <li><a href="javascript:void(0)" @click="showMessage">首页</a></li>
          <li>
            <a href="http://mp.weixin.qq.com/s/jyPp1qvOQbFa_Gou_Sjf1w"
              >学校概况</a
            >
          </li>
          <li>
            <a href="javascript:void(0)" @click="scrollToSection('news')"
              >芷职新闻</a
            >
          </li>
          <li>
            <a href="javascript:void(0)" @click="scrollToSection('major')"
              >专业介绍</a
            >
          </li>
          <li>
            <a href="javascript:void(0)" @click="scrollToSection('notice')"
              >通知公告</a
            >
          </li>
          <li>
            <a href="javascript:void(0)" @click="scrollToSection('topic')"
              >专题推荐</a
            >
          </li>
        </ul>
      </div>
    </div>

    <!-- 轮播图 -->
    <div class="carousel-container">
      <el-carousel
        :height="isMobile ? '240px' : '500px'"
        :interval="5000"
        arrow="always"
        indicator-position="none"
      >
        <el-carousel-item v-for="(item, index) in carouselimg" :key="index">
          <img :src="item" alt="轮播图" class="carousel-image" />
        </el-carousel-item>
      </el-carousel>
    </div>

    <!-- 芷职新闻 -->
    <div class="content_1" id="news">
      <div class="content_center">
        <div class="news-header">
          <div class="news-title">
            <img src="/assets/school/special.png" alt="新闻图标" />
            <span class="news">芷职新闻</span>
            <span class="xie">/</span>
            <span class="english">SCHOOL NEWS</span>
          </div>
        </div>

        <div class="news-container">
          <!-- 新闻图片 -->
          <div class="news-left">
            <img
              src="/assets/school/phtosmmexport1655463271188.jpg"
              alt="新闻图片"
              class="news-static-image"
            />
          </div>

          <!-- 新闻列表 -->
          <div class="news-right">
            <ul class="news-list-zzxw">
              <li v-for="(item, index) in newsList" :key="index">
                <img
                  src="/assets/school/lists.jpg"
                  alt="列表图标"
                  class="news-dot-img"
                />
                <a href="#" @click.prevent="goToNewsDetail(item, index)">{{
                  item.title
                }}</a>
                <span class="news-date">{{ item.date }}</span>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>

    <!-- 专业介绍和宣传视频 -->
    <div class="content_2" id="major">
      <div class="content_center_2">
        <!-- 专业介绍部分 -->
        <div class="major-section">
          <div class="section-header">
            <div class="section-title">
              <img src="/assets/school/teach.png" alt="专业图标" />
              <span class="news">专业介绍</span>
              <span class="xie">/</span>
              <span class="english">PROFESSIONAL PRESENATION</span>
            </div>
            <span class="gengduo_1"
              ><a href="javascript:void(0)" @click="showMessage">更多</a></span
            >
          </div>

          <div class="box_list">
            <ul>
              <li v-for="(item, index) in majorList" :key="index">
                <a href="#" @click.prevent="goToNewsDetail(item, index)">{{
                  item.title
                }}</a>
              </li>
            </ul>
          </div>
        </div>

        <!-- 宣传视频部分 -->
        <div class="video-section">
          <div class="section-header">
            <div class="section-title">
              <img src="/assets/school/media.png" alt="视频图标" />
              <span class="news">宣传视频</span>
              <span class="xie">/</span>
              <span class="english">VIDEO</span>
            </div>
            <span class="gengduo_2"
              ><a href="javascript:void(0)" @click="showMessage">更多</a></span
            >
          </div>

          <div class="video-container">
            <video
              width="100%"
              controls
              class="video"
              poster="/assets/school/video.jpg"
            >
              <source :src="videoSrc" type="video/mp4" />
              您的浏览器不支持 video 元素！
            </video>
          </div>
        </div>
      </div>
    </div>

    <!-- 通知公告和学生专栏 -->
    <div class="content_3" id="notice">
      <div class="content_center_3">
        <div class="left-section">
          <div class="section-title">
            <img src="/assets/school/service.png" alt="通知图标" />
            <span class="title-text">通知公告</span>
            <span class="title-slash">/</span>
            <span class="title-english">ANNOUNCEMENT</span>
            <span class="more-link"
              ><a href="javascript:void(0)" @click="showMessage">更多</a></span
            >
          </div>

          <div class="news-list">
            <ul>
              <li v-for="(item, index) in noticeList" :key="index">
                <img
                  src="/assets/school/lists.jpg"
                  alt="列表图标"
                  class="dot-img"
                />
                <a href="#" @click.prevent="goToNewsDetail(item, index)">{{
                  item.title
                }}</a>
                <span class="date">{{ item.date }}</span>
              </li>
            </ul>
          </div>
        </div>

        <div class="right-section">
          <div class="section-title">
            <img src="/assets/school/hr.png" alt="学生图标" />
            <span class="title-text">学生专栏</span>
            <span class="title-slash">/</span>
            <span class="title-english">LEARNING</span>
            <span class="more-link"
              ><a href="javascript:void(0)" @click="showMessage">更多</a></span
            >
          </div>

          <div class="news-list">
            <ul>
              <li v-for="(item, index) in learningList" :key="index">
                <img
                  src="/assets/school/lists.jpg"
                  alt="列表图标"
                  class="dot-img"
                />
                <a href="#" @click.prevent="goToNewsDetail(item, index)">{{
                  item.title
                }}</a>
                <span class="date">{{ item.date }}</span>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>

    <!-- 专题推荐 -->
    <div class="content_4" id="topic">
      <div class="content_center_4">
        <div class="topic-header">
          <img src="/assets/school/dang.png" alt="专题图标" />
          <span class="title-text">专题推荐</span>
          <span class="title-slash">/</span>
          <span class="title-english">SPECIAL RECOMMENDATION</span>
          <span class="more-link"
            ><a href="javascript:void(0)" @click="showMessage">更多</a></span
          >
        </div>

        <div class="topic-container">
          <div class="topic-item">
            <a href="javascript:void(0)" @click="showMessage">
              <img src="/assets/school/ddxq.jpg" alt="专题图片1" />
            </a>
          </div>
          <div class="topic-item">
            <a href="javascript:void(0)" @click="showMessage">
              <img src="/assets/school/tjsyl.png" alt="专题图片2" />
            </a>
          </div>
          <div class="topic-item">
            <a href="javascript:void(0)" @click="showMessage">
              <img src="/assets/school/xiugai4.18.png" alt="专题图片3" />
            </a>
          </div>
        </div>
      </div>
    </div>

    <!-- 底部区域 -->
    <div class="bottom">
      <div class="bottom_center">
        <div class="left-info">
          <p>招生电话: 0745-6840433 学校电话：13974557766</p>
          <p>学校地址：湖南省芷江县沿河路368号</p>
          <p>招生监督电话：怀化市教育局0745-2716550</p>
        </div>

        <div class="divider"></div>

        <div class="center-logo">
          <img src="/assets/school/logo_2.png" alt="学校logo" />
          <p>芷江民族职业中专学校</p>
        </div>

        <div class="divider"></div>

        <div class="right-qrcode">
          <div class="qrcode-item">
            <img src="/assets/school/wx.png" alt="微信公众号" />
            <p>学校微信公众号</p>
          </div>
          <div class="qrcode-item">
            <img src="/assets/school/xsh.png" alt="学生会微信公众号" />
            <p>学生会微信公众号</p>
          </div>
        </div>
      </div>
    </div>
    <div class="copyright">
      Copyright &copy; 湖南省芷江民族职业中专学校 All Rights Reserved |
      作者声明: 自制网站非学校官网 注意甄别
    </div>
  </div>
</template>

<script>
export default {
  name: "School",
  data() {
    return {
      newsType: "芷职新闻",
      newsOptions: [
        { value: "芷职新闻", label: "芷职新闻" },
        { value: "通知公告", label: "通知公告" },
        { value: "教学科研", label: "教学科研" },
        { value: "大事件", label: "大事件" },
        { value: "2022年职教周", label: "2022年职教周" },
      ],
      carouselimg: ["/assets/school/bg_1.png", "/assets/school/bg_2.jpeg"],
      newsList: [
        {
          title: "遇见更好的自己，从这里开始|芷江民族职业中专学校欢迎您",
          date: "07/03",
          url: "http://mp.weixin.qq.com/s/htga_0zU6sAMFUVkegGdDw",
        },
        {
          title: "喜报|我校马朝帅老师荣获省级教学设计赛一等奖",
          date: "06/29",
          url: "http://mp.weixin.qq.com/s/HcHxN-eJjdwDnamr4luhRw",
        },
        {
          title: "蝉鸣盛夏 青春成诗|2025年芷江民族职业中专学校毕业典礼圆满落幕",
          date: "06/12",
          url: "http://mp.weixin.qq.com/s/ZJOVi8EI1Ksq_JD8f40B1A",
        },
        {
          title: "温情护航 逐梦高考|芷江民族职业中专学校举行高考送考仪式",
          date: "06/07",
          url: "http://mp.weixin.qq.com/s/xiZARPtECXSFQJUhPRJFCg",
        },
        {
          title: "芷江民族职业中专学校2025年招生简章",
          date: "05/31",
          url: "http://mp.weixin.qq.com/s/jyPp1qvOQbFa_Gou_Sjf1w",
        },
        {
          title: "强化专业技能 培育空乘人才|我校开展空乘专业技能集中培训",
          date: "05/28",
          url: "http://mp.weixin.qq.com/s/WplJ_EmzeUcQx7y0DtRAIQ",
        },
        {
          title:
            "青春筑梦展风采 技能报国践初心|芷江民族职业中专学校“青春筑梦 技能报国”主题文艺汇演圆满落幕",
          date: "05/23",
          url: "http://mp.weixin.qq.com/s/Y57rp_ic8OnN2dAXzSufrw",
        },
      ],
      majorList: [
        {
          title: "2025招生简章",
          url: "http://mp.weixin.qq.com/s/jyPp1qvOQbFa_Gou_Sjf1w",
        },
        { title: "五年制大专", url: "" },
        { title: "对口升学高考", url: "" },
        { title: "技能就业", url: "" },
        { title: "学前教育", url: "" },
        { title: "机电技术应用", url: "" },
        { title: "电子电工类", url: "" },
        { title: "计算机类", url: "" },
        { title: "旅游类", url: "" },
        { title: "数控技术应用", url: "" },
        { title: "汽车运用与维护", url: "" },
        { title: "医卫类", url: "" },
      ],
      noticeList: [
        {
          title:
            "“减压赋能，‘赢’接高考”|芷江民族职业中专学校举行2025年减压团体心理拓展活动",
          date: "2025-05-23",
          url: "http://mp.weixin.qq.com/s/uie_a7NTIz-ar56fWj3nIw",
        },
        {
          title:
            "怀化市首届职业技能大赛“网络建设与运维”赛项暨湖南省职业院校技能竞赛选拔赛在我校举行",
          date: "2025-03-13",
          url: "http://mp.weixin.qq.com/s/tsUhj-fXA-d9Dg3YI9uZKw",
        },
        {
          title:
            "十八而志 大任始承|芷江民族职业中专学校举办2025年开学典礼、成人礼暨高考动员大会",
          date: "2025-03-01",
          url: "http://mp.weixin.qq.com/s/JV29YMQJ_aFu12pdFfWbTQ",
        },
      ],
      learningList: [
        {
          title: "2025年5月份文明寝室先进班级表彰",
          date: "2025-06-24",
          url: "http://mp.weixin.qq.com/s/t7DBouvBrEFbcyGaQRI9Hg",
        },
        {
          title: "国旗下讲话：爱眼护眼，守护视界",
          date: "2025-06-17",
          url: "http://mp.weixin.qq.com/s/c2KP_YgzSPoIjYCt2RdVjA",
        },
        {
          title: "国旗下讲话：以青春之名，赴高考之约",
          date: "2025-06-05",
          url: "http://mp.weixin.qq.com/s/jytar8yYF7XmxxS1T4iueg",
        },
      ],
      videoSrc: "/assets/school/movie.mp4",
      mobileMenuVisible: false,
      isMobile: false,
    };
  },
  mounted() {
    // 初始化时检测设备类型
    this.checkDeviceType();
    // 监听窗口大小变化，动态更新设备类型
    window.addEventListener("resize", this.checkDeviceType);
  },
  beforeDestroy() {
    // 组件销毁前移除事件监听
    window.removeEventListener("resize", this.checkDeviceType);
  },
  methods: {
    showMessage() {
      this.$message({
        message: "功能开发中，敬请期待...",
        type: "info",
      });
    },
    goToNewsDetail(news, index) {
      // 如果新闻项有URL，则直接打开链接
      if (news.url) {
        window.open(news.url, "_blank");
      } else {
        // 否则显示提示信息
        this.$message({
          message: "功能开发中，敬请期待...",
          type: "info",
        });
      }
    },
    scrollToSection(sectionId) {
      const element = document.getElementById(sectionId);
      if (element) {
        element.scrollIntoView({ behavior: "smooth", block: "start" });
      }
    },
    toggleMobileMenu() {
      this.mobileMenuVisible = !this.mobileMenuVisible;
    },
    checkDeviceType() {
      // 根据窗口宽度判断是否为移动设备
      this.isMobile = window.innerWidth <= 768;
    },
  },
};
</script>

<style scoped>
/* 基础样式 */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

ul {
  list-style: none;
}

.school-container {
  width: 100%;
  min-height: 100vh;
}

/* 顶部区域样式 */
.top {
  height: 160px;
  background-color: #a00000;
}

.top_center {
  position: relative;
  margin: 0 auto;
  width: 1100px;
  height: 160px;
}

.top_left {
  float: left;
  display: flex;
  align-items: center;
}

.top_left img {
  width: 95px;
  height: 95px;
  margin-top: 30px;
}

.top-text {
  margin-left: 15px;
}

.zjzz {
  font-size: 26px;
  color: white;
  font-family: "华文新魏", "SimSun", serif;
}

.zjzz_english {
  font-size: 12px;
  color: white;
  font-family: "华文新魏", "SimSun", serif;
  margin-top: 5px;
}

.top_right {
  float: right;
  height: 100%;
}

.right_top {
  width: 340px;
  height: 50px;
  margin-top: 40px;
  clear: both;
  position: relative;
  display: flex;
}

.right_top .search {
  width: 251px;
  padding: 0 10px;
  height: 25px;
  line-height: 28px;
  border: 0;
  outline: none;
}

.right_top .subtxt {
  position: relative;
  width: 68px;
  height: 25px;
  background: #cdad72;
  color: #fff;
  border: 0;
  cursor: pointer;
}

.right_bottom {
  position: absolute;
  right: 0;
  top: 90px;
}

ul.xiaoxun li {
  margin: 6px;
  list-style: none;
  float: left;
  font-family: "华文新魏", "SimSun", serif;
  font-size: 38px;
  color: white;
}

/* 导航栏样式 */
.nav {
  height: 50px;
  background-color: #700005;
}

.nav_center {
  width: 1150px;
  height: 50px;
  margin: 0 auto;
  z-index: 10;
  position: relative;
}

.nav_center ul li {
  width: 130px;
  height: 50px;
  float: left;
  text-align: center;
  line-height: 50px;
  font-size: 17px;
  font-weight: bold;
  position: relative;
}

.nav_center ul li:hover {
  background-color: #a00000;
}

.nav_center ul li a {
  color: #fff;
  display: block;
  text-decoration: none;
}

/* 轮播图样式 */
.carousel-container {
  width: 100%;
  height: auto;
  overflow: hidden;
}

.carousel-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

/* 移动端轮播图样式 */
.mobile-swipe {
  height: 300px;
}

@media screen and (max-width: 768px) {
  .mobile-swipe {
    height: 250px;
  }
}

@media screen and (max-width: 576px) {
  .mobile-swipe {
    height: 200px;
  }
}

/* 内容区域通用样式 */
.news {
  font-size: 22px;
  margin-left: 10px;
}

.xie {
  color: gray;
  font-size: 22px;
  margin-left: 5px;
  margin-right: 5px;
}

.english {
  font-size: 12px;
  color: gray;
}

.gengduo a,
.gengduo_1 a,
.gengduo_2 a,
.gengduo_long a {
  margin-left: 20px;
  color: #666;
  text-decoration: none;
  font-size: 14px;
}

.gengduo a:hover,
.gengduo_1 a:hover,
.gengduo_2 a:hover,
.gengduo_long a:hover {
  color: #700005;
}

/* 芷职新闻区域 */
.content_1 {
  position: relative;
  height: 400px;
  margin-top: 50px;
}

.content_center {
  position: relative;
  margin: 0 auto;
  width: 1100px;
  height: 400px;
}

.news-header {
  display: flex;
  align-items: center;
  position: relative;
  margin-bottom: 20px;
}

.news-title {
  display: flex;
  align-items: center;
}

.news {
  font-size: 22px;
  margin-left: 10px;
  font-weight: bold;
}

.xie {
  color: gray;
  font-size: 22px;
  margin-left: 5px;
  margin-right: 5px;
}

.english {
  font-size: 14px;
  color: gray;
}

.news-more {
  margin-left: auto;
  margin-right: 20px;
}

.news-more a {
  color: #666;
  text-decoration: none;
  font-size: 14px;
}

.news-more a:hover {
  color: #700005;
}

.news-select {
  width: 179px;
  height: 33px;
}

.news-container {
  display: flex;
  justify-content: space-between;
}

.news-left {
  width: 48%;
  margin-top: 10px;
}

.news-static-image {
  width: 100%;
  height: 300px;
  object-fit: cover;
  border-radius: 0;
}

.news-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.news-right {
  width: 48%;
}

.news-list-zzxw {
  list-style: none;
  padding: 0;
}

.news-list-zzxw li {
  position: relative;
  padding: 0 0 0 15px;
  height: 45px;
  line-height: 45px;
  border-bottom: 1px solid #e5e5e5;
  display: flex;
  align-items: center;
}

.news-dot-img {
  width: 6px;
  height: 6px;
  margin-right: 10px;
  flex-shrink: 0;
}

.news-list-zzxw a {
  flex: 1;
  font-size: 16px;
  color: #333;
  text-decoration: none;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  padding: 10px 0;
}

.news-list-zzxw a:hover {
  color: #a00000;
}

.news-date {
  color: #999;
  font-size: 14px;
  margin-left: 10px;
}

/* 专业介绍和宣传视频区域 */
.content_2 {
  position: relative;
  height: auto;

  background: url("/assets/school/img6.jpg") no-repeat center top/100% 100%;
  margin-bottom: 30px;
  padding: 30px 0;
}

.content_center_2 {
  position: relative;
  margin: 0 auto;
  width: 1100px;
  height: auto;
  display: flex;
  flex-wrap: wrap;
}

.major-section,
.video-section {
  width: 50%;
  padding-right: 20px;
  display: flex;
  flex-direction: column;
}

.video-section {
  padding-left: 20px;
  padding-right: 0;
  display: flex;
  flex-direction: column;
  flex: 1;
}

.video-section .section-header {
  margin-bottom: 20px;
}

.section-header {
  display: flex;
  align-items: center;
}

.section-title {
  display: flex;
  align-items: center;
  flex: 1;
}

.section-title img {
  width: 24px;
  height: 24px;
  margin-right: 10px;
}

.gengduo_1 a,
.gengduo_2 a {
  color: #666;
  text-decoration: none;
  font-size: 14px;
}

.gengduo_1 a:hover,
.gengduo_2 a:hover {
  color: #700005;
}

.box_list {
  width: 100%;
  height: auto;
  margin-top: 20px;
  display: flex;
  flex-wrap: wrap;
}

.box_list ul {
  width: 100%;
  display: flex;
  flex-wrap: wrap;
}

.box_list ul li {
  width: 33.33%;
  padding: 15px;
}

.box_list ul li a {
  display: block;
  text-align: center;
  width: 100%;
  height: 40px;
  line-height: 40px;
  border: 1px solid red;
  text-decoration: none;
  color: black;
  transition: all 0.2s;
}

.box_list ul li a:hover {
  color: #700005;
  background-color: rgba(160, 0, 0, 0.05);
}

.video {
  width: 100%;
  height: auto;
  margin-top: 0;
  border-radius: 5px;
  flex: 1;
  object-fit: cover;
}

/* 通知公告和学习专栏区域 */
.content_3 {
  position: relative;
  width: 100%;
  padding: 30px 0;
  background-color: #f8f8f8;
}

.content_center_3 {
  width: 1100px;
  margin: 0 auto;
  display: flex;
  justify-content: space-between;
}

.left-section,
.right-section {
  width: 48%;
}

.section-title {
  display: flex;
  align-items: center;
  margin-bottom: 15px;
}

.section-title img {
  width: 24px;
  height: 24px;
  margin-right: 5px;
}

.title-text {
  font-size: 20px;
  font-weight: bold;
  color: #333;
  margin-right: 5px;
}

.title-slash {
  color: #999;
  margin: 0 5px;
  font-size: 20px;
}

.title-english {
  color: #999;
  font-size: 14px;
  text-transform: uppercase;
}

.more-link {
  margin-left: auto;
}

.more-link a {
  color: #666;
  font-size: 14px;
  text-decoration: none;
}

.more-link a:hover {
  color: #a00000;
}

.news-list ul {
  border-top: 1px solid #e5e5e5;
}

.news-list li {
  position: relative;
  padding: 0 0 0 15px;
  height: 55px;
  line-height: 55px;
  border-bottom: 1px solid #e5e5e5;
  display: flex;
  align-items: center;
}

.dot-img {
  position: absolute;
  left: 0;
  top: 50%;
  transform: translateY(-50%);
  width: 6px;
  height: 6px;
}

.red-dot {
  display: none;
}

.news-list a {
  flex: 1;
  font-size: 16px;
  color: #333;
  text-decoration: none;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  padding: 15px 0;
}

.news-list a:hover {
  color: #a00000;
}

.date {
  color: #999;
  font-size: 14px;
  margin-left: 15px;
}

/* 专题推荐区域 */
.content_4 {
  position: relative;
  width: 100%;
  padding: 20px 0 30px 0;
  background-color: #f8f8f8;
  margin-top: 0;
}

.content_center_4 {
  width: 1100px;
  margin: 0 auto;
}

.topic-header {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
}

.topic-header img {
  width: 24px;
  height: 24px;
  margin-right: 5px;
}

.topic-container {
  display: flex;
  justify-content: space-between;
  margin-top: 20px;
}

.topic-item {
  width: 350px;
  height: 115px;
  overflow: hidden;
  border-radius: 0;
}

.topic-item img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: all 0.3s;
}

.topic-item:hover img {
  transform: scale(1.05);
}

/* 底部区域 */
.bottom {
  background-color: #a00000;
  padding: 30px 0;
  color: white;
  margin-top: 30px;
}

.bottom_center {
  width: 1100px;
  margin: 0 auto;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.left-info {
  width: 30%;
}

.left-info p {
  line-height: 30px;
  font-size: 14px;
}

.center-logo {
  text-align: center;
}

.center-logo img {
  width: 120px;
  height: 120px;
  margin-bottom: 10px;
}

.center-logo p {
  font-size: 18px;
  font-family: "华文新魏", "SimSun", serif;
}

.divider {
  width: 1px;
  height: 150px;
  background-color: rgba(255, 255, 255, 0.3);
}

.right-qrcode {
  width: 30%;
  display: flex;
  justify-content: space-around;
}

.qrcode-item {
  text-align: center;
}

.qrcode-item img {
  width: 120px;
  height: 120px;
  margin-bottom: 10px;
}

.qrcode-item p {
  font-size: 14px;
}

.copyright {
  height: 40px;
  line-height: 40px;
  background-color: #333;
  color: #999;
  text-align: center;
  font-size: 14px;
}

/* 返回按钮样式 */
.back-button {
  position: fixed;
  top: 20px;
  left: 20px;
  background-color: rgba(0, 0, 0, 0.6);
  color: #fff;
  padding: 8px 15px;
  border-radius: 4px;
  cursor: pointer;
  z-index: 1000;
  font-size: 14px;
  display: flex;
  align-items: center;
  transition: all 0.3s;
}

.back-button:hover {
  background-color: rgba(0, 0, 0, 0.8);
}

.back-button i {
  margin-right: 5px;
}

/* 移动端适配样式 */
@media screen and (max-width: 1200px) {
  .top_center,
  .nav_center,
  .content_center,
  .content_center_2,
  .content_center_3,
  .content_center_4,
  .bottom_center {
    width: 95%;
  }

  .box_list ul li a {
    min-width: 130px;
  }
}

@media screen and (max-width: 992px) {
  .top {
    height: auto;
    padding: 15px 0;
  }

  .top_center {
    height: auto;
    display: flex;
    flex-direction: row;
    align-items: center;
    justify-content: space-between;
    width: 95%;
    padding: 0 10px;
  }

  .top_left {
    float: none;
    display: flex;
    align-items: center;
    width: 100%;
    justify-content: space-between;
  }

  .top_left img {
    margin-top: 0;
    margin-right: 0;
    width: 70px;
    height: 70px;
    margin-left: 15px;
  }

  .top-text {
    margin-left: 0;
    text-align: right;
    padding-right: 20px;
  }

  .zjzz {
    font-size: 20px;
  }

  .zjzz_english {
    display: none;
  }

  .top_right {
    display: none;
  }

  .nav {
    display: none;
  }

  .content_1 {
    height: auto;
    padding-bottom: 30px;
    margin-top: 20px;
  }

  .content_center {
    height: auto;
    width: 95%;
  }

  .news-container {
    flex-direction: column;
  }

  .news-left,
  .news-right {
    width: 100%;
    margin-bottom: 20px;
  }

  .news-static-image {
    height: 200px;
  }

  .content_center_2 {
    width: 95%;
    flex-direction: column;
  }

  .major-section,
  .video-section {
    width: 100%;
    padding: 0;
  }

  .video-section {
    margin-top: 30px;
  }

  /* 调整专业介绍部分的图标和排版 */
  .content_center_2 img {
    width: 24px;
    height: 24px;
    vertical-align: middle;
    margin-bottom: 5px;
  }

  .content_center_2 .news {
    font-size: 18px;
    vertical-align: middle;
    margin-left: 5px;
  }

  .content_center_2 .english {
    font-size: 12px;
    vertical-align: middle;
    margin-left: 5px;
  }

  .content_center_2 .xie {
    vertical-align: middle;
  }

  /* 创建标题块样式 */
  .content_center_2 .title-block {
    display: flex;
    flex-direction: column;
    margin-bottom: 15px;
    border-bottom: 1px solid #e5e5e5;
    padding-bottom: 10px;
  }

  .content_center_2 .title-row {
    display: flex;
    align-items: center;
    margin-bottom: 5px;
  }

  .content_center_2 .subtitle-row {
    display: flex;
    align-items: center;
    justify-content: space-between;
  }

  .content_center_2 .gengduo_1 a,
  .content_center_2 .gengduo_2 a {
    margin-left: 0;
    margin-right: 0;
    font-size: 14px;
  }

  .box_list {
    float: none;
    width: 100%;
    height: auto;
    margin-bottom: 20px;
    margin-top: 10px;
  }

  .box_list ul {
    display: block;
    width: 100%;
  }

  .box_list ul li {
    display: block;
    width: 100%;
    margin-bottom: 10px;
    padding: 0;
  }

  .box_list ul li a {
    float: none;
    display: block;
    width: 100%;
    margin: 0;
    font-size: 14px;
    border: 1px solid red;
    height: 40px;
    line-height: 40px;
    text-align: center;
  }

  .video {
    float: none;
    width: 100%;
    height: auto;
    max-height: 300px;
    margin-top: 10px;
  }

  .content_center_3 {
    flex-direction: column;
    width: 95%;
  }

  .left-section,
  .right-section {
    width: 100%;
    margin-bottom: 30px;
  }

  /* 调整通知公告和学习专栏部分的图标 */
  .section-title img {
    width: 24px;
    height: 24px;
    vertical-align: middle;
  }

  .topic-container {
    flex-direction: column;
  }

  .topic-item {
    width: 100%;
    margin-bottom: 15px;
  }

  .content_center_4 {
    width: 95%;
  }

  /* 调整专题推荐部分的图标 */
  .topic-header img {
    width: 24px;
    height: 24px;
    vertical-align: middle;
  }

  .bottom_center {
    flex-direction: column;
    text-align: center;
    width: 95%;
  }

  .left-info,
  .right-qrcode {
    width: 100%;
    margin-bottom: 20px;
  }

  .divider {
    width: 80%;
    height: 1px;
    margin: 15px 0;
  }
}

@media screen and (max-width: 768px) {
  .zjzz {
    font-size: 18px;
  }

  .top-text {
    max-width: 65%;
    padding-right: 15px;
  }

  .top_left img {
    margin-left: 12px;
  }

  .news {
    font-size: 18px;
  }

  .english {
    font-size: 10px;
  }

  /* 进一步调整图标大小 */
  .content_center_2 img,
  .section-title img,
  .topic-header img,
  .news-title img {
    width: 20px;
    height: 20px;
  }

  .news-list-zzxw li,
  .news-list li {
    height: auto;
    padding: 10px 0 10px 15px;
    line-height: 1.5;
  }

  .news-list-zzxw a,
  .news-list a {
    font-size: 14px;
    padding: 5px 0;
  }

  .news-date,
  .date {
    font-size: 12px;
  }

  .box_list ul li a {
    height: 35px;
    line-height: 35px;
    font-size: 13px;
  }

  .topic-item {
    height: 80px;
  }

  .right-qrcode {
    flex-direction: row;
    justify-content: center;
    gap: 20px;
  }

  .qrcode-item {
    margin-bottom: 15px;
  }

  .qrcode-item img {
    width: 80px;
    height: 80px;
  }

  .back-button {
    padding: 5px 10px;
    font-size: 12px;
  }
}

@media screen and (max-width: 576px) {
  .top_left img {
    width: 50px;
    height: 50px;
    margin-left: 10px;
  }

  .zjzz {
    font-size: 14px;
  }

  .top-text {
    max-width: 70%;
    padding-right: 12px;
  }

  /* 在小屏幕上进一步缩小图标 */
  .content_center_2 img,
  .section-title img,
  .topic-header img,
  .news-title img {
    width: 18px;
    height: 18px;
  }

  .box_list ul li a {
    font-size: 12px;
    height: 35px;
    line-height: 35px;
  }

  .news-static-image {
    height: 150px;
  }

  .video {
    max-height: 200px;
  }

  .bottom {
    padding: 15px 0;
  }

  .center-logo img {
    width: 80px;
    height: 80px;
  }

  .copyright {
    font-size: 12px;
    height: 30px;
    line-height: 30px;
  }

  .section-title img {
    width: 18px;
    height: 18px;
  }

  .title-text {
    font-size: 16px;
  }

  .title-slash {
    font-size: 16px;
  }

  .title-english {
    font-size: 10px;
  }
}

@media screen and (max-width: 400px) {
  .zjzz {
    font-size: 12px;
  }

  .top-text {
    max-width: 65%;
    padding-right: 8px;
  }

  .top_left img {
    margin-left: 8px;
  }

  /* 在超小屏幕上进一步缩小图标 */
  .content_center_2 img,
  .section-title img,
  .topic-header img,
  .news-title img {
    width: 16px;
    height: 16px;
  }

  .box_list ul li a {
    min-width: 90px;
    padding: 0 10px;
  }
}

/* 移动端菜单样式 */
.mobile-menu-toggle {
  display: none;
  font-size: 24px;
  color: #fff;
  cursor: pointer;
  padding: 10px 15px;
}
</style>
