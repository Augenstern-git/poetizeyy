<template>
  <div class="web-edit-container">
    <el-tabs v-model="activeTab" type="border-card">
        <!-- 基础设置 -->
        <el-tab-pane name="base">
          <span slot="label"><i class="el-icon-setting"></i> 基础设置</span>
          <div class="tab-content">
            <el-form :model="webInfo" :rules="rules" ref="ruleForm" label-width="100px" label-position="left">
              <el-row :gutter="40">
                <el-col :xs="24" :sm="12">
                  <el-form-item label="网站名称" prop="webName">
                    <el-input v-model="webInfo.webName" prefix-icon="el-icon-monitor"></el-input>
                  </el-form-item>
                </el-col>
                <el-col :xs="24" :sm="12">
                  <el-form-item label="网站标题" prop="webTitle">
                    <el-input v-model="webInfo.webTitle" prefix-icon="el-icon-document"></el-input>
                  </el-form-item>
                </el-col>
              </el-row>

              <el-form-item label="网站状态" prop="status">
                <el-switch
                  class="no-switch-transition"
                  v-model="webInfo.status"
                  active-text="开启运行"
                  inactive-text="维护模式"
                  active-color="#13ce66"
                  inactive-color="#ff4949"
                  @change="changeWebStatus(webInfo)">
                </el-switch>
     </el-form-item>


              <el-divider content-position="left"><i class="el-icon-picture-outline"></i> 外观设置</el-divider>

              <el-row :gutter="40">
                <el-col :xs="24" :lg="12">
                  <el-form-item label="背景图片" prop="backgroundImage">
                    <div class="resource-wrapper">
                      <div class="preview-box" v-if="webInfo.backgroundImage">
                        <el-image :src="webInfo.backgroundImage" fit="cover" :preview-src-list="[webInfo.backgroundImage]"></el-image>
                      </div>
                      <div class="input-area">
                        <el-input v-model="webInfo.backgroundImage" placeholder="请输入图片链接" size="small" style="margin-bottom: 10px;"></el-input>
                        <uploadPicture :isAdmin="true" :prefix="'webBackgroundImage'" @addPicture="addBackgroundImage" :maxSize="5" :maxNumber="1"></uploadPicture>
                      </div>
                    </div>
                  </el-form-item>
                </el-col>
                <el-col :xs="24" :lg="12">
                  <el-form-item label="站长头像" prop="avatar">
                    <div class="resource-wrapper">
                      <div class="preview-box avatar-shape" v-if="webInfo.avatar">
                        <el-image :src="webInfo.avatar" fit="cover" :preview-src-list="[webInfo.avatar]"></el-image>
                      </div>
                      <div class="input-area">
                        <el-input v-model="webInfo.avatar" placeholder="请输入头像链接" size="small" style="margin-bottom: 10px;"></el-input>
                        <uploadPicture :isAdmin="true" :prefix="'webAvatar'" @addPicture="addAvatar" :maxSize="2" :maxNumber="1"></uploadPicture>
                      </div>
                    </div>
                  </el-form-item>
                </el-col>
              </el-row>

              <el-divider content-position="left"><i class="el-icon-chat-dot-round"></i> 其他设置</el-divider>
              <el-form-item label="新年效果" prop="newYearEffect" required>
                <div class="new-year-toggle">
                  <div class="new-year-toggle-button">
                    <theme-button
                      :value="webInfo.newYearEffect ? 'dark' : 'light'"
                      size="3"
                      @change="handleNewYearEffectChange">
                    </theme-button>
                  </div>
                  <span class="new-year-toggle-tip">{{ webInfo.newYearEffect ? '已开启' : '已关闭' }}</span>
                </div>
              </el-form-item>

              <div class="form-footer">
                <el-button type="primary" icon="el-icon-check" @click="submitForm('ruleForm')">保存基础设置</el-button>
              </div>
            </el-form>
          </div>
        </el-tab-pane>

        <!-- 公告管理 -->
        <el-tab-pane name="notice">
          <span slot="label"><i class="el-icon-bell"></i> 公告管理</span>
          <div class="tab-content">
            <div class="section-header">
              <el-alert
                title="管理网站首页显示的公告信息"
                type="info"
                :closable="false"
                show-icon>
              </el-alert>
              <div class="actions">
                <el-input
                  v-if="inputNoticeVisible"
                  v-model="inputNoticeValue"
                  ref="saveNoticeInput"
                  size="small"
                  class="input-new-tag"
                  @keyup.enter.native="handleInputNoticeConfirm"
                  @blur="handleInputNoticeConfirm"
                  placeholder="输入内容回车确认">
                </el-input>
                <el-button v-else type="primary" size="small" icon="el-icon-plus" @click="showNoticeInput">新增公告</el-button>
                <el-button type="success" size="small" icon="el-icon-folder-checked" @click="saveNotice()" :disabled="notices.length === 0" style="margin-left: 10px;">保存全部</el-button>
              </div>
            </div>
            
            <div class="notice-list-container">
              <el-empty v-if="notices.length === 0" description="暂无公告"></el-empty>
              <transition-group name="el-fade-in" tag="div" v-else>
                <div v-for="(notice, i) in notices" :key="notice" class="notice-item">
                  <div class="notice-content">
                    <span class="notice-index">{{ i + 1 }}</span>
                    <span class="notice-text">{{ notice }}</span>
                  </div>
                  <el-button type="text" icon="el-icon-delete" class="delete-btn" @click="handleClose(notices, notice)">移除</el-button>
                </div>
              </transition-group>
            </div>
          </div>
        </el-tab-pane>

        <!-- 随机资源库 -->
        <el-tab-pane name="random">
          <span slot="label"><i class="el-icon-magic-stick"></i> 随机资源库</span>
          <div class="tab-content">
            <el-collapse v-model="activeCollapse">
              <!-- 随机名称 -->
              <el-collapse-item name="1">
                <template slot="title">
                  <span class="collapse-title"><i class="el-icon-user"></i> 随机名称库</span>
                  <el-tag size="mini" effect="plain" class="count-tag">{{ randomName.length }}</el-tag>
                </template>
                <div class="resource-panel">
                  <div class="action-bar">
                      <el-input
                        v-if="inputRandomNameVisible"
                        v-model="inputRandomNameValue"
                        ref="saveRandomNameInput"
                        size="small"
                        class="input-new-tag"
                        @keyup.enter.native="handleInputRandomNameConfirm"
                        @blur="handleInputRandomNameConfirm"
                        placeholder="输入名称回车">
                      </el-input>
                      <el-button v-else size="small" icon="el-icon-plus" @click="showRandomNameInput">添加名称</el-button>
                      <el-button type="primary" size="small" @click="saveRandomName()" icon="el-icon-check" style="margin-left: 10px;">保存修改</el-button>
                  </div>
                  <div class="tag-cloud">
                      <el-tag
                      :key="name"
                      v-for="name in randomName"
                      closable
                      :type="types[Math.floor(Math.random() * 5)]"
                      @close="handleClose(randomName, name)"
                      class="resource-tag">
                      {{name}}
                    </el-tag>
                  </div>
                </div>
              </el-collapse-item>

              <!-- 随机头像 -->
              <el-collapse-item name="2">
                <template slot="title">
                  <span class="collapse-title"><i class="el-icon-picture-outline-round"></i> 随机头像库</span>
                  <el-tag size="mini" effect="plain" class="count-tag">{{ randomAvatar.length }}</el-tag>
                </template>
                <div class="resource-panel">
                    <div class="action-bar">
                      <el-input
                        v-if="inputRandomAvatarVisible"
                        v-model="inputRandomAvatarValue"
                        ref="saveRandomAvatarInput"
                        size="small"
                        class="input-new-tag"
                        @keyup.enter.native="handleInputRandomAvatarConfirm"
                        @blur="handleInputRandomAvatarConfirm"
                        placeholder="图片链接">
                      </el-input>
                      <el-button v-else size="small" icon="el-icon-link" @click="showRandomAvatarInput">添加链接</el-button>
                      <uploadPicture :isAdmin="true" :prefix="'randomAvatar'" @addPicture="addRandomAvatar" :maxSize="1" :maxNumber="5" style="display:inline-block; margin: 0 10px;"></uploadPicture>
                      <el-button type="primary" size="small" @click="saveRandomAvatar()" icon="el-icon-check">保存修改</el-button>
                  </div>
                  <div class="image-grid">
                    <div v-for="(avatar, i) in randomAvatar" :key="i" class="grid-item">
                      <el-image :src="avatar" fit="cover" lazy :preview-src-list="[avatar]"></el-image>
                      <div class="grid-mask" @click="handleClose(randomAvatar, avatar)">
                        <i class="el-icon-delete"></i>
                      </div>
                    </div>
                  </div>
                </div>
              </el-collapse-item>

              <!-- 随机封面 -->
              <el-collapse-item name="3">
                <template slot="title">
                  <span class="collapse-title"><i class="el-icon-picture"></i> 随机封面库</span>
                  <el-tag size="mini" effect="plain" class="count-tag">{{ randomCover.length }}</el-tag>
                </template>
                <div class="resource-panel">
                    <div class="action-bar">
                      <el-input
                        v-if="inputRandomCoverVisible"
                        v-model="inputRandomCoverValue"
                        ref="saveRandomCoverInput"
                        size="small"
                        class="input-new-tag"
                        @keyup.enter.native="handleInputRandomCoverConfirm"
                        @blur="handleInputRandomCoverConfirm"
                        placeholder="图片链接">
                      </el-input>
                      <el-button v-else size="small" icon="el-icon-link" @click="showRandomCoverInput">添加链接</el-button>
                      <uploadPicture :isAdmin="true" :prefix="'randomCover'" @addPicture="addRandomCover" :maxSize="2" :maxNumber="5" style="display:inline-block; margin: 0 10px;"></uploadPicture>
                      <el-button type="primary" size="small" @click="saveRandomCover()" icon="el-icon-check">保存修改</el-button>
                  </div>
                  <div class="image-grid cover-grid">
                    <div v-for="(cover, i) in randomCover" :key="i" class="grid-item">
                      <el-image :src="cover" fit="cover" lazy :preview-src-list="[cover]"></el-image>
                      <div class="grid-mask" @click="handleClose(randomCover, cover)">
                        <i class="el-icon-delete"></i>
                      </div>
                    </div>
                  </div>
                </div>
              </el-collapse-item>
            </el-collapse>
          </div>
        </el-tab-pane>
      </el-tabs>
  </div>
