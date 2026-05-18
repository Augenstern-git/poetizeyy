<template>
  <div class="myTag" :style="bg">
    <span class="name"><i class="el-icon-price-tag" style="margin-right: 5px; font-weight: 700"></i>{{info}}</span>
  </div>
</template>

<script>
  export default {
    props: {
      info: {
        type: String,
        default: "一只小毛驴"
      },
      color: {
        type: String
      }
    },
    data() {
      return {
        bg: {"background": this.color}
      };
    }
  }
</script>

<style scoped>

  .myTag {
    cursor: pointer;
    color: var(--white);
    border-radius: 8px;
    padding: 10px 20px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
    transition: all 0.3s;
  }

  .myTag:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.25);
  }

</style>
