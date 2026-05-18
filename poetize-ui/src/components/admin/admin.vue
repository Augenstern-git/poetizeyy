<template>
  <div class="admin-layout" :class="{ 'is-collapse': isCollapse }">
    <sidebar :isCollapse="isCollapse"></sidebar>
    <div class="admin-main">
      <myHeader :isCollapse="isCollapse" @toggle-collapse="toggleCollapse"></myHeader>
      <div class="content-box">
        <div :class="{ 'admin-content': showAdminContent }">
          <router-view></router-view>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
  import myHeader from "./common/myHeader.vue";
  import sidebar from "./common/sidebar.vue";

  export default {
    components: {
      myHeader,
      sidebar
    },

    data() {
      return {
        isCollapse: this.$common.mobile()
      }
    },

    computed: {
      showAdminContent() {
        return !['/webEdit', '/userList', '/postList', '/postEdit'].includes(this.$route.path);
      }
    },

    watch: {},

    created() {
      // let sysConfig = this.$store.state.sysConfig;
      // if (!this.$common.isEmpty(sysConfig) && !this.$common.isEmpty(sysConfig['webStaticResourcePrefix'])) {
      //   let webStaticResourcePrefix = sysConfig['webStaticResourcePrefix'];
      //   const font = new FontFace("ZAHL-font", "url(" + webStaticResourcePrefix + "assets/font.woff2)");
      //   font.load();
      //   document.fonts.add(font);
      // }
      const font = new FontFace("ZAHL-font", "url(" + require("@/assets/font.woff2") + ")");
      font.load();
      document.fonts.add(font);
    },

    mounted() {

    },

    methods: {
      toggleCollapse() {
        this.isCollapse = !this.isCollapse;
      }
    }
  }
</script>

<style scoped>

  .admin-layout {
    position: relative;
    min-height: 100vh;
    background: #f5f7fb;
    display: flex;
  }

  .admin-main {
    display: flex;
    flex: 1;
    min-width: 0;
    flex-direction: column;
    margin-left: 220px;
    transition: margin-left .25s ease;
  }

  .admin-layout.is-collapse .admin-main {
    margin-left: 72px;
  }

  .content-box {
    flex: 1;
    min-width: 0;
    padding: 10px;
  }

  .admin-content {
    width: 100%;
    height: 100%;
    padding: 24px;
    overflow: auto;
    background: #ffffff;
    border-radius: 16px;
    box-shadow: 0 12px 30px rgba(15, 23, 42, 0.08);
  }

  .admin-layout /deep/ .handle-box {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 10px;
    padding: 12px 14px;
    border-radius: 12px;
    background: #f6f8fc;
    margin-bottom: 18px;
  }

  .admin-layout /deep/ .handle-select,
  .admin-layout /deep/ .handle-input {
    height: 36px;
  }

  .admin-layout /deep/ .el-input__inner {
    border-radius: 10px;
    border-color: #e2e8f0;
    height: 36px;
    line-height: 36px;
    background: #ffffff;
    color: #1f2937;
    transition: box-shadow .2s ease, border-color .2s ease;
  }

  .admin-layout /deep/ .el-input__inner:focus {
    border-color: #6366f1;
    box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.15);
  }

  .admin-layout /deep/ .el-textarea__inner {
    border-radius: 10px;
    border-color: #e2e8f0;
    transition: box-shadow .2s ease, border-color .2s ease;
  }

  .admin-layout /deep/ .el-textarea__inner:focus {
    border-color: #6366f1;
    box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.15);
  }

  .admin-layout /deep/ .el-button {
    border-radius: 10px;
  }

  .admin-layout /deep/ .el-button--primary {
    background: linear-gradient(135deg, #6366f1, #7c3aed);
    border: none;
    box-shadow: 0 6px 16px rgba(99, 102, 241, 0.25);
  }

  .admin-layout /deep/ .el-button--primary:hover,
  .admin-layout /deep/ .el-button--primary:focus {
    background: linear-gradient(135deg, #5458ea, #6d31db);
  }

  .admin-layout /deep/ .el-table {
    border-radius: 14px;
    overflow: hidden;
    background: #ffffff;
  }

  .admin-layout /deep/ .el-table th {
    background: #f1f5f9;
    color: #334155;
    font-weight: 600;
  }

  .admin-layout /deep/ .el-table td {
    color: #1f2937;
  }

  .admin-layout /deep/ .el-table::before {
    height: 0;
  }

  .admin-layout /deep/ .el-table--border,
  .admin-layout /deep/ .el-table--group {
    border: 1px solid #eef2f7;
  }

  .admin-layout /deep/ .el-table--border th,
  .admin-layout /deep/ .el-table--border td,
  .admin-layout /deep/ .el-table td,
  .admin-layout /deep/ .el-table th.is-leaf {
    border-color: #eef2f7;
  }

  .admin-layout /deep/ .el-tag {
    border-radius: 999px;
    padding: 0 10px;
  }

  .admin-layout /deep/ .el-switch.is-checked .el-switch__core {
    border-color: #6366f1;
    background-color: #6366f1;
  }

  .admin-layout /deep/ .el-pagination {
    padding: 10px 0 0;
  }

  .admin-layout /deep/ .el-pagination.is-background .el-pager li {
    border-radius: 8px;
  }

  .admin-layout /deep/ .el-pagination.is-background .el-pager li:not(.disabled).active {
    background-color: #6366f1;
  }

  .admin-layout /deep/ .el-dialog {
    border-radius: 16px;
    overflow: hidden;
  }

  .admin-layout /deep/ .el-dialog__header {
    padding: 18px 24px;
    background: #f8fafc;
  }

  .admin-layout /deep/ .el-dialog__body {
    padding: 20px 24px 24px;
  }

  .admin-layout /deep/ .el-form-item__label {
    color: #475569;
    font-weight: 600;
  }

  @media screen and (max-width: 550px) {
    .admin-content {
      padding: 12px;
    }
  }

</style>