</template>

<script>
  import "../../utils/theme-button";
  const uploadPicture = () => import( "../common/uploadPicture");

  export default {
    components: {
      uploadPicture
    },
    data() {
      return {
        activeTab: 'base',
        activeCollapse: ['1'],
        types: ['', 'success', 'info', 'danger', 'warning'],
        inputNoticeVisible: false,
        inputNoticeValue: "",
        inputRandomNameVisible: false,
        inputRandomNameValue: "",
        inputRandomAvatarVisible: false,
        inputRandomAvatarValue: "",
        inputRandomCoverVisible: false,
        inputRandomCoverValue: "",
        webInfo: {
          id: null,
          webName: "",
          webTitle: "",
          backgroundImage: "",
          avatar: "",
          waifuJson: "",
          status: false,
          newYearEffect: false
        },
        notices: [],
        randomAvatar: [],
        randomName: [],
        randomCover: [],
        rules: {
          webName: [
            {required: true, message: '请输入网站名称', trigger: 'blur'},
            {min: 1, max: 10, message: '长度在 1 到 10 个字符', trigger: 'change'}
          ],
          webTitle: [
            {required: true, message: '请输入网站标题', trigger: 'blur'}
          ],
          backgroundImage: [
            {required: true, message: '请输入背景', trigger: 'change'}
          ],
          status: [
            {required: true, message: '请设置网站状态', trigger: 'change'}
          ],
          avatar: [
            {required: true, message: '请上传头像', trigger: 'change'}
          ]
        }
      }
    },

    created() {
      this.getWebInfo();
    },

    methods: {
      addBackgroundImage(res) {
        this.webInfo.backgroundImage = res;
      },
      addAvatar(res) {
        this.webInfo.avatar = res;
      },
      addRandomAvatar(res) {
        this.randomAvatar.push(res);
      },
      addRandomCover(res) {
        this.randomCover.push(res);
      },
      handleNewYearEffectChange(e) {
        this.webInfo.newYearEffect = e.detail === 'dark';
        this.changeWebStatus(this.webInfo);
      },

      changeWebStatus(webInfo) {
        this.$http.post(this.$constant.baseURL + "/webInfo/updateWebInfo", {
          id: webInfo.id,
          status: webInfo.status,
          newYearEffect: webInfo.newYearEffect
        }, true)
          .then((res) => {
            this.getWebInfo();
            this.$message({
              message: "保存成功！",
              type: "success"
            });
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          });
      },
      getWebInfo() {
        this.$http.get(this.$constant.baseURL + "/admin/webInfo/getAdminWebInfo", {}, true)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              this.webInfo.id = res.data.id;
              this.webInfo.webName = res.data.webName;
              this.webInfo.webTitle = res.data.webTitle;
              this.webInfo.backgroundImage = res.data.backgroundImage;
              this.webInfo.avatar = res.data.avatar;
              this.webInfo.waifuJson = res.data.waifuJson;
              this.webInfo.status = res.data.status;
              this.webInfo.newYearEffect = res.data.newYearEffect;
              this.notices = JSON.parse(res.data.notices);
              this.randomAvatar = JSON.parse(res.data.randomAvatar);
              this.randomName = JSON.parse(res.data.randomName);
              this.randomCover = JSON.parse(res.data.randomCover);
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
        this.$refs[formName].validate((valid) => {
          if (valid) {
            this.updateWebInfo(this.webInfo)
          } else {
            this.$message({
              message: "请完善必填项！",
              type: "error"
            });
          }
        });
      },
      handleClose(array, item) {
        array.splice(array.indexOf(item), 1);
      },
      handleInputNoticeConfirm() {
        if (this.inputNoticeValue) {
          this.notices.push(this.inputNoticeValue);
        }
        this.inputNoticeVisible = false;
        this.inputNoticeValue = '';
      },
      showNoticeInput() {
        this.inputNoticeVisible = true;
        this.$nextTick(() => {
          this.$refs.saveNoticeInput.$refs.input.focus();
        });
      },
      saveNotice() {
        let param = {
          id: this.webInfo.id,
          notices: JSON.stringify(this.notices)
        }
        this.updateWebInfo(param);
      },
      handleInputRandomNameConfirm() {
        if (this.inputRandomNameValue) {
          this.randomName.push(this.inputRandomNameValue);
        }
        this.inputRandomNameVisible = false;
        this.inputRandomNameValue = '';
      },
      showRandomNameInput() {
        this.inputRandomNameVisible = true;
        this.$nextTick(() => {
          this.$refs.saveRandomNameInput.$refs.input.focus();
        });
      },
      saveRandomName() {
        let param = {
          id: this.webInfo.id,
          randomName: JSON.stringify(this.randomName)
        }
        this.updateWebInfo(param);
      },
      handleInputRandomAvatarConfirm() {
        if (this.inputRandomAvatarValue) {
          this.randomAvatar.push(this.inputRandomAvatarValue);
        }
        this.inputRandomAvatarVisible = false;
        this.inputRandomAvatarValue = '';
      },
      showRandomAvatarInput() {
        this.inputRandomAvatarVisible = true;
        this.$nextTick(() => {
          this.$refs.saveRandomAvatarInput.$refs.input.focus();
        });
      },
      saveRandomAvatar() {
        let param = {
          id: this.webInfo.id,
          randomAvatar: JSON.stringify(this.randomAvatar)
        }
        this.updateWebInfo(param);
      },
      handleInputRandomCoverConfirm() {
        if (this.inputRandomCoverValue) {
          this.randomCover.push(this.inputRandomCoverValue);
        }
        this.inputRandomCoverVisible = false;
        this.inputRandomCoverValue = '';
      },
      showRandomCoverInput() {
        this.inputRandomCoverVisible = true;
        this.$nextTick(() => {
          this.$refs.saveRandomCoverInput.$refs.input.focus();
        });
      },
      saveRandomCover() {
        let param = {
          id: this.webInfo.id,
          randomCover: JSON.stringify(this.randomCover)
        }
        this.updateWebInfo(param);
      },
      updateWebInfo(value) {
        this.$confirm('确认保存？', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'success',
          center: true
        }).then(() => {
          this.$http.post(this.$constant.baseURL + "/admin/webInfo/updateWebInfo", value, true)
            .then((res) => {
              this.getWebInfo();
              this.$message({
                message: "保存成功！",
                type: "success"
              });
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
            message: '已取消保存!'
          });
        });
      }
    }
  }
