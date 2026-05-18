<template>
  <div>
    <!-- 登陆和注册 -->
    <div v-if="$common.isEmpty(currentUser)"
         class="myCenter in-up-container my-animation-hideToShow">
      <!-- 背景图片 -->
      <el-image class="my-el-image"
                style="position: absolute"
                v-once
                lazy
                :src="$store.state.webInfo.randomCover[Math.floor(Math.random() * $store.state.webInfo.randomCover.length)]"
                fit="cover">
        <div slot="error" class="image-slot"></div>
      </el-image>
      <div class="in-up" id="loginAndRegist">
        <div class="auth-left">
          <el-image class="auth-left-image"
                    v-once
                    lazy
                    :src="'/assets/left.jpg'"
                    fit="cover">
            <div slot="error" class="image-slot"></div>
          </el-image>
        </div>
        <div class="auth-right">
          <div class="form-container sign-up-container">
            <div class="myCenter">
            <div class="auth-brand">
              <el-image class="auth-brand-image"
                        v-once
                        :src="'/assets/logo.png'"
                        fit="contain">
                <div slot="error" class="image-slot"></div>
              </el-image>
            </div>
            <h1>注册</h1>
            <div class="auth-switch">
              <span>已有账号？</span>
              <a class="auth-link" href="#" @click.prevent="signIn()">立即登录 &gt;</a>
            </div>
            <input v-model="username" type="text" maxlength="30" placeholder="用户名">
            <input v-model="password" type="password" maxlength="30" placeholder="密码">
            <input v-model="email" type="email" placeholder="邮箱">
            <input v-model="code" type="text" placeholder="验证码" disabled>
            <a style="margin: 0" href="#" @click="changeDialog('邮箱验证码')">获取验证码</a>
            <button @click="regist()">注册</button>
            </div>
          </div>
          <div class="form-container sign-in-container">
            <div class="myCenter">
            <div class="auth-brand">
              <el-image class="auth-brand-image"
                        v-once
                        :src="'/assets/logo.png'"
                        fit="contain">
                <div slot="error" class="image-slot"></div>
              </el-image>
            </div>
            <h1>登录</h1>
            <div class="auth-switch">
              <span>没有账号？</span>
              <a class="auth-link" href="#" @click.prevent="signUp()">立即注册 &gt;</a>
            </div>
            <input v-model="account" type="text" placeholder="用户名/邮箱">
            <input v-model="password" type="password" placeholder="密码">
            <a href="#" @click="changeDialog('找回密码')">忘记密码？</a>
            <button @click="login()">登录</button>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 用户信息 -->
    <div v-else class="user-container myCenter my-animation-hideToShow">
      <!-- 背景图片 -->
      <el-image class="my-el-image"
                style="position: absolute"
                v-once
                lazy
                :src="$store.state.webInfo.randomCover[Math.floor(Math.random() * $store.state.webInfo.randomCover.length)]"
                fit="cover">
        <div slot="error" class="image-slot"></div>
      </el-image>
      <div class="shadow-box-mini user-info" style="display: flex">
        <div class="user-left">
          <div>
            <el-avatar class="user-avatar" @click.native="changeDialog('修改头像')" :size="60"
                       :src="currentUser.avatar"></el-avatar>
          </div>
          <div class="myCenter user-form" style="margin-top: 12px">
            <div class="user-title">
              <div>用户名：</div>
              <div>邮箱：</div>
              <div>性别：</div>
              <div class="user-row-introduction">简介：</div>
            </div>
            <div class="user-content">
              <div class="user-row-username">
                <el-input maxlength="30" v-model="currentUser.username"></el-input>
              </div>
              <div>
                <div v-if="!$common.isEmpty(currentUser.email)">
                  {{ currentUser.email }} <span class="changeInfo" @click="changeDialog('修改邮箱')">修改</span>
                </div>
                <div v-else><span class="changeInfo" @click="changeDialog('绑定邮箱')">绑定邮箱</span></div>
              </div>
              <div>
                <el-radio-group v-model="currentUser.gender">
                  <el-radio :label="0" style="margin-right: 10px">薛定谔的猫</el-radio>
                  <el-radio :label="1" style="margin-right: 10px">男</el-radio>
                  <el-radio :label="2">女</el-radio>
                </el-radio-group>
              </div>
              <div class="user-row-introduction">
                <el-input v-model="currentUser.introduction"
                          maxlength="60"
                          type="textarea"
                          show-word-limit></el-input>
              </div>
            </div>
          </div>
          <div class="user-actions">
            <proButton :info="'提交'"
                       @click.native="submitUserInfo()"
                       :before="'linear-gradient(90deg, #ff4b2b, #ff416c)'"
                       :after="'linear-gradient(90deg, #ff7a7a, #ff416c)'"
                       class="user-submit-btn">
            </proButton>

            <proButton :info="'退出登录'"
                       @click.native="logout()"
                       :before="'linear-gradient(90deg, #49b1f5, #2d8cf0)'"
                       :after="'linear-gradient(90deg, #6dd5ff, #3a7bd5)'"
                       class="user-logout-btn">
            </proButton>
          </div>
        </div>
      </div>
    </div>


    <el-dialog :title="dialogTitle"
               :visible.sync="showDialog"
               width="30%"
               :before-close="clearDialog"
               :append-to-body="true"
               :close-on-click-modal="false"
               center>
      <div class="myCenter" style="flex-direction: column">
        <div>
          <div v-if="dialogTitle === '修改邮箱' || dialogTitle === '绑定邮箱'">
            <div style="margin-bottom: 5px">邮箱：</div>
            <el-input v-model="email"></el-input>
            <div style="margin-top: 10px;margin-bottom: 5px">验证码：</div>
            <el-input v-model="code"></el-input>
            <div style="margin-top: 10px;margin-bottom: 5px">密码：</div>
            <el-input v-model="password"></el-input>
          </div>
          <div v-else-if="dialogTitle === '修改头像'">
            <uploadPicture :prefix="'userAvatar'" @addPicture="addPicture" :maxSize="10"
                           :maxNumber="1"></uploadPicture>
          </div>
          <div v-else-if="dialogTitle === '找回密码'">
            <div>
              <div style="margin-bottom: 5px">邮箱：</div>
              <el-input v-model="email"></el-input>
              <div style="margin-top: 10px;margin-bottom: 5px">验证码：</div>
              <el-input v-model="code"></el-input>
              <div style="margin-top: 10px;margin-bottom: 5px">新密码：</div>
              <el-input maxlength="30" v-model="password"></el-input>
            </div>
          </div>
          <div v-else-if="dialogTitle === '邮箱验证码'">
            <div>
              <div style="margin-bottom: 5px">邮箱：</div>
              <el-input v-model="email"></el-input>
              <div style="margin-top: 10px;margin-bottom: 5px">验证码：</div>
              <el-input v-model="code"></el-input>
            </div>
          </div>
        </div>
        <div style="display: flex;margin-top: 30px" v-show="dialogTitle !== '修改头像'">
          <proButton :info="codeString"
                     v-show="dialogTitle === '修改邮箱' || dialogTitle === '绑定邮箱' || dialogTitle === '找回密码' || dialogTitle === '邮箱验证码'"
                     @click.native="getCode()"
                     :before="$constant.before_color_1"
                     :after="$constant.after_color_1"
                     style="margin-right: 20px">
          </proButton>
          <proButton :info="'提交'"
                     @click.native="submitDialog()"
                     :before="$constant.before_color_2"
                     :after="$constant.after_color_2">
          </proButton>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script>
  const proButton = () => import("./common/proButton");
  const uploadPicture = () => import("./common/uploadPicture");

  export default {
    components: {
      proButton,
      uploadPicture
    },
    data() {
      return {
        currentUser: this.$store.state.currentUser,
        username: "",
        account: "",
        password: "",
        email: "",
        avatar: "",
        showDialog: false,
        code: "",
        dialogTitle: "",
        codeString: "验证码",
        passwordFlag: 2,
        intervalCode: null
      }
    },
    computed: {},
    created() {

    },
    methods: {
      addPicture(res) {
        this.avatar = res;
        this.submitDialog()
      },
      signUp() {
        document.querySelector("#loginAndRegist").classList.add('right-panel-active');
      },
      signIn() {
        document.querySelector("#loginAndRegist").classList.remove('right-panel-active');
      },
      login() {
        if (this.$common.isEmpty(this.account) || this.$common.isEmpty(this.password)) {
          this.$message({
            message: "请输入账号或密码！",
            type: "error"
          });
          return;
        }

        let user = {
          account: this.account.trim(),
          password: this.$common.encrypt(this.password.trim())
        };

        this.$http.post(this.$constant.baseURL + "/user/login", user, false, false)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              this.$store.commit("loadCurrentUser", res.data);
              localStorage.setItem("userToken", res.data.accessToken);
              this.account = "";
              this.password = "";
              this.$router.push({path: '/'});
              setTimeout(() => {
                window.WaifuAssistant && window.WaifuAssistant.emit && window.WaifuAssistant.emit('login_success', {username: res.data.username});
              }, 0);
            }
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          });
      },
      regist() {
        if (this.$common.isEmpty(this.username) || this.$common.isEmpty(this.password)) {
          this.$message({
            message: "请输入用户名或密码！",
            type: "error"
          });
          return;
        }

        if (this.dialogTitle === "邮箱验证码" && this.$common.isEmpty(this.email)) {
          this.$message({
            message: "请输入邮箱！",
            type: "error"
          });
          return false;
        }

        if (this.$common.isEmpty(this.code)) {
          this.$message({
            message: "请输入验证码！",
            type: "error"
          });
          return;
        }

        if (this.username.indexOf(" ") !== -1 || this.password.indexOf(" ") !== -1) {
          this.$message({
            message: "用户名或密码不能包含空格！",
            type: "error"
          });
          return;
        }

        let user = {
          username: this.username.trim(),
          code: this.code.trim(),
          password: this.$common.encrypt(this.password.trim())
        };

        if (this.dialogTitle === "邮箱验证码") {
          user.email = this.email;
        }

        this.$http.post(this.$constant.baseURL + "/user/regist", user)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              this.$store.commit("loadCurrentUser", res.data);
              localStorage.setItem("userToken", res.data.accessToken);
              this.username = "";
              this.password = "";
              this.$router.push({path: '/'});
              setTimeout(() => {
                window.WaifuAssistant && window.WaifuAssistant.emit && window.WaifuAssistant.emit('regist_success', {username: res.data.username});
              }, 0);
            }
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          });
      },
      submitUserInfo() {
        if (!this.checkParameters()) {
          return;
        }

        let user = {
          username: this.currentUser.username,
          gender: this.currentUser.gender
        };

        if (!this.$common.isEmpty(this.currentUser.introduction)) {
          user.introduction = this.currentUser.introduction.trim();
        }

        this.$confirm('确认保存？', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'success',
          center: true
        }).then(() => {
          this.$http.post(this.$constant.baseURL + "/user/updateUserInfo", user)
            .then((res) => {
              if (!this.$common.isEmpty(res.data)) {
                this.$store.commit("loadCurrentUser", res.data);
                localStorage.setItem("userToken", res.data.accessToken);
                this.currentUser = this.$store.state.currentUser;
                this.$message({
                  message: "修改成功！",
                  type: "success"
                });
              }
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
      },
      checkParams(params) {
        if (this.dialogTitle === "修改邮箱" || this.dialogTitle === "绑定邮箱" || this.dialogTitle === "邮箱验证码" || this.dialogTitle === "找回密码") {
          params.flag = 2;
          if (this.$common.isEmpty(this.email)) {
            this.$message({
              message: "请输入邮箱！",
              type: "error"
            });
            return false;
          }
          if (!(/^\w+@[a-zA-Z0-9]{2,10}(?:\.[a-z]{2,4}){1,3}$/.test(this.email))) {
            this.$message({
              message: "邮箱格式有误！",
              type: "error"
            });
            return false;
          }
          params.place = this.email;
          return true;
        }
        return false;
      },
      checkParameters() {
        if (this.$common.isEmpty(this.currentUser.username)) {
          this.$message({
            message: "请输入用户名！",
            type: "error"
          });
          return false;
        }

        if (this.currentUser.username.indexOf(" ") !== -1) {
          this.$message({
            message: "用户名不能包含空格！",
            type: "error"
          });
          return false;
        }
        return true;
      },
      changeDialog(value) {
        if (value === "邮箱验证码") {
          if (this.$common.isEmpty(this.email)) {
            this.$message({
              message: "请输入邮箱！",
              type: "error"
            });
            return false;
          }
          if (!(/^\w+@[a-zA-Z0-9]{2,10}(?:\.[a-z]{2,4}){1,3}$/.test(this.email))) {
            this.$message({
              message: "邮箱格式有误！",
              type: "error"
            });
            return false;
          }
        }

        this.dialogTitle = value;
        this.showDialog = true;
      },
      submitDialog() {
        if (this.dialogTitle === "修改头像") {
          if (this.$common.isEmpty(this.avatar)) {
            this.$message({
              message: "请上传头像！",
              type: "error"
            });
          } else {
            let user = {
              avatar: this.avatar.trim()
            };

            this.$http.post(this.$constant.baseURL + "/user/updateUserInfo", user)
              .then((res) => {
                if (!this.$common.isEmpty(res.data)) {
                  this.$store.commit("loadCurrentUser", res.data);
                  this.currentUser = this.$store.state.currentUser;
                  this.clearDialog();
                  this.$message({
                    message: "修改成功！",
                    type: "success"
                  });
                }
              })
              .catch((error) => {
                this.$message({
                  message: error.message,
                  type: "error"
                });
              });
          }
        } else if (this.dialogTitle === "修改邮箱" || this.dialogTitle === "绑定邮箱") {
          this.updateSecretInfo();
        } else if (this.dialogTitle === "找回密码") {
          this.updateSecretInfo();
        } else if (this.dialogTitle === "邮箱验证码") {
          this.showDialog = false;
        }
      },
      updateSecretInfo() {
        if (this.$common.isEmpty(this.code)) {
          this.$message({
            message: "请输入验证码！",
            type: "error"
          });
          return;
        }
        if (this.$common.isEmpty(this.password)) {
          this.$message({
            message: "请输入密码！",
            type: "error"
          });
          return;
        }
        let params = {
          code: this.code.trim(),
          password: this.$common.encrypt(this.password.trim())
        };
        if (!this.checkParams(params)) {
          return;
        }

        if (this.dialogTitle === "找回密码") {
          this.$http.post(this.$constant.baseURL + "/user/updateForForgetPassword", params, false, false)
            .then((res) => {
              this.clearDialog();
              this.$message({
                message: "修改成功，请重新登陆！",
                type: "success"
              });
            })
            .catch((error) => {
              this.$message({
                message: error.message,
                type: "error"
              });
            });
        } else {
          this.$http.post(this.$constant.baseURL + "/user/updateSecretInfo", params, false, false)
            .then((res) => {
              if (!this.$common.isEmpty(res.data)) {
                this.$store.commit("loadCurrentUser", res.data);
                this.currentUser = this.$store.state.currentUser;
                this.clearDialog();
                this.$message({
                  message: "修改成功！",
                  type: "success"
                });
              }
            })
            .catch((error) => {
              this.$message({
                message: error.message,
                type: "error"
              });
            });
        }
      },
      getCode() {
        if (this.codeString === "验证码") {
          // 获取验证码
          let params = {};
          if (!this.checkParams(params)) {
            return;
          }

          let url;
          if (this.dialogTitle === "找回密码" || this.dialogTitle === "邮箱验证码") {
            url = "/user/getCodeForForgetPassword";
          } else {
            url = "/user/getCodeForBind";
          }

          this.$http.get(this.$constant.baseURL + url, params)
            .then((res) => {
              this.$message({
                message: "验证码已发送，请注意查收！",
                type: "success"
              });
            })
            .catch((error) => {
              this.$message({
                message: error.message,
                type: "error"
              });
            });
          this.codeString = "30";
          this.intervalCode = setInterval(() => {
            if (this.codeString === "0") {
              clearInterval(this.intervalCode)
              this.codeString = "验证码";
            } else {
              this.codeString = (parseInt(this.codeString) - 1) + "";
            }
          }, 1000);
        } else {
          this.$message({
            message: "请稍后再试！",
            type: "error"
          });
        }
      },
      clearDialog() {
        this.password = "";
        this.email = "";
        this.avatar = "";
        this.showDialog = false;
        this.code = "";
        this.dialogTitle = "";
        this.passwordFlag = 2;
      },
      logout() {
        this.$http.get(this.$constant.baseURL + "/user/logout")
          .then((res) => {
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          });
        this.$store.commit("loadCurrentUser", {});
        this.currentUser = this.$store.state.currentUser;
        localStorage.removeItem("userToken");
        this.$router.push({path: '/user'});
      }
    }
  }
</script>

<style scoped>

  .in-up-container {
    height: 100vh;
    position: relative;
  }

  .in-up {
    opacity: 0.96;
    border-radius: 16px;
    box-shadow: 0 18px 40px var(--miniMask), 0 10px 18px var(--miniMask);
    position: relative;
    overflow: hidden;
    width: 920px;
    max-width: calc(100% - 24px);
    min-height: 600px;
    margin: 10px;
    display: flex;
    gap: 0;
    padding: 0;
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(12px);
  }

  .in-up p {
    font-size: 14px;
    letter-spacing: 1px;
    margin: 20px 0 30px 0;
  }

  .in-up a {
    color: var(--black);
    font-size: 14px;
    text-decoration: none;
    margin: 10px 0;
  }

  .auth-left {
    flex: 1 1 50%;
    width: 50%;
    position: relative;
    overflow: hidden;
    background: rgba(0, 0, 0, 0.08);
    border-radius: 0;
  }

  .auth-left::after {
    content: '';
    position: absolute;
    left: 0;
    top: 0;
    right: 0;
    bottom: 0;
    background: rgba(255, 255, 255, 0.08);
  }

  .auth-left-image {
    width: 100%;
    height: 100%;
  }

  .auth-right {
    flex: 1 1 50%;
    width: 50%;
    position: relative;
    background: rgba(255, 255, 255, 0.72);
    backdrop-filter: blur(10px);
    border-radius: 0;
    overflow: hidden;
  }

  .form-container {
    position: absolute;
    left: 0;
    top: 0;
    width: 100%;
    height: 100%;
    padding: 34px 40px;
    transition: opacity 0.25s ease, transform 0.35s ease;
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .form-container.sign-up-container {
    justify-content: flex-start;
    padding-top: 30px;
    padding-bottom: 56px;
    overflow-y: auto;
  }

  .sign-in-container {
    left: 0;
    width: 100%;
    opacity: 1;
    pointer-events: auto;
    transform: translateX(0);
  }

  .sign-up-container {
    left: 0;
    width: 100%;
    opacity: 0;
    pointer-events: none;
    transform: translateX(24px);
  }

  .form-container > div {
    background: transparent;
    flex-direction: column;
    padding: 0;
    height: 100%;
    width: 100%;
    max-width: 360px;
    align-items: flex-start;
  }

  .auth-brand {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 100%;
    user-select: none;
  }

  .auth-brand-image {
    width: 180px;
    height: 60px;
  }

  .auth-brand-text {
    font-weight: 700;
    letter-spacing: 2px;
    font-size: 22px;
  }

  .auth-switch {
    width: 100%;
    color: var(--greyFont);
    margin-top: -4px;
    margin-bottom: 10px;
    user-select: none;
  }

  .auth-link {
    margin-left: 8px;
    color: var(--blue);
    font-weight: 600;
  }

  .form-container h1 {
    margin: 0 0 10px 0;
    font-size: 40px;
    letter-spacing: 3px;
    font-family: var(--globalFont), "ZAHL-font", "STKaiti", "KaiTi", serif;
    font-weight: 800;
    line-height: 1.15;
    background: linear-gradient(90deg, #1d1d1f, #3a3a3c, #1d1d1f);
    -webkit-background-clip: text;
    background-clip: text;
    color: transparent;
    -webkit-text-stroke: 1px rgba(0, 0, 0, 0.08);
    text-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
  }

  .form-container input {
    background: rgba(255, 255, 255, 0.55);
    border-radius: 10px;
    border: 1px solid rgba(0, 0, 0, 0.06);
    padding: 10px 14px;
    margin: 8px 0;
    width: 100%;
    outline: none;
  }

  .form-container input:focus {
    border-color: rgba(73, 177, 245, 0.7);
    box-shadow: 0 0 0 3px rgba(73, 177, 245, 0.18);
  }

  .in-up button {
    border-radius: 2rem;
    border: none;
    background: linear-gradient(90deg, #49b1f5, #2d8cf0);
    color: var(--white);
    font-size: 16px;
    font-weight: bold;
    padding: 12px 45px;
    letter-spacing: 2px;
    cursor: pointer;
    width: 100%;
    margin-top: 16px;
  }

  .in-up button:hover {
    animation: scale 0.8s ease-in-out;
  }

  .in-up button.ghost {
    background: transparent;
    border: 1px solid var(--white);
  }

  .sign-up-container button {
    margin-top: 16px;
  }

  .in-up.right-panel-active .sign-in-container {
    opacity: 0;
    pointer-events: none;
    transform: translateX(-24px);
  }

  .in-up.right-panel-active .sign-up-container {
    opacity: 1;
    pointer-events: auto;
    transform: translateX(0);
  }

  @media screen and (max-width: 920px) {
    .in-up-container {
      padding: 28px 0;
      box-sizing: border-box;
    }

    .in-up {
      width: 92%;
      min-height: unset;
      flex-direction: column;
      margin: 28px 0;
      max-height: calc(100vh - 56px);
    }

    .auth-left {
      display: none;
    }

    .auth-right {
      width: 100%;
      min-height: 510px;
    }

    .form-container {
      padding: 22px 16px 38px;
    }

    .form-container.sign-up-container {
      padding-bottom: 52px;
    }

    .form-container input {
      margin: 10px 0;
    }

    .in-up button {
      margin-top: 20px;
    }

    .form-container h1 {
      font-size: 34px;
    }
  }

  .user-container {
    width: 100vw;
    height: 100vh;
    position: relative;
  }

  .user-actions {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 32px;
    margin-top: 28px;
    flex-wrap: wrap;
  }

  .user-submit-btn {
    border-radius: 999px;
  }

  .user-logout-btn {
    border-radius: 999px;
  }

  .user-submit-btn >>> .myButton {
    width: 380px !important;
    height: 56px !important;
    border-radius: 999px !important;
    overflow: hidden;
  }

  .user-submit-btn >>> .myButton div {
    width: 380px !important;
    height: 56px !important;
    line-height: 56px !important;
    border-radius: 999px !important;
  }

  .user-logout-btn >>> .myButton {
    width: 380px !important;
    height: 56px !important;
    border-radius: 999px !important;
    overflow: hidden;
  }

  .user-logout-btn >>> .myButton div {
    width: 380px !important;
    height: 56px !important;
    line-height: 56px !important;
    border-radius: 999px !important;
  }

  .user-submit-btn >>> .myButton div:nth-child(2),
  .user-submit-btn >>> .myButton div:nth-child(3) {
    width: 380px !important;
    transition: none !important;
  }

  .user-submit-btn >>> .myButton div:nth-child(2) {
    transform: translateX(-600px) skewX(-30deg) !important;
  }

  .user-submit-btn >>> .myButton div:nth-child(3) {
    transform: translateX(-600px) !important;
  }

  .user-logout-btn >>> .myButton div:nth-child(2),
  .user-logout-btn >>> .myButton div:nth-child(3) {
    width: 380px !important;
    transition: none !important;
  }

  .user-logout-btn >>> .myButton div:nth-child(2) {
    transform: translateX(-600px) skewX(-30deg) !important;
  }

  .user-logout-btn >>> .myButton div:nth-child(3) {
    transform: translateX(-600px) !important;
  }

  .user-submit-btn >>> .myButton:hover div:nth-child(2) {
    transition: none !important;
    transform: translateX(-600px) skewX(-30deg) !important;
  }

  .user-submit-btn >>> .myButton:hover div:nth-child(3) {
    transition: none !important;
    transform: translateX(-600px) !important;
  }

  .user-logout-btn >>> .myButton:hover div:nth-child(2) {
    transition: none !important;
    transform: translateX(-600px) skewX(-30deg) !important;
  }

  .user-logout-btn >>> .myButton:hover div:nth-child(3) {
    transition: none !important;
    transform: translateX(-600px) !important;
  }

  .user-info {
    width: 80%;
    z-index: 10;
    margin-top: 70px;
    height: calc(100vh - 90px);
    margin-bottom: 20px;
    border-radius: 10px;
    overflow: hidden;
  }

  .user-left {
    width: 100%;
    background: rgba(255, 255, 255, 0.85);
    display: flex;
    flex-direction: column;
    align-items: center;
    overflow-y: auto;
    padding: 20px;
  }

  .user-form {
    width: 100%;
    justify-content: center;
  }

  .user-right {
    display: none;
  }

  .user-title {
    text-align: center;
    user-select: none;
  }

  .user-content {
    text-align: center;
  }

  .user-title div {
    height: 70px;
    line-height: 70px;
    text-align: center;
  }

  .user-content > div {
    height: 70px;
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .user-title .user-row-introduction,
  .user-content .user-row-introduction {
    height: 140px;
  }

  .user-title .user-row-introduction {
    line-height: 140px;
  }

  .user-content .user-row-introduction {
    align-items: flex-start;
    padding-top: 14px;
  }

  .user-title .user-row-introduction {
    line-height: normal;
    display: flex;
    align-items: flex-start;
    justify-content: center;
    padding-top: 14px;
  }

  .user-content >>> .el-input,
  .user-content >>> .el-textarea {
    width: 260px;
  }

  .user-content >>> .el-input__inner, .user-content >>> .el-textarea__inner {
    border: none;
    background: var(--whiteMask);
  }

  .user-content .user-row-username >>> .el-input__inner,
  .user-content .user-row-introduction >>> .el-textarea__inner {
    background: rgba(255, 255, 255, 0.6);
    border: 1px solid rgba(0, 0, 0, 0.08);
  }

  .user-content >>> .el-input__count {
    background: var(--transparent);
    user-select: none;
  }

  .changeInfo {
    color: var(--white);
    font-size: 0.75rem;
    cursor: pointer;
    background: var(--themeBackground);
    padding: 3px;
    border-radius: 0.2rem;
    user-select: none;
  }

  @media screen and (max-width: 920px) {
    .user-info {
      width: 92%;
      margin-top: 0;
      margin-bottom: 0;
      height: auto;
      max-height: calc(100vh - 120px);
    }

    .user-left {
      width: 100%;
      padding: 14px 12px;
    }

    .user-right {
      display: none;
    }

    .user-form {
      width: auto;
    }

    .user-title div {
      height: 56px;
      line-height: 56px;
    }

    .user-content > div {
      height: 56px;
    }

    .user-title .user-row-introduction,
    .user-content .user-row-introduction {
      height: 120px;
    }

    .user-content .user-row-introduction {
      padding-top: 10px;
    }

    .user-title .user-row-introduction {
      padding-top: 10px;
    }

    .user-content >>> .el-input,
    .user-content >>> .el-textarea {
      width: 220px;
    }
  }
</style>
