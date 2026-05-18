<template>
  <div class="dashboard">
    <div class="summary-grid">
      <div class="summary-card" v-for="card in summaryCards" :key="card.key">
        <div class="summary-head">
          <div class="summary-title">{{ card.title }}</div>
          <div class="summary-icon" :style="{ background: card.bg, color: card.color }">
            <i :class="card.icon"></i>
          </div>
        </div>
        <div class="summary-value">{{ formatNumber(card.value) }}</div>
        <div class="summary-sub">{{ card.sub }}</div>
      </div>
    </div>

    <div class="panel-grid">
      <div class="panel">
        <div class="panel-title">内容统计</div>
        <div class="panel-chart" ref="contentChart"></div>
      </div>
      <div class="panel">
        <div class="panel-title">文章访问量TOP10</div>
        <div class="panel-chart" ref="articleViewChart"></div>
      </div>
    </div>

    <div class="panel-grid">
      <div class="panel">
        <div class="panel-title">新增用户</div>
        <el-table :data="recentUsers" class="panel-table">
          <el-table-column label="头像" width="80" align="center">
            <template slot-scope="scope">
              <el-avatar :size="32" :src="scope.row.avatar"></el-avatar>
            </template>
          </el-table-column>
          <el-table-column prop="username" label="用户" min-width="120" align="center"></el-table-column>
          <el-table-column label="注册时间" min-width="160" align="center">
            <template slot-scope="scope">
              {{ formatTime(scope.row.createTime) }}
            </template>
          </el-table-column>
        </el-table>
      </div>
      <div class="panel">
        <div class="panel-title">访问IP与地区</div>
        <el-table :data="recentVisits" class="panel-table">
          <el-table-column prop="ip" label="IP" min-width="120" align="center"></el-table-column>
          <el-table-column prop="province" label="省份" min-width="120" align="center"></el-table-column>
          <el-table-column prop="num" label="数量" min-width="80" align="center"></el-table-column>
          <el-table-column label="访问时间" min-width="160" align="center">
            <template slot-scope="scope">
              {{ formatTime(scope.row.createTime) }}
            </template>
          </el-table-column>
        </el-table>
      </div>
    </div>
  </div>
</template>

