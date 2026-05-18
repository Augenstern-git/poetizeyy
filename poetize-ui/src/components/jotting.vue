<template>
  <div>
    <div class="my-animation-slide-top myCenter" style="position: relative;height: 45vh">
      <!-- 背景图片 -->
      <el-image class="my-el-image jotting-image"
                style="position: absolute"
                v-once
                lazy
                :src="$store.state.webInfo.randomCover[Math.floor(Math.random() * $store.state.webInfo.randomCover.length)]"
                fit="cover">
        <div slot="error" class="image-slot"></div>
      </el-image>
      <el-image style="position: absolute;height: 20vh;left: 10px;top: 0"
                v-once
                lazy
                :src="'/assets/cloud.png'"
                fit="cover">
        <div slot="error"></div>
      </el-image>
      <div class="jotting-title">
        <div style="font-size: 30px">🏖️随笔随心</div>
        <div style="font-size: 20px">随心所悦，阅读改变生活</div>
      </div>

      <div class="jotting-publish-fab"
           @click="openPublish()"
           v-if="!$common.isEmpty($store.state.currentUser)">
        <svg width="30" height="30" viewBox="0 0 1024 1024">
          <path d="M0 0h1024v1024H0V0z" fill="#202425" opacity=".01"></path>
          <path
            d="M989.866667 512c0 263.918933-213.947733 477.866667-477.866667 477.866667S34.133333 775.918933 34.133333 512 248.081067 34.133333 512 34.133333s477.866667 213.947733 477.866667 477.866667z"
            fill="#FF7744"></path>
          <path
            d="M512 221.866667A51.2 51.2 0 0 1 563.2 273.066667v187.733333H750.933333a51.2 51.2 0 0 1 0 102.4h-187.733333V750.933333a51.2 51.2 0 0 1-102.4 0v-187.733333H273.066667a51.2 51.2 0 0 1 0-102.4h187.733333V273.066667A51.2 51.2 0 0 1 512 221.866667z"
            fill="#FFFFFF"></path>
        </svg>
      </div>
    </div>

    <div class="jotting-container">
      <div class="jotting-content">
        <div>
          <div class="jotting-li"
               v-for="(treeHole, index) in treeHoleList"
               :key="index">
            <div class="jotting-post">
              <div class="jotting-post-head">
                <div class="jotting-post-avatar">
                  <el-avatar shape="square" :size="44"
                             :src="treeHole.avatar"></el-avatar>
                </div>
                <div class="jotting-post-user">
                  <div class="jotting-post-username">{{ treeHole.username }}</div>
                  <div class="jotting-post-text" v-html="treeHole.displayContent"></div>
                </div>
              </div>

              <div class="jotting-grid" :class="{'jotting-grid-single': treeHole.images.length === 1}"
                   v-if="!$common.isEmpty(treeHole.images)">
                <div class="jotting-grid-item" v-for="(img, i) in treeHole.images" :key="i">
                  <img loading="lazy" class="jotting-grid-img" :src="img" alt=""/>
                </div>
              </div>

              <div class="jotting-post-foot">
                <div class="jotting-time">{{ $common.getDateDiff(treeHole.createTime) }}</div>
                <div class="jotting-post-actions">
                  <div @click="deleteTreeHole(treeHole.id)"
                       class="jotting-delete"
                       v-if="!$common.isEmpty($store.state.currentUser) && $store.state.currentUser.id === treeHole.userId">
                    <svg viewBox="0 0 1024 1024" width="16" height="16" style="vertical-align: -3px;">
                      <path
                        d="M921.1392 155.392h-270.592v-48.2816c0-22.7328-18.432-41.1648-41.1648-41.1648H426.3424a41.1648 41.1648 0 0 0-41.1648 41.1648v48.2816H110.6432c-14.1312 0-25.6 11.4688-25.6 25.6s11.4688 25.6 25.6 25.6h810.496c14.1312 0 25.6-11.4688 25.6-25.6s-11.4688-25.6-25.6-25.6zM170.8032 260.0448v592.8448c0 50.8928 41.2672 92.16 92.16 92.16h500.6848c50.8928 0 92.16-41.2672 92.16-92.16V260.0448H170.8032z m249.1392 462.7968c0 14.1312-11.4688 25.6-25.6 25.6s-25.6-11.4688-25.6-25.6V443.0848c0-14.1312 11.4688-25.6 25.6-25.6s25.6 11.4688 25.6 25.6v279.7568z m243.1488 0c0 14.1312-11.4688 25.6-25.6 25.6s-25.6-11.4688-25.6-25.6V443.0848c0-14.1312 11.4688-25.6 25.6-25.6s25.6 11.4688 25.6 25.6v279.7568z"
                        fill="#FF623E"></path>
                    </svg>
                  </div>
                  <div class="jotting-action-wrap" @click.stop>
                    <div class="jotting-more" @click.stop="toggleActionMenu(treeHole)">··</div>
                    <div class="jotting-action-menu" v-if="activeActionId === treeHole.id" @click.stop>
                      <div class="jotting-action-item" @click="likeTreeHole(treeHole)">
                        <svg viewBox="0 0 1024 1024" width="14" height="14">
                          <path
                            d="M512 938.666667l-53.333333-48.853334C270.506667 719.36 149.333333 606.506667 149.333333 468.48 149.333333 355.84 238.506667 266.666667 351.146667 266.666667c62.293333 0 122.026667 29.013333 160.853333 76.373333C550.826667 295.68 610.56 266.666667 672.853333 266.666667 785.493333 266.666667 874.666667 355.84 874.666667 468.48c0 138.026667-121.173333 250.88-309.333334 421.333333L512 938.666667z"
                            fill="#FFFFFF"></path>
                        </svg>
                        <span>赞</span>
                      </div>
                      <div class="jotting-action-divider"></div>
                      <div class="jotting-action-item" @click="openCommentFromMenu(treeHole)">
                        <svg viewBox="0 0 1024 1024" width="14" height="14">
                          <path
                            d="M512 128c212.064 0 384 143.296 384 320 0 99.2-54.528 187.84-140.224 246.464L768 896l-173.44-104.064A459.264 459.264 0 0 1 512 800c-212.064 0-384-143.296-384-320s171.936-352 384-352z"
                            fill="#FFFFFF"></path>
                        </svg>
                        <span>评论</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <div class="jotting-like-bar" v-if="treeHole.likeUsers && treeHole.likeUsers.length" @click.stop>
                <svg viewBox="0 0 1024 1024" width="14" height="14" style="vertical-align: -2px;">
                  <path
                    d="M512 938.666667l-53.333333-48.853334C270.506667 719.36 149.333333 606.506667 149.333333 468.48 149.333333 355.84 238.506667 266.666667 351.146667 266.666667c62.293333 0 122.026667 29.013333 160.853333 76.373333C550.826667 295.68 610.56 266.666667 672.853333 266.666667 785.493333 266.666667 874.666667 355.84 874.666667 468.48c0 138.026667-121.173333 250.88-309.333334 421.333333L512 938.666667z"
                    fill="#607199"></path>
                </svg>
                <div class="jotting-like-users">{{ treeHole.likeUsers.join('，') }}</div>
              </div>

              <div v-if="currentTreeHole !== null && treeHole.id === currentTreeHole.id"
                   class="jotting-comment">
                <comment :type="'jotting'" :source="treeHole.id" :userId="treeHole.userId"
                         @change="changeTotal"></comment>
              </div>
            </div>
          </div>
        </div>
        <div class="pagination-wrap">
          <div @click="launch()" class="pagination" v-if="pagination.total !== treeHoleList.length">
            下一页
          </div>
          <div v-else style="user-select: none">
            ~~到底啦~~
          </div>
        </div>
      </div>

      <!-- 页脚 -->
      <myFooter :showFooter="showFooter"></myFooter>
    </div>
    <el-dialog title="随笔"
               :visible.sync="weiYanDialogVisible"
               width="40%"
               :before-close="handleClose"
               :append-to-body="true"
               custom-class="jotting-publish-dialog"
               destroy-on-close
               :close-on-click-modal="false"
               center>
      <div>
        <div class="myCenter" style="padding-bottom: 20px">
          <el-radio-group v-model="isPublic">
            <el-radio-button :label="true">公开</el-radio-button>
            <el-radio-button :label="false">私密</el-radio-button>
          </el-radio-group>
        </div>
        <commentBox :disableGraffiti="true"
                    :hidePictureUri="true"
                    :showPicturePreview="true"
                    :pictureMaxNumber="9"
                    :pictureMaxSize="10"
                    @submitComment="submitWeiYan">
        </commentBox>
      </div>
    </el-dialog>
  </div>
