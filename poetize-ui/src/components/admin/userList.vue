<template>
  <div>
    <el-card class="box-card">
      <div slot="header" class="clearfix">
        <el-form :inline="true" :model="pagination" class="demo-form-inline" size="small">
          <el-form-item label="类型">
            <el-select v-model="pagination.userType" placeholder="全部" clearable style="width: 120px">
              <el-option label="站长" :value="0"></el-option>
              <el-option label="管理员" :value="1"></el-option>
              <el-option label="普通用户" :value="2"></el-option>
            </el-select>
          </el-form-item>
          <el-form-item label="状态">
            <el-select v-model="pagination.userStatus" placeholder="全部" clearable style="width: 120px">
              <el-option label="启用" :value="true"></el-option>
              <el-option label="禁用" :value="false"></el-option>
            </el-select>
          </el-form-item>
          <el-form-item label="等级">
            <el-select v-model="pagination.userLv" placeholder="全部" clearable style="width: 120px">
              <el-option v-for="i in 6" :key="i" :label="'VIP' + i" :value="i"></el-option>
            </el-select>
          </el-form-item>
          <el-form-item>
            <el-input v-model="pagination.searchKey" placeholder="用户名/手机号/邮箱" prefix-icon="el-icon-search" style="width: 200px" @keyup.enter.native="searchUser"></el-input>
          </el-form-item>
          <el-form-item>
            <el-button type="primary" icon="el-icon-search" @click="searchUser()">查询</el-button>
            <el-button icon="el-icon-refresh" @click="clearSearch()">重置</el-button>
          </el-form-item>
        </el-form>
      </div>
      
      <el-table :data="users" border stripe v-loading="loading" style="width: 100%">
        <el-table-column prop="id" label="ID" width="60" align="center"></el-table-column>
        <el-table-column label="头像" width="80" align="center">
          <template slot-scope="scope">
            <el-avatar shape="square" :size="40" :src="scope.row.avatar"></el-avatar>
          </template>
        </el-table-column>
        <el-table-column prop="username" label="用户名" min-width="120" show-overflow-tooltip></el-table-column>
        
        <el-table-column label="身份信息" width="180" align="center">
          <template slot-scope="scope">
            <div class="user-info-tags">
              <el-tag size="mini" :type="getUserTypeTag(scope.row.userType)" effect="dark" style="margin-right: 5px;">
                {{ getUserTypeText(scope.row.userType) }}
              </el-tag>
              <el-tag size="mini" type="warning" effect="plain" v-if="scope.row.userLv" style="margin-right: 5px;">
                VIP{{ scope.row.userLv }}
              </el-tag>
              <el-tag size="mini" :type="getGenderTagType(scope.row.gender)" effect="plain">
                <i :class="getGenderIcon(scope.row.gender)"></i>
              </el-tag>
            </div>
          </template>
        </el-table-column>

        <el-table-column label="联系方式" min-width="180" align="center">
          <template slot-scope="scope">
            <div class="contact-info">
              <div v-if="scope.row.phoneNumber" class="contact-item"><i class="el-icon-mobile-phone"></i> {{ scope.row.phoneNumber }}</div>
              <div v-if="scope.row.email" class="contact-item"><i class="el-icon-message"></i> {{ scope.row.email }}</div>
              <div v-if="!scope.row.phoneNumber && !scope.row.email" class="text-muted">暂无联系方式</div>
            </div>
          </template>
        </el-table-column>

        <el-table-column label="赞赏" width="120" align="center">
          <template slot-scope="scope">
            <el-input size="small" maxlength="30" v-model="scope.row.admire" @blur="changeUserAdmire(scope.row)" placeholder="赞赏金额"></el-input>
          </template>
        </el-table-column>

        <el-table-column label="状态" width="100" align="center">
          <template slot-scope="scope">
             <el-switch
                v-if="scope.row.id !== $store.state.currentAdmin.id"
                v-model="scope.row.userStatus"
                active-color="#13ce66"
                inactive-color="#ff4949"
                @change="changeUserStatus(scope.row)">
              </el-switch>
              <span v-else>启用</span>
          </template>
        </el-table-column>
        
        <el-table-column prop="createTime" label="注册时间" width="160" align="center"></el-table-column>
        
        <el-table-column label="操作" width="180" align="center" fixed="right">
          <template slot-scope="scope">
            <el-button type="primary" size="mini" plain @click="editUser(scope.row)" :disabled="scope.row.userType === 0">身份</el-button>
            <el-button type="warning" size="mini" plain @click="editVipUser(scope.row)" :disabled="scope.row.userType === 0">等级</el-button>
          </template>
        </el-table-column>
      </el-table>

      <div class="pagination-container">
        <el-pagination
          background
          layout="total, prev, pager, next, jumper"
          :current-page="pagination.current"
          :page-size="pagination.size"
          :total="pagination.total"
          @current-change="handlePageChange">
        </el-pagination>
      </div>
    </el-card>

    <!-- Dialogs -->
    <el-dialog title="修改用户身份" :visible.sync="editVisible" width="30%" :before-close="handleClose" center append-to-body>
      <div class="dialog-content">
        <el-radio-group v-model="changeUser.userType">
          <el-radio-button :label="1">管理员</el-radio-button>
          <el-radio-button :label="2">普通用户</el-radio-button>
        </el-radio-group>
      </div>
      <span slot="footer" class="dialog-footer">
        <el-button @click="handleClose()">取 消</el-button>
        <el-button type="primary" @click="saveEdit()">确 定</el-button>
      </span>
    </el-dialog>

    <el-dialog title="修改用户等级" :visible.sync="editVipVisible" width="40%" :before-close="handleClose" center append-to-body>
      <div class="dialog-content">
        <el-radio-group size="small" v-model="changeUser.userLv">
          <el-radio-button :label="1">VIP1</el-radio-button>
          <el-radio-button :label="2">VIP2</el-radio-button>
          <el-radio-button :label="3">VIP3</el-radio-button>
          <el-radio-button :label="4">VIP4</el-radio-button>
          <el-radio-button :label="5">VIP5</el-radio-button>
          <el-radio-button :label="6">VIP6</el-radio-button>
        </el-radio-group>
      </div>
      <span slot="footer" class="dialog-footer">
        <el-button @click="handleClose()">取 消</el-button>
        <el-button type="primary" @click="saveVipEdit()">确 定</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
  export default {
    data() {
      return {
        loading: false,
        pagination: {
          current: 1,
          size: 10,
          total: 0,
          searchKey: "",
          userStatus: null,
          userType: null,
          userLv: null
        },
        users: [],
        changeUser: {
          id: null,
          userType: null,
          userLv: null
        },
        editVisible: false,
        editVipVisible: false
      }
    },
    created() {
      this.getUsers();
    },
    methods: {
      getUserTypeTag(type) {
        if (type === 0) return 'danger';
        if (type === 1) return 'primary';
        return 'info';
      },
      getUserTypeText(type) {
        if (type === 0) return '站长';
        if (type === 1) return '管理员';
        return '用户';
      },
      getGenderIcon(gender) {
        if (gender === 1) return 'el-icon-male';
        if (gender === 2) return 'el-icon-female';
        return 'el-icon-lock';
      },
      getGenderTagType(gender) {
        if (gender === 1) return '';
        if (gender === 2) return 'danger';
        return 'info';
      },
      clearSearch() {
        this.pagination = {
          current: 1,
          size: 10,
          total: 0,
          searchKey: "",
          userStatus: null,
          userType: null,
          userLv: null
        }
        this.getUsers();
      },
      getUsers() {
        this.loading = true;
        this.$http.post(this.$constant.baseURL + "/admin/user/list", this.pagination, true)
          .then((res) => {
            this.loading = false;
            if (!this.$common.isEmpty(res.data)) {
              this.users = res.data.records;
              this.pagination.total = res.data.total;
            }
          })
          .catch((error) => {
            this.loading = false;
            this.$message({
              message: error.message,
              type: "error"
            });
          });
      },
      changeUserStatus(user) {
        this.$http.get(this.$constant.baseURL + "/admin/user/changeUserStatus", {
          userId: user.id,
          flag: user.userStatus
        }, true)
          .then((res) => {
            this.$message({
              message: "修改成功！",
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
      changeUserAdmire(user) {
        if (!this.$common.isEmpty(user.admire)) {
          this.$confirm('确认保存赞赏信息？', '提示', {
            confirmButtonText: '确定',
            cancelButtonText: '取消',
            type: 'success',
            center: true
          }).then(() => {
            this.$http.get(this.$constant.baseURL + "/admin/user/changeUserAdmire", {
              userId: user.id,
              admire: user.admire
            }, true)
              .then((res) => {
                this.$message({
                  message: "修改成功！",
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
              type: 'info',
              message: '已取消保存'
            });
            this.getUsers();
          });
        }
      },
      editUser(user) {
        this.changeUser.id = user.id;
        this.changeUser.userType = user.userType;
        this.editVisible = true;
      },
      editVipUser(user) {
        if(user.userType === 0) {
          this.$message({
            message: "站长等级无需修改",
            type: "warning"
          });
          return;
        }
        this.changeUser.id = user.id;
        this.changeUser.userLv = user.userLv;
        this.editVipVisible = true;
      },
      handleClose() {
        this.changeUser = {
          id: null,
          userType: null,
          userLv: null
        };
        this.editVisible = false;
        this.editVipVisible = false;
      },
      saveVipEdit() {
        this.$http.get(this.$constant.baseURL + "/admin/user/changeUserLv", {
          userId: this.changeUser.id,
          userLv: this.changeUser.userLv
        }, true)
          .then((res) => {
            this.handleClose();
            this.getUsers();
            this.$message({
              message: "修改成功！",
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
      saveEdit() {
        this.$http.get(this.$constant.baseURL + "/admin/user/changeUserType", {
          userId: this.changeUser.id,
          userType: this.changeUser.userType
        }, true)
          .then((res) => {
            this.handleClose();
            this.getUsers();
            this.$message({
              message: "修改成功！",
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
      handlePageChange(val) {
        this.pagination.current = val;
        this.getUsers();
      },
      searchUser() {
        this.pagination.total = 0;
        this.pagination.current = 1;
        this.getUsers();
      }
    }
  }
</script>

<style scoped>
  .box-card {
    border-radius: 8px;
  }
  .pagination-container {
    margin-top: 20px;
    text-align: center;
  }
  .user-info-tags {
    display: flex;
    justify-content: center;
    align-items: center;
    flex-wrap: wrap;
  }
  .contact-info {
    font-size: 13px;
    color: #606266;
    text-align: left;
    display: inline-block;
  }
  .contact-item {
    margin: 2px 0;
  }
  .contact-item i {
    margin-right: 5px;
  }
  .text-muted {
    color: #909399;
  }
  .dialog-content {
    display: flex;
    justify-content: center;
    padding: 20px 0;
  }
</style>