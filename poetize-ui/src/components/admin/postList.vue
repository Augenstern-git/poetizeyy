<template>
  <el-card class="box-card">
      <div slot="header" class="clearfix">
        <el-form :inline="true" :model="pagination" class="demo-form-inline" size="small">
          <el-form-item label="推荐">
            <el-select v-model="pagination.recommendStatus" placeholder="全部" clearable style="width: 100px">
              <el-option label="是" :value="true"></el-option>
              <el-option label="否" :value="false"></el-option>
            </el-select>
          </el-form-item>
          <el-form-item label="权限">
            <el-select v-model="pagination.viewType" placeholder="全部" clearable style="width: 100px">
              <el-option label="公开" value="public"></el-option>
              <el-option label="登录" value="login"></el-option>
              <el-option label="用户等级" value="userLv"></el-option>
              <el-option label="密码" value="password"></el-option>
            </el-select>
          </el-form-item>
          <el-form-item label="分类">
            <el-select v-model="pagination.sortId" placeholder="全部分类" clearable style="width: 140px">
              <el-option
                v-for="item in sorts"
                :key="item.id"
                :label="item.sortName"
                :value="item.id">
              </el-option>
            </el-select>
          </el-form-item>
          <el-form-item label="标签">
            <el-select v-model="pagination.labelId" placeholder="全部标签" clearable style="width: 140px">
              <el-option
                v-for="item in labelsTemp"
                :key="item.id"
                :label="item.labelName"
                :value="item.id">
              </el-option>
            </el-select>
          </el-form-item>
          <el-form-item>
            <el-input v-model="pagination.searchKey" placeholder="文章标题" prefix-icon="el-icon-search" style="width: 200px" @keyup.enter.native="searchArticles"></el-input>
          </el-form-item>
          <el-form-item>
            <el-button type="primary" icon="el-icon-search" @click="searchArticles()">查询</el-button>
            <el-button icon="el-icon-refresh" @click="clearSearch()">重置</el-button>
          </el-form-item>
        </el-form>
        <div class="header-actions">
          <el-button type="success" icon="el-icon-plus" size="small" @click="$router.push({path: '/postEdit'})">新增文章</el-button>
        </div>
      </div>

      <el-table :data="articles" border stripe v-loading="loading" style="width: 100%">
        <el-table-column prop="id" label="ID" width="60" align="center"></el-table-column>
        
        <el-table-column label="封面" width="100" align="center">
          <template slot-scope="scope">
            <el-image 
              class="article-cover" 
              :src="scope.row.articleCover" 
              fit="cover" 
              :preview-src-list="[scope.row.articleCover]">
              <div slot="error" class="image-slot">
                <i class="el-icon-picture-outline"></i>
              </div>
            </el-image>
          </template>
        </el-table-column>

        <el-table-column prop="articleTitle" label="标题" min-width="200" show-overflow-tooltip>
          <template slot-scope="scope">
            <span class="article-title">{{ scope.row.articleTitle }}</span>
            <el-tag size="mini" effect="plain" v-if="scope.row.viewType !== 'public'" style="margin-left: 5px">
              {{ getViewTypeText(scope.row.viewType) }}
            </el-tag>
          </template>
        </el-table-column>

        <el-table-column label="分类/标签" width="180" align="center">
          <template slot-scope="scope">
            <div class="meta-tags">
              <el-tag size="small" type="success" effect="dark" v-if="scope.row.sort">{{ scope.row.sort.sortName }}</el-tag>
              <el-tag size="small" type="warning" effect="plain" v-if="scope.row.label" style="margin-top: 5px;">{{ scope.row.label.labelName }}</el-tag>
            </div>
          </template>
        </el-table-column>

        <el-table-column label="作者" width="120" align="center" prop="username"></el-table-column>

        <el-table-column label="数据统计" width="150" align="center">
          <template slot-scope="scope">
            <div class="stat-item"><i class="el-icon-view"></i> {{ scope.row.viewCount }}</div>
            <div class="stat-item"><i class="el-icon-thumb"></i> {{ scope.row.likeCount }}</div>
            <div class="stat-item"><i class="el-icon-chat-dot-round"></i> {{ scope.row.commentCount }}</div>
          </template>
        </el-table-column>

        <el-table-column label="状态设置" width="140" align="center">
          <template slot-scope="scope">
            <div class="switch-item">
              <span>评论</span>
              <el-switch
                v-model="scope.row.commentStatus"
                active-color="#13ce66"
                inactive-color="#ff4949"
                @change="changeStatus(scope.row, 2)">
              </el-switch>
            </div>
            <div class="switch-item" style="margin-top: 5px;">
              <span>推荐</span>
              <el-switch
                v-model="scope.row.recommendStatus"
                active-color="#13ce66"
                inactive-color="#ff4949"
                @change="changeStatus(scope.row, 3)">
              </el-switch>
            </div>
          </template>
        </el-table-column>

        <el-table-column prop="createTime" label="发布时间" width="160" align="center"></el-table-column>
        
        <el-table-column label="操作" width="150" align="center" fixed="right">
          <template slot-scope="scope">
            <el-button type="primary" icon="el-icon-edit" size="mini" circle @click="handleEdit(scope.row)"></el-button>
            <el-button type="danger" icon="el-icon-delete" size="mini" circle @click="handleDelete(scope.row)"></el-button>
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
</template>

