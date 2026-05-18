<template>
  <div class="myFooter-wrap" v-show="showFooter">
    <div class="myFooter">
      <div class="footer-line">相信记录的力量！</div>
      <div class="footer-line footer-record">
        <span>Copyright © 小源子的站点 版权所有 | <a href="https://beian.miit.gov.cn/" target="_blank">湘ICP备2025130031号</a> | <a href="http://www.beian.gov.cn/portal/registerSystemInfo?recordcode=43122802000164" target="_blank"><img class="footer-record-logo" :src="recordLogo" alt="备案标识" />湘公网安备43122802000164号</a></span>
      </div>
      <div class="footer-line">本网站部分内容来源于网络，仅供大家学习与参考。</div>
      <div class="footer-line">本网站一切内容不代表本站立场，并不代表本站赞同其观点和对其真实性负责。</div>
      <div class="footer-line">如无意中侵犯了某个企业或个人的知识产权，请及时通过电子邮件(18474520281@163.com)告知我们，本网站将立即给予删除。</div>
    </div>
  </div>
</template>

<script>
  export default {
    props: {
      showFooter: {
        type: Boolean,
        default: true
      }
    },
    data() {
      return {
        recordLogo: "/assets/batb.png"
      }
    },
    created() {
    }
  }
</script>

<style scoped>
  .myFooter-wrap {
    user-select: none;
    animation: hideToShow 2s;
    background: var(--themeBackground) url("/assets/yj.jpg") center center / cover no-repeat;
    padding: 16px 0;
  }

  .myFooter {
    width: 95%;
    max-width: 1200px;
    margin: 0 auto;
    text-align: center;
    color: var(--white);
    padding: 8px 10px;
  }

  .footer-line {
    font-size: 14px;
    line-height: 1.9;
    color: var(--white);
  }

  .footer-line a {
    color: var(--white);
    text-decoration: none;
  }

  .footer-line a:hover {
    text-decoration: none;
  }

  .footer-record {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    flex-wrap: wrap;
    justify-content: center;
  }

  .footer-record-logo {
    width: 18px;
    height: 18px;
    object-fit: contain;
  }

  @media screen and (max-width: 768px) {
    .myFooter-wrap {
      padding: 12px 0;
    }

    .footer-line {
      font-size: 12px;
      line-height: 1.8;
    }
  }

</style>
