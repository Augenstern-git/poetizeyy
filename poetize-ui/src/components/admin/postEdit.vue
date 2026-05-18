<template>
  <el-card class="box-card">
    <div slot="header" class="clearfix header-title">
      <div class="section-title">
        <i class="el-icon-edit-outline"></i>
        <span>{{ id ? '编辑文章' : '新增文章' }}</span>
      </div>
      <div class="header-actions">
        <el-button type="primary" size="small" icon="el-icon-check" @click="submitForm('ruleForm')">保存文章</el-button>
        <el-button type="danger" size="small" icon="el-icon-refresh-left" @click="resetForm('ruleForm')">重置</el-button>
        <el-button size="small" icon="el-icon-back" @click="$router.go(-1)">返回</el-button>
      </div>
    </div>
    
    <el-form :model="article" :rules="rules" ref="ruleForm" label-width="80px" class="demo-ruleForm">
      <el-tabs v-model="activeTab" type="border-card">
        <el-tab-pane name="base">
          <span slot="label"><i class="el-icon-document"></i> 基本信息</span>
          <div class="form-section">
            <el-row :gutter="20">
              <el-col :span="16">
                <el-form-item label="文章标题" prop="articleTitle">
                  <el-input maxlength="100" v-model="article.articleTitle" placeholder="请输入文章标题" show-word-limit></el-input>
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item label="视频链接" prop="videoUrl">
                  <el-input maxlength="1000" v-model="article.videoUrl" placeholder="可选，输入视频链接"></el-input>
                </el-form-item>
              </el-col>
            </el-row>

            <div class="form-section-header">发布设置</div>
            <el-row :gutter="20">
              <el-col :span="12">
                <el-form-item label="文章分类" prop="sortId">
                  <el-select v-model="article.sortId" placeholder="请选择分类" style="width: 100%">
                    <el-option
                      v-for="item in sorts"
                      :key="item.id"
                      :label="item.sortName"
                      :value="item.id">
                    </el-option>
                  </el-select>
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="文章标签" prop="labelId">
                  <el-select v-model="article.labelId" placeholder="请选择标签" style="width: 100%">
                    <el-option
                      v-for="item in labelsTemp"
                      :key="item.id"
                      :label="item.labelName"
                      :value="item.id">
                    </el-option>
                  </el-select>
                </el-form-item>
              </el-col>
            </el-row>

            <el-row :gutter="20">
              <el-col :span="6">
                <el-form-item label="访问权限" prop="viewType">
                  <el-select v-model="article.viewType" placeholder="访问类型" style="width: 100%">
                    <el-option key="1" label="公开" value="public"></el-option>
                    <el-option key="2" label="登录" value="login"></el-option>
                    <el-option key="3" label="用户等级" value="userLv"></el-option>
                    <el-option key="4" label="密码" value="password"></el-option>
                  </el-select>
                </el-form-item>
              </el-col>
              
              <el-col :span="6" v-if="!$common.isEmpty(article.viewType) && article.viewType !== 'public' && article.viewType !== 'login'">
                <el-form-item label="权限条件" prop="viewValue">
                  <template v-if="article.viewType === 'userLv'">
                    <el-select v-model="article.viewValue" placeholder="选择等级" style="width: 100%">
                      <el-option key="1" label="VIP1" value="1"></el-option>
                      <el-option key="2" label="VIP2" value="2"></el-option>
                      <el-option key="3" label="VIP3" value="3"></el-option>
                      <el-option key="4" label="VIP4" value="4"></el-option>
                      <el-option key="5" label="VIP5" value="5"></el-option>
                      <el-option key="6" label="VIP6" value="6"></el-option>
                    </el-select>
                  </template>
                  <template v-else-if="article.viewType === 'password'">
                    <el-input maxlength="30" v-model="article.viewValue" placeholder="设置密码"></el-input>
                  </template>
                </el-form-item>
              </el-col>

              <el-col :span="12" v-if="!$common.isEmpty(article.viewType) && article.viewType !== 'public' && article.viewType !== 'login'">
                <el-form-item label="权限提示" prop="tips">
                  <el-input maxlength="100" v-model="article.tips" placeholder="未满足权限时的提示信息"></el-input>
                </el-form-item>
              </el-col>
            </el-row>

            <el-row :gutter="20">
              <el-col :span="6">
                <el-form-item label="开启评论" prop="commentStatus">
                  <el-switch v-model="article.commentStatus" active-text="开启" inactive-text="关闭"></el-switch>
                </el-form-item>
              </el-col>
              <el-col :span="6">
                <el-form-item label="推荐文章" prop="recommendStatus">
                  <el-switch v-model="article.recommendStatus" active-text="推荐" inactive-text="不推荐"></el-switch>
                </el-form-item>
              </el-col>
            </el-row>

            <el-row :gutter="20">
              <el-col :span="24">
                <el-form-item label="文章封面" prop="articleCover">
                  <div class="cover-uploader">
                    <div class="cover-preview-row">
                      <div class="input-area" style="flex: 1; margin-right: 20px;">
                        <el-input v-model="article.articleCover" placeholder="请输入图片链接或上传图片" style="margin-bottom: 10px;"></el-input>
                        <uploadPicture :isAdmin="true" :prefix="'articleCover'" @addPicture="addArticleCover" :maxSize="2" :maxNumber="1"></uploadPicture>
                      </div>
                      <div class="preview-box" v-if="article.articleCover">
                        <el-image 
                            class="cover-preview"
                            lazy
                            :preview-src-list="[article.articleCover]"
                            :src="article.articleCover"
                            fit="cover">
                        </el-image>
                      </div>
                    </div>
                  </div>
                </el-form-item>
              </el-col>
            </el-row>
          </div>
        </el-tab-pane>

        <el-tab-pane name="content">
          <span slot="label"><i class="el-icon-edit"></i> 文章内容</span>
          <div class="form-section">
            <el-form-item label-width="0" prop="articleContent">
              <mavon-editor 
                ref="md" 
                @imgAdd="imgAdd" 
                v-model="article.articleContent"
                :toolbars="toolbars"
                class="article-editor"
              />
            </el-form-item>
          </div>
        </el-tab-pane>
      </el-tabs>
    </el-form>
  </el-card>