</script>

<style scoped>
.web-edit-container {
  padding: 20px;
}

.tab-content {
  padding: 20px 0;
}
.resource-wrapper {
  display: flex;
  align-items: flex-start;
}
.preview-box {
  width: 120px;
  height: 80px;
  border-radius: 4px;
  overflow: hidden;
  border: 1px solid #dcdfe6;
  margin-right: 20px;
  flex-shrink: 0;
}
.avatar-shape {
  width: 80px;
  height: 80px;
  border-radius: 50%;
}
.preview-box .el-image {
  width: 100%;
  height: 100%;
}
.input-area {
  flex: 1;
}
.form-footer {
  margin-top: 40px;
  text-align: center;
}
.no-switch-transition /deep/ .el-switch__core,
.no-switch-transition /deep/ .el-switch__core:after,
.no-switch-transition /deep/ .el-switch__label {
  transition: none;
}
.new-year-toggle {
  display: flex;
  align-items: center;
}
.new-year-toggle-tip {
  font-size: 12px;
  color: #606266;
}
.new-year-toggle-button {
  transform: scale(0.4);
  transform-origin: left center;
  width: 80px;
  height: 30px;
  margin-right: 8px;
}
.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}
.actions {
  display: flex;
  align-items: center;
}
.input-new-tag {
  width: 200px;
  margin-right: 10px;
}
.notice-list-container {
  border: 1px solid #ebeef5;
  border-radius: 4px;
}
.notice-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 20px;
  border-bottom: 1px solid #ebeef5;
  transition: background-color 0.3s;
}
.notice-item:last-child {
  border-bottom: none;
}
.notice-item:hover {
  background-color: #f5f7fa;
}
.notice-content {
  display: flex;
  align-items: center;
}
.notice-index {
  display: inline-block;
  width: 24px;
  height: 24px;
  line-height: 24px;
  text-align: center;
  background-color: #f0f2f5;
  color: #909399;
  border-radius: 50%;
  margin-right: 15px;
  font-size: 12px;
}
.delete-btn {
  color: #f56c6c;
}
.delete-btn:hover {
  color: #ff4949;
}
.collapse-title {
  font-size: 15px;
  font-weight: 500;
}
.collapse-title i {
  margin-right: 8px;
  font-size: 18px;
}
.count-tag {
  margin-left: 10px;
}
.resource-panel {
  padding: 10px;
}
.action-bar {
  margin-bottom: 20px;
  display: flex;
  align-items: center;
}
.tag-cloud {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}
.resource-tag {
  margin: 0 !important;
}
.image-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
  gap: 15px;
}
.cover-grid {
  grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
}
.grid-item {
  position: relative;
  border-radius: 4px;
  overflow: hidden;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
  aspect-ratio: 1;
}
.cover-grid .grid-item {
  aspect-ratio: 16/9;
}
.grid-item .el-image {
  width: 100%;
  height: 100%;
  display: block;
}
.grid-mask {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
  opacity: 0;
  transition: opacity 0.3s;
  cursor: pointer;
}
.grid-mask i {
  color: #fff;
  font-size: 20px;
}
.grid-item:hover .grid-mask {
  opacity: 1;
}

.web-edit-container /deep/ .el-tabs--border-card {
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
  border: 1px solid #ebeef5;
}

.web-edit-container /deep/ .el-tabs--border-card > .el-tabs__header {
  background-color: #f9fafc;
  border-bottom: 1px solid #ebeef5;
}

.web-edit-container /deep/ .el-tabs--border-card > .el-tabs__content {
  padding: 10px;
}
</style>