<script>
  export default {
    data() {
      return {
        isBoss: this.$store.state.currentAdmin.isBoss,
        loading: false,
        pagination: {
          current: 1,
          size: 10,
          total: 0,
          searchKey: "",
          recommendStatus: null,
          viewType: null,
          sortId: null,
          labelId: null
        },
        articles: [],
        sorts: [],
        labels: [],
        labelsTemp: []
      }
    },
    computed: {},
    watch: {
      'pagination.sortId'(newVal) {
        this.pagination.labelId = null;
        if (!this.$common.isEmpty(newVal) && !this.$common.isEmpty(this.labels)) {
          this.labelsTemp = this.labels.filter(l => l.sortId === newVal);
        } else {
          this.labelsTemp = [];
        }
      }
    },
    created() {
      this.getArticles();
      this.getSortAndLabel();
    },
    methods: {
      getViewTypeText(type) {
        if (type === 'public') return '公开';
        if (type === 'login') return '登录';
        if (type === 'userLv') return '等级';
        if (type === 'password') return '密码';
        return type;
      },
      getSortAndLabel() {
        this.$http.get(this.$constant.baseURL + "/webInfo/listSortAndLabel")
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              this.sorts = res.data.sorts;
              this.labels = res.data.labels;
            }
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          });
      },
      clearSearch() {
        this.pagination = {
          current: 1,
          size: 10,
          total: 0,
          searchKey: "",
          recommendStatus: null,
          viewType: null,
          sortId: null,
          labelId: null
        }
        this.getArticles();
      },
      getArticles() {
        this.loading = true;
        let url = "";
        if (this.isBoss) {
          url = "/admin/article/boss/list";
        } else {
          url = "/admin/article/user/list";
        }
        this.$http.post(this.$constant.baseURL + url, this.pagination, true)
          .then((res) => {
            this.loading = false;
            if (!this.$common.isEmpty(res.data)) {
              this.articles = res.data.records;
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
      handlePageChange(val) {
        this.pagination.current = val;
        this.getArticles();
      },
      searchArticles() {
        this.pagination.total = 0;
        this.pagination.current = 1;
        this.getArticles();
      },
      changeStatus(article, flag) {
        let param;
        if (flag === 2) {
          param = {
            articleId: article.id,
            commentStatus: article.commentStatus
          }
        } else if (flag === 3) {
          param = {
            articleId: article.id,
            recommendStatus: article.recommendStatus
          }
        }
        this.$http.get(this.$constant.baseURL + "/admin/article/changeArticleStatus", param, true)
          .then((res) => {
            if (flag === 1) {
              this.$message({
                duration: 0,
                showClose: true,
                message: "修改成功！注意，文章不可见时必须设置密码才能访问！",
                type: "success"
              });
            } else {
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
      },
      handleDelete(item) {
        this.$confirm('确认删除？', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'success',
          center: true
        }).then(() => {
          this.$http.get(this.$constant.baseURL + "/article/deleteArticle", {id: item.id}, true)
            .then((res) => {
              this.pagination.current = 1;
              this.getArticles();
              this.$message({
                message: "删除成功！",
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
            message: '已取消删除!'
          });
        });
      },
      handleEdit(item) {
        this.$router.push({path: '/postEdit', query: {id: item.id}});
      }
    }
  }
</script>

<style scoped>
  .box-card {
    border-radius: 8px;
  }
  .header-actions {
    float: right;
  }
  .pagination-container {
    margin-top: 20px;
    text-align: center;
  }
  .article-cover {
    width: 60px;
    height: 45px;
    border-radius: 4px;
    border: 1px solid #ebeef5;
  }
  .meta-tags {
    display: flex;
    flex-direction: column;
    align-items: center;
  }
  .stat-item {
    font-size: 12px;
    color: #909399;
    margin: 2px 0;
    text-align: left;
    display: inline-block;
    min-width: 50px;
  }
  .stat-item i {
    margin-right: 5px;
  }
  .switch-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-size: 12px;
    color: #606266;
    padding: 0 10px;
  }
</style>