<template>
  <div>
    <!-- 框 -->
    <textarea
      class="comment-textarea"
      v-model="commentContent"
      placeholder="写下点什么..."
      maxlength="1000"/>

    <div class="comment-picture-preview"
         v-if="showPicturePreview && hidePictureUri && pictureUrls.length">
      <div class="comment-picture-preview-item" v-for="(url, i) in pictureUrls" :key="url + '-' + i">
        <img class="comment-picture-preview-img" :src="url" alt=""/>
        <div class="comment-picture-preview-remove" @click="removePicture(i)">×</div>
      </div>
    </div>
    <!-- 按钮 -->
    <div class="myBetween" style="margin-bottom: 10px">
      <div style="display: flex">
        <div :class="{'emoji-active':showEmoji}"
             @click="showEmoji = !showEmoji">
          <i class="el-icon-orange myEmoji"></i>
        </div>
        <div @click="openPicture()">
          <i class="el-icon-picture myPicture"></i>
        </div>
      </div>

      <div style="display: flex">
<!--        <proButton :info="'涂鸦'"-->
<!--                   v-show="!$common.mobile() && !disableGraffiti"-->
<!--                   @click.native="showGraffiti()"-->
<!--                   :before="$constant.before_color_1"-->
<!--                   :after="$constant.after_color_1"-->
<!--                   style="margin-right: 6px">-->
<!--        </proButton>-->
        <proButton :info="'提交'"
                   @click.native="submitComment()"
                   :before="$constant.before_color_2"
                   :after="$constant.after_color_2">
        </proButton>
      </div>
    </div>
    <!-- 表情 -->
    <emoji @addEmoji="addEmoji" :showEmoji="showEmoji"></emoji>

    <el-dialog title="图片"
               :visible.sync="showPicture"
               width="25%"
               :append-to-body="true"
               :close-on-click-modal="false"
               destroy-on-close
               center>
      <div>
        <uploadPicture :prefix="picturePrefix" @addPicture="addPicture" :maxSize="pictureMaxSize"
                       :maxNumber="pictureMaxNumber" @allSuccess="showPicture = false"></uploadPicture>
      </div>
    </el-dialog>
  </div>
</template>

<script>
  const emoji = () => import( "../common/emoji");
  const proButton = () => import( "../common/proButton");
  const uploadPicture = () => import( "../common/uploadPicture");

  export default {
    components: {
      emoji,
      proButton,
      uploadPicture
    },
    props: {
      disableGraffiti: {
        type: Boolean,
        default: false
      },
      hidePictureUri: {
        type: Boolean,
        default: true
      },
      showPicturePreview: {
        type: Boolean,
        default: true
      },
      pictureMaxSize: {
        type: Number,
        default: 10
      },
      pictureMaxNumber: {
        type: Number,
        default: 1
      },
      picturePrefix: {
        type: String,
        default: "commentPicture"
      }
    },
    data() {
      return {
        commentContent: "",
        showEmoji: false,
        showPicture: false,
        pictureUrls: [],
        picture: {
          name: this.$store.state.currentUser.username,
          url: ""
        }
      };
    },
    methods: {
      openPicture() {
        if (this.$common.isEmpty(this.$store.state.currentUser)) {
          this.$message({
            message: "请先登录！",
            type: "error"
          });
          return;
        }

        this.showPicture = true;
      },

      addPicture(res) {
        this.picture.url = res;
        if (this.hidePictureUri) {
          this.pictureUrls.push(res);
          this.picture.url = "";
          if (this.pictureMaxNumber === 1) {
            this.showPicture = false;
          }
          return;
        }
        this.savePicture(res);
      },
      savePicture(url) {
        let img = "[" + this.picture.name + "," + url + "]";
        this.commentContent += img;
        this.picture.url = "";
        if (this.pictureMaxNumber === 1) {
          this.showPicture = false;
        }
      },
      removePicture(index) {
        this.pictureUrls.splice(index, 1);
      },
      buildSubmitContent() {
        let content = (this.commentContent || "").trim();
        if (!this.hidePictureUri || this.pictureUrls.length === 0) {
          return content;
        }

        const name = this.$store.state.currentUser && this.$store.state.currentUser.username;
        this.pictureUrls.forEach(url => {
          content += "[" + name + "," + url + "]";
        });
        return content;
      },
      addEmoji(key) {
        this.commentContent += key;
      },
      showGraffiti() {
        if (this.$common.isEmpty(this.$store.state.currentUser)) {
          this.$message({
            message: "请先登录！",
            type: "error"
          });
          return;
        }

        this.commentContent = "";
        this.$emit("showGraffiti");
      },
      submitComment() {
        if (this.$common.isEmpty(this.$store.state.currentUser)) {
          this.$message({
            message: "请先登录！",
            type: "error"
          });
          return;
        }

        const submitContent = this.buildSubmitContent();
        if (submitContent === "") {
          this.$message({
            message: "你还没写呢~",
            type: "warning"
          });
          return;
        }

        this.$emit("submitComment", submitContent);
        this.commentContent = "";
        this.pictureUrls = [];
      }
    }
  }
</script>

<style scoped>
  .comment-picture-preview {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    grid-gap: 8px;
    margin-bottom: 10px;
  }

  .comment-picture-preview-item {
    position: relative;
    padding-bottom: 100%;
    border-radius: 4px;
    overflow: hidden;
    background: #f3f3f3;
  }

  .comment-picture-preview-img {
    position: absolute;
    left: 0;
    top: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
  }

  .comment-picture-preview-remove {
    position: absolute;
    right: 6px;
    top: 6px;
    width: 20px;
    height: 20px;
    border-radius: 10px;
    line-height: 20px;
    text-align: center;
    background: rgba(0, 0, 0, 0.55);
    color: #fff;
    cursor: pointer;
    user-select: none;
    z-index: 2;
  }

  .comment-textarea {
    border: 1px solid var(--lightGray);
    width: 100%;
    font-size: 14px;
    padding: 15px;
    min-height: 180px;
    /* 不改变大小 */
    resize: none;
    /* 不改变边框 */
    outline: none;
    border-radius: 4px;
    background-image: var(--commentURL);
    background-size: contain;
    background-repeat: no-repeat;
    background-position: 100%;
    margin-bottom: 10px;
  }

  .comment-textarea:focus {
    border-color: var(--themeBackground);
  }

  .myEmoji {
    font-size: 18px;
    cursor: pointer;
    transition: all 0.5s;
    margin-right: 12px;
  }

  .myEmoji:hover {
    transform: rotate(360deg);
    font-size: 22px;
  }

  .myPicture {
    font-size: 18px;
    cursor: pointer;
  }

  .emoji-active {
    color: var(--red);
  }
</style>
