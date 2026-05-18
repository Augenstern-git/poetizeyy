<template>
  <div>
    <div class="my-animation-slide-top">
      <twoPoem :isHitokoto="false"></twoPoem>
    </div>

    <div class="sort-collection-page my-animation-slide-bottom">
      <div class="collection-content">
        <div class="collection-hero">
          <div class="collection-title">
            <span>全部分类</span>
            <span class="collection-count">{{ sortInfo.length }}</span>
          </div>
          <div class="collection-subtitle">把所有记录收进一个会呼吸的合集里</div>
        </div>

        <div class="collection-grid">
          <div class="collection-card shadow-box"
               v-for="(sort, index) in sortInfo"
               :key="sort.id"
               @click="$router.push({path: '/sort', query: {sortId: sort.id}})">
            <div class="collection-cover" :style="getCoverStyle(index)">
              <div class="collection-badge">{{ getCount(sort) }}篇</div>
              <div class="collection-cover-text">
                <div class="cover-title">{{ sort.sortName }}</div>
                <div class="cover-subtitle">{{ getSlogan(index) }}</div>
              </div>
            </div>
            <div class="collection-body">
              <div class="collection-name">{{ sort.sortName }}</div>
              <div class="collection-desc" v-if="!$common.isEmpty(sort.sortDescription)">{{ sort.sortDescription }}</div>
              <div class="collection-desc" v-else>暂无描述</div>
            </div>
          </div>
        </div>
      </div>

      <div class="collection-footer">
        <myFooter></myFooter>
      </div>
    </div>
  </div>
</template>

<script>
  const myFooter = () => import("./common/myFooter");
  const twoPoem = () => import("./common/twoPoem");

  export default {
    components: {
      myFooter,
      twoPoem
    },
    computed: {
      sortInfo() {
        return this.$store.state.sortInfo || [];
      }
    },
    methods: {
      getCover(index) {
        const webInfo = this.$store.state.webInfo || {};
        const covers = webInfo.randomCover || [];
        if (covers.length > 0) {
          return covers[index % covers.length];
        }
        return webInfo.backgroundImage || "";
      },
      getCoverStyle(index) {
        const cover = this.getCover(index);
        if (!this.$common.isEmpty(cover)) {
          return {
            backgroundImage: this.getGradient(index) + ", url(" + cover + ")"
          };
        }
        return {
          backgroundImage: this.getGradient(index)
        };
      },
      getGradient(index) {
        const gradients = [
          "linear-gradient(135deg, rgba(255, 178, 140, 0.95), rgba(255, 120, 160, 0.92))",
          "linear-gradient(135deg, rgba(130, 200, 255, 0.95), rgba(110, 140, 255, 0.92))",
          "linear-gradient(135deg, rgba(170, 255, 214, 0.95), rgba(70, 200, 180, 0.92))",
          "linear-gradient(135deg, rgba(255, 220, 140, 0.95), rgba(255, 160, 90, 0.92))",
          "linear-gradient(135deg, rgba(215, 170, 255, 0.95), rgba(145, 120, 255, 0.92))",
          "linear-gradient(135deg, rgba(255, 160, 200, 0.95), rgba(255, 110, 140, 0.92))",
          "linear-gradient(135deg, rgba(160, 220, 255, 0.95), rgba(130, 180, 255, 0.92))",
          "linear-gradient(135deg, rgba(190, 255, 200, 0.95), rgba(120, 230, 160, 0.92))"
        ];
        return gradients[index % gradients.length];
      },
      getSlogan(index) {
        const slogans = [
          "在小源子的站点里收藏热爱",
          "把灵感装进会发光的分类",
          "每一页都是新的惊喜",
          "把成长写进这里",
          "给未来的自己留一封信",
          "慢慢记录才最浪漫",
          "把故事存成星光",
          "每一次点击都有回响"
        ];
        return slogans[index % slogans.length];
      },
      getCount(sort) {
        return sort.countOfSort || sort.articleCount || sort.count || 0;
      }
    }
  }
</script>

<style scoped>
  .sort-collection-page {
    background: var(--background);
    min-height: 100vh;
    padding: 40px 0 0;
    display: flex;
    flex-direction: column;
  }

  .collection-content {
    flex: 1;
    padding-bottom: 20px;
  }

  .collection-hero {
    width: 90%;
    max-width: 1200px;
    margin: 0 auto 24px;
    padding: 18px 22px;
    border-radius: 16px;
    background: linear-gradient(120deg, rgba(255, 255, 255, 0.9), rgba(255, 255, 255, 0.72));
    box-shadow: 0 10px 26px rgba(0, 0, 0, 0.08);
    backdrop-filter: blur(10px);
    -webkit-backdrop-filter: blur(10px);
  }

  .collection-title {
    font-size: 22px;
    color: var(--fontColor);
    font-weight: 700;
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .collection-count {
    font-size: 13px;
    background: var(--themeBackground);
    color: var(--white);
    padding: 3px 10px;
    border-radius: 999px;
    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.12);
  }

  .collection-subtitle {
    margin-top: 6px;
    color: var(--greyFont);
    font-size: 14px;
    letter-spacing: 1px;
  }

  .collection-grid {
    width: 90%;
    max-width: 1200px;
    margin: 0 auto 40px;
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 18px;
  }

  .collection-card {
    border-radius: 14px;
    overflow: hidden;
    background: rgba(255, 255, 255, 0.9);
    cursor: pointer;
    transition: transform 0.25s ease, box-shadow 0.25s ease;
  }

  .collection-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 16px 30px rgba(0, 0, 0, 0.12);
  }

  .collection-cover {
    height: 130px;
    background-size: cover;
    background-position: center;
    position: relative;
  }

  .collection-cover::after {
    content: "";
    position: absolute;
    inset: 0;
    background: linear-gradient(180deg, rgba(0, 0, 0, 0.08), rgba(0, 0, 0, 0.2));
  }

  .collection-cover-text {
    position: absolute;
    inset: 0;
    z-index: 1;
    display: flex;
    flex-direction: column;
    justify-content: flex-end;
    padding: 16px;
    color: var(--white);
  }

  .collection-footer {
    margin-top: auto;
  }

  .cover-title {
    font-size: 16px;
    font-weight: 700;
    letter-spacing: 1px;
    text-shadow: 0 8px 16px rgba(0, 0, 0, 0.25);
  }

  .cover-subtitle {
    font-size: 12px;
    margin-top: 6px;
    opacity: 0.92;
    text-shadow: 0 8px 16px rgba(0, 0, 0, 0.25);
  }

  .collection-badge {
    position: absolute;
    right: 10px;
    top: 10px;
    z-index: 1;
    padding: 4px 10px;
    border-radius: 999px;
    background: linear-gradient(120deg, #4aa3ff, #6d6bff);
    color: #fff;
    font-size: 12px;
    font-weight: 600;
    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2);
  }

  .collection-body {
    padding: 12px 14px 14px;
  }

  .collection-name {
    font-size: 15px;
    font-weight: 700;
    color: var(--fontColor);
    line-height: 1.4;
    margin-bottom: 6px;
  }

  .collection-desc {
    font-size: 12px;
    color: var(--greyFont);
    line-height: 1.6;
    min-height: 36px;
  }

  @media screen and (max-width: 1200px) {
    .collection-grid {
      grid-template-columns: repeat(3, minmax(0, 1fr));
    }
  }

  @media screen and (max-width: 900px) {
    .collection-grid {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }

  @media screen and (max-width: 600px) {
    .collection-grid {
      grid-template-columns: 1fr;
    }
  }
</style>