</template>

<script>
  const uploadPicture = () => import( "../common/uploadPicture");

  export default {
    components: {
      uploadPicture
    },
    data() {
      return {
        activeTab: "base",
        id: this.$route.query.id,
        article: {
          articleTitle: "",
          articleContent: "",
          commentStatus: true,
          recommendStatus: false,
          viewType: "public",
          viewValue: "",
          tips: "",
          articleCover: "",
          videoUrl: "",
          sortId: null,
          labelId: null
        },
        toolbars: {
          bold: true, // 粗体
          italic: true, // 斜体
          header: true, // 标题
          underline: true, // 下划线
          strikethrough: true, // 中划线
          mark: true, // 标记
          superscript: true, // 上角标
          subscript: true, // 下角标
          quote: true, // 引用
          ol: true, // 有序列表
          ul: true, // 无序列表
          link: true, // 链接
          imagelink: true, // 图片链接
          code: true, // code
          table: true, // 表格
          fullscreen: true, // 全屏编辑
          readmodel: true, // 沉浸式阅读
          htmlcode: true, // 展示html源码
          help: true, // 帮助
          /* 1.3.5 */
          undo: true, // 上一步
          redo: true, // 下一步
          trash: true, // 清空
          save: true, // 保存（触发events中的save事件）
          /* 1.4.2 */
          navigation: true, // 导航目录
          /* 2.1.8 */
          alignleft: true, // 左对齐
          aligncenter: true, // 居中
          alignright: true, // 右对齐
          /* 2.2.1 */
          subfield: true, // 单双栏模式
          preview: true, // 预览
        },
        sorts: [],
        labels: [],
        labelsTemp: [],
        rules: {
          articleTitle: [
            {required: true, message: '请输入标题', trigger: 'change'}
          ],
          articleContent: [
            {required: true, message: '请输入内容', trigger: 'change'}
          ],
          commentStatus: [
            {required: true, message: '是否启用评论', trigger: 'change'}
          ],
          recommendStatus: [
            {required: true, message: '是否推荐', trigger: 'change'}
          ],
          viewType: [
            {required: true, message: '访问类型', trigger: 'change'}
          ],
          articleCover: [
            {required: true, message: '封面', trigger: 'change'}
          ],
          sortId: [
            {required: true, message: '分类', trigger: 'change'}
          ],
          labelId: [
            {required: true, message: '标签', trigger: 'blur'}
          ]
        }
      }
    },

    computed: {},

    watch: {
      'article.sortId'(newVal, oldVal) {
        if (oldVal !== null) {
          this.article.labelId = null;
        }
        if (!this.$common.isEmpty(newVal) && !this.$common.isEmpty(this.labels)) {
          this.labelsTemp = this.labels.filter(l => l.sortId === newVal);
        }
      }
    },

    created() {
      this.getSortAndLabel();
    },

    mounted() {

    },

    methods: {
      imgAdd(pos, file) {
        let suffix = "";
        if (file.name.lastIndexOf('.') !== -1) {
          suffix = file.name.substring(file.name.lastIndexOf('.'));
        }

        let username = "admin";
        let userId = "0";
        if (this.$store.state.currentAdmin) {
          if (this.$store.state.currentAdmin.username) {
            username = this.$store.state.currentAdmin.username.replace(/[^a-zA-Z]/g, '');
          }
          if (this.$store.state.currentAdmin.id) {
            userId = this.$store.state.currentAdmin.id;
          }
        }

        let key = "articlePicture" + "/" + username + userId + new Date().getTime() + Math.floor(Math.random() * 1000) + suffix;
        
        let storeType = localStorage.getItem("defaultStoreType");
        if (this.$common.isEmpty(storeType)) {
          if (this.$store.state.sysConfig) {
            if (this.$store.state.sysConfig['local.enable'] === 'true') {
              storeType = 'local';
            } else if (this.$store.state.sysConfig['qiniu.enable'] === 'true') {
              storeType = 'qiniu';
            }
          }
        }
        if (this.$common.isEmpty(storeType)) {
          storeType = 'local';
        }

        let fd = new FormData();
        fd.append("file", file);
        fd.append("originalName", file.name);
        fd.append("key", key);
        fd.append("relativePath", key);
        fd.append("type", "articlePicture");
        fd.append("storeType", storeType);

        if (storeType === "local") {
          this.saveLocal(pos, fd);
        } else if (storeType === "qiniu") {
          this.saveQiniu(pos, fd);
        }
      },
      saveLocal(pos, fd) {
        this.$http.upload(this.$constant.baseURL + "/resource/upload", fd, true)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              let url = res.data;
              this.$refs.md.$img2Url(pos, url);
            }
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          });
      },
      saveQiniu(pos, fd) {
        this.$http.get(this.$constant.baseURL + "/qiniu/getUpToken", {key: fd.get("key")}, true)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              fd.append("token", res.data);

              this.$http.uploadQiniu(this.$store.state.sysConfig.qiniuUrl, fd)
                .then((res) => {
                  if (!this.$common.isEmpty(res.key)) {
                    let url = this.$store.state.sysConfig['qiniu.downloadUrl'] + res.key;
                    let file = fd.get("file");
                    this.$common.saveResource(this, "articlePicture", url, file.size, file.type, file.name, "qiniu", true);
                    this.$refs.md.$img2Url(pos, url);
                  }
                })
                .catch((error) => {
                  this.$message({
                    message: error.message,
                    type: "error"
                  });
                });
            }
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          });
      },
      addArticleCover(res) {
        this.article.articleCover = res;
      },
      getSortAndLabel() {
        this.$http.get(this.$constant.baseURL + "/webInfo/listSortAndLabel")
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              this.sorts = res.data.sorts;
              this.labels = res.data.labels;
              if (!this.$common.isEmpty(this.id)) {
                this.getArticle();
              }
            }
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          });
      },
      getArticle() {
        this.$http.get(this.$constant.baseURL + "/admin/article/getArticleById", {id: this.id}, true)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              this.article = res.data;
            }
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          });
      },
      submitForm(formName) {
        if ((this.article.viewType === 'password' || this.article.viewType === 'userLv') &&
          this.$common.isEmpty(this.article.viewValue)) {
          this.$message({
            message: "请填写权限条件",
            type: "error"
          });
          return;
        }
        this.$refs[formName].validate((valid) => {
          if (valid) {
            let url = "/admin/article/saveArticle";
            if (this.id) {
              url = "/admin/article/updateArticle";
              this.article.id = this.id;
            }
            this.$http.post(this.$constant.baseURL + url, this.article, true)
              .then((res) => {
                this.$message({
                  message: "保存成功！",
                  type: "success"
                });
                this.$router.push({path: '/postList'});
              })
              .catch((error) => {
                this.$message({
                  message: error.message,
                  type: "error"
                });
              });
          } else {
            console.log('error submit!!');
            return false;
          }
        });
      },
      resetForm(formName) {
        this.$refs[formName].resetFields();
      }
    }
  }
</script>

<style scoped>
.box-card {
  border-radius: 8px;
}
.header-title {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
.section-title {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
}
.section-title i {
  margin-right: 8px;
  color: #409EFF;
}
.form-section {
  margin-bottom: 30px;
}
.article-editor {
  height: 600px;
  z-index: 10;
}
.article-editor.fullscreen {
  height: 100vh;
}
.form-section-header {
  font-size: 14px;
  color: #606266;
  font-weight: 600;
  padding-bottom: 10px;
  margin-bottom: 20px;
  border-bottom: 1px solid #ebeef5;
}
.cover-uploader {
  display: flex;
  flex-direction: column;
}
.cover-preview-row {
  display: flex;
  align-items: center;
  margin-top: 10px;
}
.cover-preview {
  width: 100px;
  height: 60px;
  border-radius: 4px;
  margin-right: 10px;
  border: 1px solid #e4e7ed;
}
</style>
