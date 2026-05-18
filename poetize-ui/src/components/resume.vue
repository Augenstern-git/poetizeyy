<template>
  <div>
    <div class="my-animation-slide-top">
      <twoPoem :isHitokoto="false"></twoPoem>
    </div>

    <div class="resume-page my-animation-slide-bottom" style="background: var(--background)">
      <div class="resume-container">
        <div class="resume-wrapper">
          <div class="resume-top">
            <div class="resume-title">
              <h1>个人简历</h1>
            </div>
            <div class="header-icons">
              <i class="el-icon-trophy"></i>
              <i class="el-icon-suitcase"></i>
              <i class="el-icon-edit"></i>
            </div>
          </div>

          <div class="resume-divider"></div>

          <div class="resume-content">
            <div class="section">
              <div class="section-header">
                <div class="section-title">基本信息</div>
              </div>
              <div class="section-content">
                <div class="info-grid">
                  <div class="info-row">
                    <div class="info-item">
                      <span class="label">姓　名：</span>
                      <span class="value">杨源</span>
                    </div>
                    <div class="info-item">
                      <span class="label">求职意向：</span>
                      <span class="value">云计算运维工程师</span>
                    </div>
                  </div>
                  <div class="info-row">
                    <div class="info-item">
                      <span class="label">民　族：</span>
                      <span class="value">侗　族</span>
                    </div>
                    <div class="info-item">
                      <span class="label">出生年月：</span>
                      <span class="value">2002.11</span>
                    </div>
                  </div>
                  <div class="info-row">
                    <div class="info-item">
                      <span class="label">性　别：</span>
                      <span class="value">男</span>
                    </div>
                    <div class="info-item">
                      <span class="label">电子邮箱：</span>
                      <span class="value">18474520281@163.com</span>
                    </div>
                  </div>
                  <div class="info-row">
                    <div class="info-item">
                      <span class="label">籍　贯：</span>
                      <span class="value">湖南芷江</span>
                    </div>
                    <div class="info-item">
                      <span class="label">联系方式：</span>
                      <span class="value">18474520281</span>
                    </div>
                  </div>
                </div>
                <div class="photo-container">
                  <img src="/assets/tx.jpg" alt="个人照片" />
                </div>
              </div>
            </div>

            <div class="section">
              <div class="section-header">
                <div class="section-title">教育背景</div>
              </div>
              <div class="section-content">
                <div class="education-item">
                  <div class="edu-header">
                    <span class="time">2024.09-至今</span>
                    <span class="school">张家界学院</span>
                    <span class="major">计算机科学与技术（本科）</span>
                  </div>
                  <div class="edu-details">
                    <p><span class="label">主修课程：</span>计算机网络、计算机组成原理、软件工程、操作系统、Linux、MySQL、NoSQL、Python自动化运维、Zabbix监控、Docker容器、Kubernetes等。</p>
                  </div>
                </div>
              </div>
            </div>

            <div class="section">
              <div class="section-header">
                <div class="section-title">专业技能</div>
              </div>
              <div class="section-content">
                <div class="skill-category">
                  <h4>Linux运维</h4>
                  <ul class="skill-list">
                    <li>熟练Linux操作系统，能对相关服务性能调优，定位故障并处理；具有TCP/IP等基础网络知识。</li>
                    <li>熟练使用shell以及文本处理工具grep、sed、awk等进行服务器日志分析、数据备份等；熟练编写自动化部署管理脚本。</li>
                    <li>熟练Nginx、LVS负载均衡原理与搭建方案；keepalived高可用方案；LNMP部署。</li>
                  </ul>
                </div>

                <div class="skill-category">
                  <h4>数据库与缓存</h4>
                  <ul class="skill-list">
                    <li>熟练掌握MySQL、熟悉索引优化、SQL调优、分库分表、读写分离等高性能数据库管理。</li>
                    <li>熟练掌握Redis，熟悉缓存设计、分布式锁、持久化机制，能够通过缓存提升系统性能。</li>
                  </ul>
                </div>

                <div class="skill-category">
                  <h4>容器化部署</h4>
                  <ul class="skill-list">
                    <li>熟练Docker、Kubernetes等容器化集群部署。</li>
                    <li>熟悉Zabbix等监控软件完成对网站多维度监控体系。</li>
                    <li>熟悉ansible、Git、GitLab、Jenkins实现自动化部署。</li>
                    <li>熟悉阿里云服务器ECS，CDN，RDS，SLB，ESS，OSS等相关技术。</li>
                  </ul>
                </div>
              </div>
            </div>

            <div class="section">
              <div class="section-header">
                <div class="section-title">项目经验</div>
              </div>
              <div class="section-content">
                <div class="project-item" style="margin-top: 20px;">
                  <div class="project-header">
                    <span class="time">2023.09-2023.11</span>
                    <span class="project-name">恵约尚品购服饰电商项目</span>
                    <span class="project-role">
                      <a href="http://gitee.com/yangyuans/huiyue" style="color: black;" target="_blank">项目链接</a>
                    </span>
                  </div>
                  <div class="project-details">
                    <p><span class="label">项目描述：</span>该项目为服饰电商程序，主要负责大型服饰市场需求，采用前后端分离实现移动web客户端，商家发布商品后用户可进行注册登录、特色服饰购买、商品添加购物车支付、订单查询等</p>
                    <p><span class="label">技术栈：</span>Vue全家桶+Vant组件库+Axiso+less</p>
                    <p><span class="label">项目功能：</span></p>
                    <p>1.登录采用Token+localStorage方式，避免Cookie的不安全性及Session的内存占用</p>
                    <p>2.项目采用Axiso请求+配置响应请求拦截器并对api二次封装并拦截</p>
                    <p>3.首页采用Vant图片懒加载方案可对用户初次访问首页达到快速信息浏览</p>
                    <p>4.商品搜索功能模块采用防抖优化，在输入中提升用户体验，</p>
                  </div>
                </div>
              </div>
            </div>

            <div class="section">
              <div class="section-header">
                <div class="section-title">技能证书</div>
              </div>
              <div class="section-content">
                <div class="cert-item">
                  <span class="cert-label">办公技能：</span>
                  <span class="cert-content">
                    <a href="#" class="cert-link" @click.prevent="showImage('cp')">计算机等级证书</a>，具有一定的文档编写能力
                  </span>
                </div>
                <div class="cert-item">
                  <span class="cert-label">专业技能：</span>
                  <span class="cert-content">
                    <a href="#" class="cert-link" @click.prevent="showImage('acp')">阿里云ACP证书</a> 和
                    <router-link to="/school" class="cert-link">网站制作</router-link>
                  </span>
                </div>
                <div class="cert-item">
                  <span class="cert-label">驾驶技能：</span>
                  <span class="cert-content">拥有C1驾驶证，有基本的驾驶能力</span>
                </div>
                <div class="cert-item">
                  <span class="cert-label">语言技能：</span>
                  <span class="cert-content">普通话二级乙等</span>
                </div>
              </div>
            </div>

            <el-dialog
              :visible.sync="dialogVisible"
              :title="dialogTitle"
              :append-to-body="true"
              :width="dialogWidth"
              destroy-on-close
              center
            >
              <div class="certificate-image">
                <img :src="currentImage" alt="证书图片" style="width: 100%;" />
              </div>
            </el-dialog>

            <div class="section">
              <div class="section-header">
                <div class="section-title">自我评价</div>
              </div>
              <div class="section-content">
                <p>本人做事积极主动且认真负责，能够快速适应新技术和新环境，具备问题分析与排除能力；能够在高压环境保持冷静，高效完成各项工作；具备良好的文字编写能力；为人诚恳，与人相处和谐，学习能力强。</p>
              </div>
            </div>
          </div>
        </div>
      </div>

      <myFooter></myFooter>
    </div>
  </div>
