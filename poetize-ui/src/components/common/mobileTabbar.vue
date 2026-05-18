<template>
  <nav class="mobile-tabbar" aria-label="mobile tabbar">
    <div class="tabbar-inner" :style="tabbarStyle">
      <div
        v-for="tab in tabs"
        :key="tab.key"
        class="tab-item"
        :class="{ active: isActive(tab) }"
        @click="go(tab)"
      >
        <div class="tab-icon">{{ tab.icon }}</div>
        <div class="tab-title">{{ tab.title }}</div>
      </div>
    </div>
  </nav>
</template>

<script>
  export default {
    name: "mobileTabbar",
    data() {
      return {
        tabs: [
          { key: "blog", title: "博客", icon: "🏠", path: "/" },
          { key: "record", title: "博客", icon: "📒", path: "/sortCollection" },
          { key: "favorite", title: "百宝箱", icon: "🧰", path: "/favorite" },
          { key: "jotting", title: "随笔", icon: "🌈", path: "/jotting" },
          { key: "user", title: "个人中心", icon: "👤", path: "/user" }
        ]
      };
    },
    computed: {
      activeTabKey() {
        const p = (this.$route && this.$route.path) ? this.$route.path : "";
        if (p === "/" || p.startsWith("/article")) {
          return "blog";
        }
        if (p.startsWith("/sortCollection")) {
          return "record";
        }
        if (p.startsWith("/jotting")) {
          return "jotting";
        }
        if (p.startsWith("/favorite")) {
          return "favorite";
        }
        if (p.startsWith("/user")) {
          return "user";
        }
        return "blog";
      },
      tabbarStyle() {
        const themeMap = {
          blog: {
            c1: "rgba(255, 140, 120, 0.36)",
            c2: "rgba(255, 214, 140, 0.28)",
            c3: "rgba(120, 210, 255, 0.36)",
            accent: "#ff7a45",
            accentBg: "rgba(255, 122, 69, 0.12)"
          },
          record: {
            c1: "rgba(255, 120, 200, 0.36)",
            c2: "rgba(255, 180, 235, 0.30)",
            c3: "rgba(150, 210, 255, 0.34)",
            accent: "#ff5aa7",
            accentBg: "rgba(255, 90, 167, 0.12)"
          },
          jotting: {
            c1: "rgba(120, 210, 255, 0.36)",
            c2: "rgba(180, 255, 215, 0.30)",
            c3: "rgba(255, 210, 120, 0.34)",
            accent: "#1fb6ff",
            accentBg: "rgba(31, 182, 255, 0.12)"
          },
          favorite: {
            c1: "rgba(255, 180, 120, 0.36)",
            c2: "rgba(255, 230, 160, 0.30)",
            c3: "rgba(170, 215, 255, 0.30)",
            accent: "#ff8a00",
            accentBg: "rgba(255, 138, 0, 0.12)"
          },
          user: {
            c1: "rgba(160, 180, 255, 0.36)",
            c2: "rgba(205, 170, 255, 0.30)",
            c3: "rgba(255, 190, 220, 0.30)",
            accent: "#6f7bff",
            accentBg: "rgba(111, 123, 255, 0.12)"
          }
        };

        const t = themeMap[this.activeTabKey] || themeMap.blog;
        return {
          "--tabbar-c1": t.c1,
          "--tabbar-c2": t.c2,
          "--tabbar-c3": t.c3,
          "--tabbar-accent": t.accent,
          "--tabbar-accent-bg": t.accentBg
        };
      }
    },
    methods: {
      isActive(tab) {
        const p = (this.$route && this.$route.path) ? this.$route.path : "";
        if (tab.key === "blog") {
          return p === "/" || p.startsWith("/article");
        }
        return p === tab.path || p.startsWith(tab.path + "/");
      },
      go(tab) {
        if (this.$route && this.$route.path === tab.path) {
          return;
        }
        this.$router.push({ path: tab.path });
      }
    }
  };
</script>

<style scoped>
  .mobile-tabbar {
    position: fixed;
    left: 0;
    right: 0;
    bottom: 0;
    z-index: 120;
    user-select: none;
  }

  .tabbar-inner {
    height: 64px;
    padding-bottom: env(safe-area-inset-bottom);
    background:
      linear-gradient(90deg, var(--tabbar-c1) 0%, var(--tabbar-c2) 38%, var(--tabbar-c3) 100%),
      linear-gradient(180deg, rgba(255, 255, 255, 0.86) 0%, rgba(255, 255, 255, 0.95) 55%, rgba(255, 255, 255, 0.98) 100%),
      #ffffff;
    border-top: 1px solid rgba(0, 0, 0, 0.04);
    box-shadow: 0 -4px 12px rgba(0, 0, 0, 0.05);
    display: flex;
    align-items: center;
    justify-content: space-around;
  }

  .tab-item {
    flex: 1;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 4px;
    cursor: pointer;
    padding: 4px 0;
    color: rgba(0, 0, 0, 0.55);
    transition: all 0.2s ease;
  }

  .tab-icon {
    width: 36px;
    height: 36px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
    line-height: 1;
    transition: all 0.2s ease;
  }

  .tab-title {
    font-size: 12px;
    line-height: 1;
  }

  .tab-item.active {
    color: var(--tabbar-accent, var(--themeBackground));
    font-weight: 700;
  }

  .tab-item.active .tab-icon {
    background: var(--tabbar-accent-bg, rgba(0, 0, 0, 0.06));
    box-shadow: 0 6px 14px rgba(0, 0, 0, 0.12);
    transform: translateY(-6px) scale(1.12);
  }

  .tab-item.active .tab-title {
    transform: translateY(-4px);
  }

  @media screen and (min-width: 769px) {
    .mobile-tabbar {
      display: none;
    }
  }
</style>