</template>

<script>
const myFooter = () => import("./common/myFooter");
const comment = () => import("./comment/comment");
const commentBox = () => import("./comment/commentBox");

export default {
  components: {
    myFooter,
    comment,
    commentBox,
  },

  data() {
    return {
      treeHoleList: [],
      currentTreeHole: null,
      activeActionId: null,
      pagination: {
        current: 1,
        size: 10,
        total: 0,
        userId: null
      },
      weiYanDialogVisible: false,
      isPublic: true,
      showFooter: false
    }
  },

  computed: {},

  watch: {},

  created() {
    this.getWeiYan();
  },

  mounted() {
    document.addEventListener("click", this.onGlobalClick);
  },

  beforeDestroy() {
    document.removeEventListener("click", this.onGlobalClick);
  },

  methods: {
    onGlobalClick() {
      this.activeActionId = null;
    },
    changeTotal(total) {
      this.currentTreeHole.commentCount = total;
    },
    toggleActionMenu(treeHole) {
      if (this.activeActionId === treeHole.id) {
        this.activeActionId = null;
      } else {
        this.activeActionId = treeHole.id;
      }
    },
    likeTreeHole(treeHole) {
      if (this.$common.isEmpty(this.$store.state.currentUser)) {
        this.$message({
          message: "请先登录！",
          type: "error"
        });
        return;
      }

      const flag = !Boolean(treeHole.liked);
      this.$http.get(this.$constant.baseURL + "/weiYan/like", {id: treeHole.id, flag: flag})
        .then((res) => {
          treeHole.liked = res.data.liked;
          treeHole.likeCount = res.data.likeCount;
          treeHole.likeUsers = res.data.likeUsers || [];
        })
        .catch((error) => {
          this.$message({
            message: error.message,
            type: "error"
          });
        });
      this.activeActionId = null;
    },
    openCommentFromMenu(treeHole) {
      this.activeActionId = null;
      this.openComment(treeHole);
    },
    openPublish() {
      if (this.$common.isEmpty(this.$store.state.currentUser)) {
        this.$message({
          message: "请先登录！",
          type: "error"
        });
        return;
      }
      this.ensureCommentBg();
      this.weiYanDialogVisible = true;
    },
    ensureCommentBg() {
      let root = document.querySelector(":root");
      if (!root) {
        return;
      }
      let commentUrl = getComputedStyle(root).getPropertyValue("--commentURL");
      if (commentUrl && commentUrl.trim() !== "") {
        return;
      }
      let prefix = this.$store.state.sysConfig && this.$store.state.sysConfig['webStaticResourcePrefix'];
      // if (prefix) {
      //   root.style.setProperty("--commentURL", "url(" + prefix + "assets/commentURL.png)");
      // }
      root.style.setProperty("--commentURL", "url(/assets/commentURL.png)");
    },
    parseTreeHoleContent(content) {
      let images = [];
      if (this.$common.isEmpty(content)) {
        return {
          displayContent: "",
          images: images
        };
      }

      let text = content.replace(/\[[^\[\]]+?,[^\[\]]+?\]/g, (word) => {
        let index = word.indexOf(",");
        if (index > -1) {
          let arr = word.replace("[", "").replace("]", "").split(",");
          if (arr.length >= 2 && images.length < 9) {
            images.push(arr[1]);
          }
          return "";
        }
        return word;
      });

      text = text.replace(/\n{2,}/g, '<div style="height: 12px"></div>');
      text = text.replace(/\n/g, '<br/>');
      text = this.$common.faceReg(text);

      return {
        displayContent: text,
        images: images
      };
    },
    openComment(treeHole) {
      if (this.currentTreeHole !== treeHole) {
        this.currentTreeHole = treeHole;
      } else {
        this.currentTreeHole = null;
      }
    },
    launch() {
      if (this.pagination.total !== this.treeHoleList.length) {
        this.pagination.current = this.pagination.current + 1;
        this.getWeiYan();
      } else {
        this.$message({
          message: "~~到底啦~~",
          type: "warning"
        });
      }
    },
    handleClose() {
      this.weiYanDialogVisible = false;
    },
    submitWeiYan(content) {
      let weiYan = {
        content: content,
        isPublic: this.isPublic
      };

      this.$http.post(this.$constant.baseURL + "/weiYan/saveWeiYan", weiYan)
        .then((res) => {
          this.getWeiYan(true);
        })
        .catch((error) => {
          this.$message({
            message: error.message,
            type: "error"
          });
        });
      this.handleClose();
    },
    deleteTreeHole(id) {
      if (this.$common.isEmpty(this.$store.state.currentUser)) {
        this.$message({
          message: "请先登录！",
          type: "error"
        });
        return;
      }

      this.$confirm('确认删除？', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'success',
        center: true
      }).then(() => {
        this.$http.get(this.$constant.baseURL + "/weiYan/deleteWeiYan", {id: id})
          .then((res) => {
            this.$message({
              type: 'success',
              message: '删除成功!'
            });
            this.getWeiYan(true);
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          });
      }).catch(() => {
        this.$message({
          type: 'success',
          message: '已取消删除!'
        });
      });
    },
    getWeiYan(reset) {
      if (reset) {
        this.pagination.current = 1;
        this.treeHoleList = [];
        this.currentTreeHole = null;
        this.activeActionId = null;
      }
      this.$http.post(this.$constant.baseURL + "/weiYan/listWeiYan", this.pagination)
        .then((res) => {
          this.showFooter = false;
          if (!this.$common.isEmpty(res.data)) {
            res.data.records.forEach(c => {
              const parsed = this.parseTreeHoleContent(c.content);
              c.displayContent = parsed.displayContent;
              c.images = parsed.images;
              c.likeUsers = c.likeUsers || [];
            });
            this.treeHoleList = this.treeHoleList.concat(res.data.records);
            this.pagination.total = res.data.total;
          }
          this.$nextTick(() => {
            this.showFooter = true;
            this.$common.imgShow(".jotting-content .jotting-grid-img");
          });
        })
        .catch((error) => {
          this.$message({
            message: error.message,
            type: "error"
          });
        });
    }
  }
}
</script>

