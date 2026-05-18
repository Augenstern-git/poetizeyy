<template>
  <div class="sidebar" :class="{ 'is-collapse': isCollapse }">
    <div class="sidebar-brand">
      <img :src="logoUrl" alt="logo">
      <span v-show="!isCollapse">后台管理</span>
    </div>
    <el-menu class="sidebar-el-menu"
             background-color="transparent"
             text-color="#475569"
             active-text-color="#4f46e5"
             unique-opened
             :collapse="isCollapse"
             :default-active="$router.currentRoute.path"
             router>
      <template v-for="item in items">
        <template v-if="isBoss || !item.isBoss">
          <template v-if="item.subs">
            <el-submenu :index="item.index" :key="item.index">
              <template slot="title">
                <i :class="item.icon"></i>
                <span class="menu-text">{{ item.title }}</span>
              </template>
              <template v-for="subItem in item.subs">
                <el-submenu v-if="subItem.subs" :index="subItem.index" :key="subItem.index">
                  <template slot="title">
                    <span class="menu-text">{{ subItem.title }}</span>
                  </template>
                  <el-menu-item v-for="threeItem in subItem.subs" :key="threeItem.index" :index="threeItem.index">
                    <span class="menu-text">{{ threeItem.title }}</span>
                  </el-menu-item>
                </el-submenu>
                <el-menu-item v-else :index="subItem.index" :key="subItem.index">
                  <span class="menu-text">{{ subItem.title }}</span>
                </el-menu-item>
              </template>
            </el-submenu>
          </template>
          <template v-else>
            <el-menu-item :index="item.index" :key="item.index">
              <i :class="item.icon"></i>
              <span class="menu-text">{{ item.title }}</span>
            </el-menu-item>
          </template>
        </template>
      </template>
    </el-menu>
  </div>
</template>

<script>
  export default {
    props: {
      isCollapse: {
        type: Boolean,
        default: false
      }
    },

    data() {
      return {
        logoUrl: "/assets/zahlyq.png",
        isBoss: this.$store.state.currentAdmin.isBoss,
        items: [{
          icon: "el-icon-s-home",
          index: "/main",
          title: "系统首页",
          isBoss: true
        }, {
          icon: "el-icon-s-tools",
          index: "/webEdit",
          title: "网站设置",
          isBoss: true
        }, {
          icon: "el-icon-user-solid",
          index: "/userList",
          title: "用户管理",
          isBoss: true
        }, {
          icon: "el-icon-notebook-2",
          index: "/sortList",
          title: "分类管理",
          isBoss: true
        }, {
          icon: "el-icon-postcard",
          index: "/postList",
          title: "文章管理",
          isBoss: false
        }, {
          icon: "el-icon-edit-outline",
          index: "/commentList",
          title: "评论管理",
          isBoss: false
        }, {
          icon: "el-icon-s-comment",
          index: "/treeHoleList",
          title: "留言管理",
          isBoss: true
        }, {
          icon: "el-icon-paperclip",
          index: "/resourceList",
          title: "资源管理",
          isBoss: true
        }, {
          icon: "el-icon-bank-card",
          index: "/resourcePathList",
          title: "资源聚合",
          isBoss: true
        }, {
          icon: "el-icon-sugar",
          index: "/loveList",
          title: "表白墙",
          isBoss: true
        }, {
          icon: "el-icon-notebook-1",
          index: "/configList",
          title: "配置管理",
          isBoss: true
        }]
      }
    },

    computed: {},

    watch: {},

    created() {

    },

    mounted() {
    },

    methods: {}
  }
</script>

<style scoped>

  .sidebar {
    position: fixed;
    left: 0;
    top: 0;
    bottom: 0;
    display: flex;
    flex-direction: column;
    overflow-y: auto;
    width: 220px;
    min-width: 220px;
    user-select: none;
    overflow-x: hidden;
    background: #ffffff;
    box-shadow: 8px 0 24px rgba(15, 23, 42, 0.06);
    border-right: 1px solid rgba(148, 163, 184, 0.2);
    transition: width .3s ease-in-out, min-width .3s ease-in-out;
  }

  .sidebar.is-collapse {
    width: 72px;
    min-width: 72px;
  }

  .sidebar.is-collapse .menu-text {
    opacity: 0;
    max-width: 0;
    transform: translateX(-6px);
    pointer-events: none;
  }

  .sidebar.is-collapse .el-submenu__icon-arrow {
    opacity: 0;
    transform: translateX(-4px);
    pointer-events: none;
  }

  .sidebar.is-collapse .el-menu {
    width: 100%;
  }

  .sidebar.is-collapse .sidebar-brand {
    justify-content: center;
    padding: 0;
  }

  .sidebar.is-collapse .sidebar-el-menu {
    padding: 8px 0;
  }

  .sidebar.is-collapse .el-menu-item,
  .sidebar.is-collapse .el-submenu__title {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 0 !important;
    height: 44px;
    line-height: 44px;
    font-size: 0;
  }

  .sidebar.is-collapse .el-menu-item i,
  .sidebar.is-collapse .el-submenu__title i {
    margin-right: 0;
    font-size: 18px;
  }

  .sidebar::-webkit-scrollbar {
    width: 0;
  }

  .sidebar-brand {
    height: 56px;
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 0 18px;
    font-size: 14px;
    font-weight: 700;
    letter-spacing: 2px;
    color: #1e293b;
    border-bottom: 1px solid rgba(148, 163, 184, 0.2);
  }

  .sidebar-brand img {
    width: 20px;
    height: 20px;
    border-radius: 8px;
    object-fit: cover;
  }

  .sidebar-el-menu {
    background: transparent;
    border-right: none;
    padding: 8px;
  }

  .sidebar-el-menu .el-menu-item,
  .sidebar-el-menu .el-submenu__title {
    border-radius: 10px;
    height: 44px;
    line-height: 44px;
    margin: 6px 0;
    font-weight: 500;
  }

  .sidebar-el-menu .el-menu-item i,
  .sidebar-el-menu .el-submenu__title i {
    color: #64748b;
  }

  .sidebar-el-menu .menu-text {
    display: inline-block;
    max-width: 140px;
    overflow: hidden;
    white-space: nowrap;
    vertical-align: middle;
    opacity: 1;
    transform: translateX(0);
    transition: max-width .2s ease, opacity .2s ease, transform .2s ease;
  }

  .sidebar-el-menu .el-submenu__icon-arrow {
    transition: opacity .2s ease, transform .2s ease;
  }

  .sidebar-el-menu .el-menu-item.is-active {
    background: linear-gradient(135deg, rgba(99, 102, 241, 0.16), rgba(124, 58, 237, 0.16));
    color: #4f46e5;
  }

  .sidebar-el-menu .el-menu-item.is-active i {
    color: #4f46e5;
  }
</style>