</template>

<script>
  const twoPoem = () => import("./common/twoPoem");
  const myFooter = () => import("./common/myFooter");

  export default {
    name: "Resume",
    components: {
      twoPoem,
      myFooter
    },
    data() {
      return {
        dialogVisible: false,
        dialogTitle: "",
        currentImage: ""
      };
    },
    computed: {
      dialogWidth() {
        return this.$common.mobile() ? "95%" : "50%";
      }
    },
    methods: {
      showImage(type) {
        if (type === "acp") {
          this.dialogTitle = "阿里云ACP证书";
          this.currentImage = "/assets/acp.jpg";
        } else if (type === "cp") {
          this.dialogTitle = "计算机等级证书";
          this.currentImage = "/assets/cp.jpg";
        }
        this.dialogVisible = true;
      }
    }
  };
</script>

<style scoped>
  .resume-page {
    width: 100%;
    min-height: 100vh;
  }

  .resume-container {
    display: flex;
    justify-content: center;
    padding: 30px 0 60px;
  }

  .resume-wrapper {
    width: 80%;
    max-width: 1000px;
    background-color: #fff;
    box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
    border-radius: 5px;
    overflow: hidden;
  }

  .resume-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px 30px;
  }

  .resume-title h1 {
    font-size: 32px;
    margin: 0;
    font-weight: normal;
    color: #607d8b;
  }

  .header-icons {
    display: flex;
  }

  .header-icons i {
    font-size: 22px;
    margin-left: 20px;
    color: #607d8b;
    cursor: pointer;
  }

  .resume-divider {
    height: 15px;
    background: linear-gradient(to right, #7ba9cc 90%, #c0c0c0);
    position: relative;
    margin-bottom: 20px;
  }

  .resume-divider::after {
    content: "";
    position: absolute;
    right: 0;
    top: 0;
    border-style: solid;
    border-width: 15px 15px 0 0;
    border-color: white transparent transparent transparent;
  }

  .resume-content {
    padding: 0 30px 30px;
  }

  .section {
    margin-bottom: 25px;
  }

  .section-header {
    position: relative;
    margin-bottom: 15px;
    display: flex;
    align-items: center;
  }

  .section-title {
    position: relative;
    background-color: #f0f0f0;
    padding: 6px 20px 6px 40px;
    font-weight: bold;
    font-size: 16px;
    color: #333;
    z-index: 1;
  }

  .section-title::before {
    content: "";
    position: absolute;
    left: 0;
    top: 0;
    width: 30px;
    height: 100%;
    background-color: #7ba9cc;
    clip-path: polygon(0 0, 100% 0, 80% 100%, 0 100%);
  }

  .section-header::after {
    content: "";
    position: absolute;
    left: 0;
    top: 50%;
    width: 100%;
    height: 1px;
    background-color: #ddd;
    z-index: 0;
  }

  .section-content {
    padding: 0 10px 0 15px;
  }

  .info-grid {
    display: inline-block;
    width: 70%;
    vertical-align: top;
  }

  .photo-container {
    display: inline-block;
    width: 25%;
    text-align: right;
    vertical-align: top;
  }

  .photo-container img {
    width: 100px;
    height: 120px;
    border: 1px solid #ddd;
    object-fit: cover;
  }

  .info-row {
    margin-bottom: 12px;
  }

  .info-item {
    display: inline-block;
    width: 48%;
    font-size: 14px;
    line-height: 1.5;
  }

  .label {
    font-weight: bold;
    color: #333;
  }

  .value {
    color: #555;
  }

  .education-item {
    margin-bottom: 15px;
  }

  .edu-header {
    margin-bottom: 10px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    width: 100%;
  }

  .time {
    display: inline-block;
    font-weight: bold;
    color: #333;
  }

  .edu-header .time {
    width: 30%;
    text-align: left;
  }

  .school {
    display: inline-block;
    font-weight: bold;
    color: #333;
    width: 30%;
    text-align: center;
  }

  .major {
    display: inline-block;
    color: #555;
    width: 40%;
    text-align: right;
  }

  .edu-details p {
    margin: 6px 0;
    line-height: 1.6;
    font-size: 14px;
    color: #333;
    text-align: justify;
  }

  .skill-category {
    margin-bottom: 15px;
  }

  .skill-category h4 {
    font-size: 15px;
    font-weight: bold;
    color: #333;
    margin: 10px 0 8px;
    position: relative;
    padding-left: 12px;
  }

  .skill-category h4::before {
    content: "";
    position: absolute;
    left: 0;
    top: 50%;
    transform: translateY(-50%);
    width: 6px;
    height: 6px;
    background-color: #7ba9cc;
    border-radius: 50%;
  }

  .skill-list {
    list-style: none;
    padding: 0;
    margin: 0;
  }

  .skill-list li {
    position: relative;
    padding-left: 12px;
    margin-bottom: 8px;
    font-size: 14px;
    line-height: 1.6;
    color: #333;
    text-align: justify;
  }

  .skill-list li::before {
    content: "•";
    position: absolute;
    left: 0;
    color: #7ba9cc;
  }

  .cert-item {
    margin-bottom: 10px;
    line-height: 1.6;
  }

  .cert-label {
    font-weight: bold;
    color: #333;
    font-size: 14px;
    display: inline-block;
    min-width: 80px;
  }

  .cert-content {
    color: #555;
    font-size: 14px;
  }

  .cert-link {
    color: #555;
    text-decoration: none;
    cursor: pointer;
  }

  .cert-link:hover {
    text-decoration: underline;
  }

  .project-header {
    margin-bottom: 10px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
  }

  .project-name {
    display: inline-block;
    font-weight: bold;
    color: #333;
    text-align: center;
    flex-grow: 1;
    padding: 0 15px;
  }

  .project-role {
    display: inline-block;
    color: #555;
    text-align: right;
    width: 20%;
  }

  .project-details p {
    margin: 6px 0;
    line-height: 1.6;
    font-size: 14px;
    color: #333;
    text-align: justify;
  }

  @media (max-width: 768px) {
    .resume-wrapper {
      width: 95%;
    }

    .info-grid,
    .photo-container {
      width: 100%;
      text-align: left;
    }

    .photo-container {
      margin-top: 15px;
    }

    .info-item {
      width: 100%;
      margin-bottom: 8px;
    }
  }
</style>