<script>
  import * as echarts from "echarts";

  export default {
    data() {
      return {
        historyInfo: {},
        recentUsers: [],
        articleViewTop: [],
        articleTotal: 0,
        adminUserTotal: null,
        adminMessageTotal: null,
        adminCommentTotal: null,
        charts: {
          content: null,
          articleView: null
        }
      }
    },

    computed: {
      recentVisits() {
        return (this.historyInfo && this.historyInfo.recent_visits) || [];
      },
      summaryCards() {
        const info = this.historyInfo || {};
        return [{
          key: "visit",
          title: "总访问量",
          value: info.ip_history_count || 0,
          sub: "累计登录访问",
          icon: "el-icon-data-line",
          bg: "#e0f2fe",
          color: "#0284c7"
        }, {
          key: "loginUser",
          title: "登录用户",
          value: this.adminUserTotal === null ? 0 : this.adminUserTotal,
          sub: "累计登录用户",
          icon: "el-icon-user",
          bg: "#ede9fe",
          color: "#7c3aed"
        }, {
          key: "article",
          title: "文章数",
          value: this.articleTotal || info.article_count || 0,
          sub: "内容发布量",
          icon: "el-icon-notebook-2",
          bg: "#ecfccb",
          color: "#65a30d"
        }, {
          key: "message",
          title: "留言数",
          value: this.adminMessageTotal === null ? 0 : this.adminMessageTotal,
          sub: "站点留言",
          icon: "el-icon-chat-line-round",
          bg: "#cffafe",
          color: "#0ea5e9"
        }, {
          key: "comment",
          title: "评论数",
          value: this.adminCommentTotal === null ? 0 : this.adminCommentTotal,
          sub: "互动评论",
          icon: "el-icon-s-comment",
          bg: "#fef9c3",
          color: "#ca8a04"
        }]
      }
    },

    watch: {},

    created() {
      this.getHistoryInfo();
      this.getRecentUsers();
      this.getArticleViewTop();
      this.getMessageTotal();
      this.getCommentTotal();
    },

    mounted() {
      window.addEventListener("resize", this.resizeCharts);
    },

    beforeDestroy() {
      window.removeEventListener("resize", this.resizeCharts);
      this.disposeCharts();
    },

    methods: {
      formatNumber(value) {
        if (value === null || value === undefined) {
          return "0";
        }
        const numberValue = Number(value);
        if (Number.isNaN(numberValue)) {
          return value;
        }
        return numberValue.toLocaleString();
      },
      formatTime(value) {
        if (!value) {
          return "-";
        }
        if (typeof value === "string") {
          return value.replace("T", " ");
        }
        return value.toString();
      },
      getHistoryInfo() {
        this.$http.get(this.$constant.baseURL + "/webInfo/getHistoryInfo", {}, true)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              this.historyInfo = res.data;
              this.$nextTick(() => {
                this.renderCharts();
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
      getRecentUsers() {
        const payload = {
          current: 1,
          size: 3
        };
        this.$http.post(this.$constant.baseURL + "/admin/user/list", payload, true)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              this.recentUsers = res.data.records || [];
              this.adminUserTotal = res.data.total || 0;
            }
          })
          .catch((error) => {
            this.$message({
              message: error.message,
              type: "error"
            });
          });
      },
      getArticleViewTop() {
        const isBoss = this.$store.state.currentAdmin && this.$store.state.currentAdmin.isBoss;
        const endpoint = isBoss ? "/admin/article/boss/list" : "/admin/article/user/list";
        const payload = {
          current: 1,
          size: 100
        };
        this.$http.post(this.$constant.baseURL + endpoint, payload, true)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              const records = res.data.records || [];
              this.articleTotal = res.data.total || 0;
              this.articleViewTop = records
                .map(item => ({
                  title: item.articleTitle,
                  viewCount: item.viewCount || 0
                }))
                .sort((left, right) => right.viewCount - left.viewCount)
                .slice(0, 10);
              this.$nextTick(() => {
                this.renderCharts();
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
      getMessageTotal() {
        const payload = {
          current: 1,
          size: 1
        };
        this.$http.post(this.$constant.baseURL + "/admin/treeHole/boss/list", payload, true)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              this.adminMessageTotal = res.data.total || 0;
              this.$nextTick(() => {
                this.renderCharts();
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
      getCommentTotal() {
        const isBoss = this.$store.state.currentAdmin && this.$store.state.currentAdmin.isBoss;
        const endpoint = isBoss ? "/admin/comment/boss/list" : "/admin/comment/user/list";
        const payload = {
          current: 1,
          size: 1
        };
        this.$http.post(this.$constant.baseURL + endpoint, payload, true)
          .then((res) => {
            if (!this.$common.isEmpty(res.data)) {
              this.adminCommentTotal = res.data.total || 0;
              this.$nextTick(() => {
                this.renderCharts();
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
      renderCharts() {
        if (this.$refs.contentChart) {
          if (!this.charts.content) {
            this.charts.content = echarts.init(this.$refs.contentChart);
          }
          this.charts.content.setOption(this.buildContentOption(), true);
        }
        if (this.$refs.articleViewChart) {
          if (!this.charts.articleView) {
            this.charts.articleView = echarts.init(this.$refs.articleViewChart);
          }
          this.charts.articleView.setOption(this.buildArticleViewOption(), true);
        }
      },
      buildContentOption() {
        const info = this.historyInfo || {};
        const data = [{
          name: "文章",
          value: this.articleTotal || info.article_count || 0
        }, {
          name: "留言",
          value: this.adminMessageTotal === null ? 0 : this.adminMessageTotal
        }, {
          name: "评论",
          value: this.adminCommentTotal === null ? 0 : this.adminCommentTotal
        }];
        return {
          color: ["#22c55e", "#38bdf8", "#f59e0b"],
          tooltip: {
            trigger: "item"
          },
          legend: {
            bottom: 6,
            textStyle: { color: "#64748b" }
          },
          series: [{
            type: "pie",
            radius: ["42%", "70%"],
            center: ["50%", "45%"],
            data,
            label: {
              color: "#1f2937"
            },
            labelLine: {
              lineStyle: { color: "#cbd5f5" }
            }
          }]
        };
      },
      buildArticleViewOption() {
        const list = Array.isArray(this.articleViewTop) ? this.articleViewTop : [];
        const names = list.map(item => item.title || "-");
        const values = list.map(item => item.viewCount || 0);
        return {
          tooltip: {
            trigger: "axis",
            axisPointer: {
              type: "shadow"
            }
          },
          grid: {
            left: '3%',
            right: '4%',
            bottom: '3%',
            containLabel: true
          },
          xAxis: [
            {
              type: 'category',
              data: names,
              axisTick: {
                alignWithLabel: true
              },
              axisLabel: {
                color: "#64748b",
                interval: 0,
                rotate: 30,
                formatter(value) {
                  if (!value) {
                    return "-";
                  }
                  return value.length > 6 ? value.slice(0, 6) + "..." : value;
                }
              },
              axisLine: { lineStyle: { color: "#e2e8f0" } }
            }
          ],
          yAxis: [
            {
              type: 'value',
              axisLabel: { color: "#64748b" },
              splitLine: { lineStyle: { color: "#f1f5f9" } }
            }
          ],
          series: [
            {
              name: '访问量',
              type: 'bar',
              barWidth: '60%',
              data: values,
              itemStyle: {
                color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                  { offset: 0, color: '#83bff6' },
                  { offset: 0.5, color: '#188df0' },
                  { offset: 1, color: '#188df0' }
                ]),
                borderRadius: [5, 5, 0, 0]
              },
              emphasis: {
                itemStyle: {
                  color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                    { offset: 0, color: '#2378f7' },
                    { offset: 0.7, color: '#2378f7' },
                    { offset: 1, color: '#83bff6' }
                  ])
                }
              }
            }
          ]
        };
      },
      resizeCharts() {
        if (this.charts.content) {
          this.charts.content.resize();
        }
        if (this.charts.articleView) {
          this.charts.articleView.resize();
        }
      },
      disposeCharts() {
        if (this.charts.content) {
          this.charts.content.dispose();
          this.charts.content = null;
        }
        if (this.charts.articleView) {
          this.charts.articleView.dispose();
          this.charts.articleView = null;
        }
      }
    }
  }
</script>

<style scoped>

  .dashboard {
    display: flex;
    flex-direction: column;
    gap: 20px;
  }

  .summary-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
    gap: 16px;
  }

  .summary-card {
    background: #ffffff;
    border-radius: 16px;
    padding: 16px 18px;
    box-shadow: 0 10px 24px rgba(15, 23, 42, 0.08);
    border: 1px solid #eef2f7;
  }

  .summary-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
  }

  .summary-title {
    font-size: 14px;
    color: #64748b;
  }

  .summary-icon {
    width: 36px;
    height: 36px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 18px;
  }

  .summary-value {
    margin-top: 10px;
    font-size: 24px;
    color: #0f172a;
    font-weight: 600;
  }

  .summary-sub {
    margin-top: 4px;
    font-size: 12px;
    color: #94a3b8;
  }

  .panel-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 16px;
  }

  .panel {
    background: #ffffff;
    border-radius: 16px;
    padding: 16px 18px 12px;
    border: 1px solid #eef2f7;
    box-shadow: 0 10px 24px rgba(15, 23, 42, 0.08);
  }

  .panel-title {
    font-size: 15px;
    font-weight: 600;
    color: #0f172a;
    margin-bottom: 10px;
  }

  .panel-chart {
    height: 300px;
    width: 100%;
  }

  .panel-table {
    width: 100%;
  }

  @media screen and (max-width: 900px) {
    .panel-chart {
      height: 260px;
    }
  }

</style>