<style scoped>
.jotting-title {
  z-index: 10;
  letter-spacing: 4px;
  line-height: 40px;
  font-weight: bold;
  text-align: center;
  color: var(--white);
}

.jotting-image::before {
  position: absolute;
  width: 100%;
  height: 100%;
  background-color: var(--translucent);
  content: "";
}

.jotting-publish-fab {
  position: absolute;
  bottom: 80px;
  right: 15%;
  cursor: pointer;
  animation: scale 1.5s ease-in-out infinite;
}

.jotting-container {
  background: var(--background);
  animation: slide-bottom 1s;
  background-image: linear-gradient(90deg, rgba(60, 10, 30, 0.05) 5%, transparent 0), linear-gradient(1turn, rgba(60, 10, 30, 0.05) 5%, transparent 0);
  background-size: 20px 20px;
}

.jotting-delete {
  margin-left: 10px;
  cursor: pointer;
}

.jotting-li {
  padding: 16px 12px;
  background: var(--background);
  border-bottom: 1px solid #e6e6e6;
}

.jotting-li:last-child {
  border-bottom: none;
}

.jotting-post {
  background: transparent;
  border-radius: 0;
  padding: 0;
  box-shadow: none;
}

.jotting-post-head {
  display: flex;
}

.jotting-post-avatar {
  margin: 4px 12px 0 0;
}

