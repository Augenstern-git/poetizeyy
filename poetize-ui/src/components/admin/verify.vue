<template>
  <div class="myCenter verify-container">
    <div class="verify-card my-animation-hideToShow">
      <div class="verify-form">
        <h1 class="verify-title">ZAHLBLOG ADMIN</h1>
        <div class="verify-subtitle">后台管理系统</div>
        
        <div class="verify-input">
          <el-input v-model="account" placeholder="请输入管理员账号" @keyup.enter.native="login()">
            <i slot="prefix" class="el-icon-user"></i>
          </el-input>
        </div>
        
        <div class="verify-input">
          <el-input v-model="password" type="password" placeholder="请输入密码" @keyup.enter.native="login()">
            <i slot="prefix" class="el-icon-lock"></i>
          </el-input>
        </div>
        
        <div class="verify-action">
          <el-button class="verify-button" type="primary" :loading="loading" @click="login()">
            {{ loading ? '登录中...' : '登 录' }}
          </el-button>
        </div>
        
        <div class="verify-footer">
          <span>&copy; {{ new Date().getFullYear() }} Zahlblog. All rights reserved.</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
  export default {
    data() {
      return {
        redirect: this.$route.query.redirect,
        account: "",
        password: "",
        loading: false
      }
    },
    computed: {},
    created() {
      let sysConfig = this.$store.state.sysConfig;
      if (!this.$common.isEmpty(sysConfig) && !this.$common.isEmpty(sysConfig['webStaticResourcePrefix'])) {
        let root = document.querySelector(":root");
        let webStaticResourcePrefix = sysConfig['webStaticResourcePrefix'];
        root.style.setProperty("--backgroundPicture", "url(" + webStaticResourcePrefix + "assets/backgroundPicture.jpg)");
      }
    },
    methods: {
      login() {
        if (this.$common.isEmpty(this.account) || this.$common.isEmpty(this.password)) {
          this.$message({
            message: "请输入账号或密码！",
            type: "warning"
          });
          return;
        }

        this.loading = true;

        let user = {
          account: this.account.trim(),
          password: this.$common.encrypt(this.password.trim()),
          isAdmin: true
        };

        this.$http.post(this.$constant.baseURL + "/user/login", user, true, false)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              localStorage.setItem("adminToken", res.data.accessToken);
              this.$store.commit("loadCurrentAdmin", res.data);
              this.account = "";
              this.password = "";
              this.$message({
                message: "登录成功",
                type: "success",
                duration: 1000
              });
              setTimeout(() => {
                this.$router.push({path: this.redirect || '/admin'});
              }, 500);
            }
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          })
          .finally(() => {
            this.loading = false;
          });
      }
    }
  }
</script>

<style scoped>
  .verify-container {
    position: relative;
    height: 100vh;
    width: 100vw;
    background: var(--backgroundPicture) center center / cover no-repeat;
    overflow: hidden;
    display: flex;
    justify-content: center;
    align-items: center;
  }

  .verify-container::before {
    content: '';
    position: absolute;
    inset: 0;
    background: rgba(0, 0, 0, 0.4);
    backdrop-filter: blur(4px);
    z-index: 0;
  }

  .verify-card {
    position: relative;
    z-index: 1;
    width: 400px;
    padding: 40px;
    background: rgba(255, 255, 255, 0.9);
    border-radius: 16px;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.2);
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.5);
    transition: transform 0.3s ease;
  }
  
  .verify-card:hover {
    transform: translateY(-5px);
  }

  @media screen and (max-width: 500px) {
    .verify-card {
      width: 90%;
      padding: 20px;
    }
    
    .verify-title {
      font-size: 24px;
    }
  }

  .verify-form {
    width: 100%;
    display: flex;
    flex-direction: column;
    align-items: center;
  }

  .verify-title {
    margin: 0;
    font-size: 28px;
    font-weight: 800;
    background: linear-gradient(45deg, #1890ff, #36cfc9);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    letter-spacing: 2px;
    text-transform: uppercase;
  }
  
  .verify-subtitle {
    margin: 8px 0 30px;
    font-size: 14px;
    color: #666;
    letter-spacing: 1px;
  }

  .verify-input {
    width: 100%;
    margin-bottom: 20px;
  }

  .verify-action {
    width: 100%;
    margin-top: 10px;
  }
  
  .verify-footer {
    margin-top: 20px;
    font-size: 12px;
    color: #999;
    text-align: center;
  }

  /* Input styles overrides */
  .verify-form /deep/ .el-input__inner {
    border-radius: 8px;
    height: 46px;
    line-height: 46px;
    border: 1px solid #dcdfe6;
    background: #fff;
    padding-left: 40px;
    font-size: 15px;
    color: #333;
    transition: all 0.3s ease;
  }

  .verify-form /deep/ .el-input__inner:focus {
    border-color: #1890ff;
    box-shadow: 0 0 0 2px rgba(24, 144, 255, 0.2);
  }

  .verify-form /deep/ .el-input__prefix {
    left: 10px;
    color: #909399;
  }

  .verify-form /deep/ .el-input__prefix i {
    font-size: 18px;
    line-height: 46px;
  }

  .verify-button {
    width: 100%;
    height: 46px;
    border-radius: 8px;
    border: none;
    background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
    font-size: 16px;
    font-weight: 600;
    letter-spacing: 1px;
    box-shadow: 0 4px 12px rgba(24, 144, 255, 0.3);
    transition: all 0.3s ease;
  }

  .verify-button:hover,
  .verify-button:focus {
    background: linear-gradient(135deg, #40a9ff 0%, #5cdbd3 100%);
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(24, 144, 255, 0.4);
  }
  
  .verify-button:active {
    transform: translateY(0);
  }
</style>