.jotting-post-user {
  flex: 1;
  min-width: 0;
}

.jotting-post-username {
  color: #607199;
  font-size: 16px;
  font-weight: 600;
  line-height: 22px;
}

.jotting-post-text {
  margin-top: 6px;
  margin-right: 8px;
  letter-spacing: 1px;
  line-height: 1.45;
  word-break: break-word;
}

.jotting-grid {
  margin-top: 10px;
  /* 图片左侧留白：用于和文案区域对齐（可按需调整） */
  margin-left: 56px;
  width: calc(100% - 56px);
  /* 多图(>=2)整体大小：调这个即可放大/缩小多图区域 */
  max-width: 410px;
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  grid-gap: 6px;
}

.jotting-grid.jotting-grid-single {
  /* 单图大小：调这个即可放大/缩小单图区域 */
  max-width: 240px;
  grid-template-columns: 1fr;
}

.jotting-grid-item {
  position: relative;
  width: 100%;
  padding-bottom: 100%;
  overflow: hidden;
  border-radius: 4px;
  background: #f3f3f3;
}

.jotting-grid-img {
  position: absolute;
  left: 0;
  top: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
  cursor: pointer;
}

.jotting-post-foot {
  margin-top: 12px;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.jotting-post-actions {
  display: flex;
  align-items: center;
}

.jotting-action-wrap {
  position: relative;
}

.jotting-action-menu {
  position: absolute;
  right: 34px;
  bottom: -2px;
  display: flex;
  align-items: center;
  background: rgba(60, 60, 60, 0.96);
  color: #fff;
  z-index: 10;
  min-height: 32px;
  padding: 0 2px;
  border-radius: 6px;
  box-shadow: 0 6px 16px rgba(0, 0, 0, 0.18);
}

.jotting-action-menu::after {
  content: "";
  position: absolute;
  right: -6px;
  top: 50%;
  transform: translateY(-50%);
  border-left: 6px solid rgba(60, 60, 60, 0.96);
  border-top: 6px solid transparent;
  border-bottom: 6px solid transparent;
}

.jotting-action-item {
  padding: 0 14px;
  font-size: 13px;
  cursor: pointer;
  user-select: none;
  display: flex;
  align-items: center;
  height: 32px;
}

.jotting-action-item:hover {
  background: rgba(255, 255, 255, 0.08);
}

.jotting-action-item span {
  margin-left: 6px;
  white-space: nowrap;
}

.jotting-action-item {
  min-width: 64px;
  justify-content: center;
}

.jotting-action-divider {
  width: 1px;
  height: 16px;
  background: rgba(255, 255, 255, 0.25);
}

.jotting-more {
  cursor: pointer;
  user-select: none;
  margin-left: 12px;
  padding: 2px 10px;
  border-radius: 0;
  background: #f7f7f7;
  color: #666;
  font-weight: 700;
  line-height: 18px;
}

.jotting-comment {
  margin-top: 10px;
}

.jotting-like-bar {
  margin-top: 10px;
  margin-left: 56px;
  width: calc(100% - 56px);
  background: #f7f7f7;
  padding: 8px 10px;
  border-radius: 6px;
  display: flex;
  align-items: center;
  color: #607199;
  font-weight: 600;
}

.jotting-like-users {
  margin-left: 6px;
  word-break: break-word;
}

.jotting-content {
  max-width: 700px;
  width: 80%;
  background: var(--background);
  border-radius: 0;
  margin: 0 auto;
  /* 外层内容块上下位置：用 margin-top 控制，避免覆盖页脚 */
  margin-top: 20px;
  padding: 0 0 30px;
  box-shadow: none;
}

.pagination-wrap {
  display: flex;
  justify-content: center;
  margin-top: 40px;
  font-size: 14px;
  font-weight: bold;
}

.pagination {
  padding: 7px 14px;
  border: 1px solid var(--lightGray);
  border-radius: 0;
  color: var(--greyFont);
  user-select: none;
  cursor: pointer;
}

.pagination:hover {
  border: 1px solid var(--themeBackground);
  color: var(--themeBackground);
  box-shadow: 0 0 5px var(--themeBackground);
}

.jotting-username {
  color: #607199;
  font-size: 16px;
  font-weight: 600;
  margin-right: 5px;
}

.jotting-lv {
  color: var(--green);
  border: 1px solid var(--green);
  border-radius: 0.2rem;
  font-size: 12px;
  padding: 2px 4px;
  margin-right: 5px;
}

.jotting-time {
  margin-top: 5px;
  margin-left: 56px;
  font-size: 14px;
  color: var(--greyFont);
  user-select: none;
}

hr {
  position: relative;
  margin: 10px auto;
  border: 1px solid #f5f5f5;
  overflow: visible;
}

@media screen and (max-width: 700px) {
  .jotting-content {
    width: 100%;
  }

  .jotting-publish-fab {
    right: 20px;
  }
}

@media screen and (max-width: 450px) {

  .jotting-content {
    padding: 0 0 30px;
  }
}

</style>
