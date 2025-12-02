<template>
  <!-- 页面整体容器 -->
  <div class="container">
    <!-- 头部区域 -->
    <header class="header">
      <div class="logo-area">
        <!-- 平台logo（这里用占位图，实际替换为你的图标） -->
        <img src="https://via.placeholder.com/50x50?text=融销通" alt="融销通logo" class="logo-icon">
        <div class="logo-text">
          <div class="logo-title">融销通</div>
          <div class="logo-subtitle">农产品融销一体平台</div>
        </div>
      </div>
    </header>

    <!-- 导航栏 -->
    <nav class="nav-bar">
      <ul class="nav-list">
        <li class="nav-item">首页</li>
        <li class="nav-item">商品货源</li>
        <li class="nav-item">求购需求</li>
        <li class="nav-item">农业知识</li>
        <li class="nav-item">专家指导</li>
        <li class="nav-item">购物车</li>
        <li class="nav-item has-dropdown">融资申请 ▾</li>
        <li class="nav-item has-dropdown">设置 ▾</li>
      </ul>
    </nav>

    <!-- 银行列表区域 -->
    <main class="bank-container">
      <div class="bank-card" v-for="(bank, index) in bankList" :key="index">
        <img :src="bank.logo" :alt="bank.name" class="bank-logo">
        <div class="bank-name">{{ bank.name }}</div>
      </div>
    </main>
  </div>
</template>

<script>
export default {
  name: "RongXiaoTongBankPage",
  data() {
    return {
      // 银行列表数据（实际项目中可从接口获取）
      bankList: [
        {
          name: "青岛银行",
          logo: "https://via.placeholder.com/80x80?text=BOD"
        },
        {
          name: "中国银行",
          logo: "https://via.placeholder.com/80x80?text=BOC"
        },
        {
          name: "中国工商银行",
          logo: "https://via.placeholder.com/80x80?text=ICBC"
        },
        {
          name: "日照银行",
          logo: "https://via.placeholder.com/80x80?text=日照银行"
        },
        {
          name: "华夏银行",
          logo: "https://via.placeholder.com/80x80?text=华夏银行"
        },
        {
          name: "中国建设银行",
          logo: "https://via.placeholder.com/80x80?text=CCB"
        },
        {
          name: "浦发银行",
          logo: "https://via.placeholder.com/80x80?text=SPDB"
        },
        {
          name: "平安银行",
          logo: "https://via.placeholder.com/80x80?text=平安银行"
        },
        {
          name: "中国民生银行",
          logo: "https://via.placeholder.com/80x80?text=民生银行"
        }
      ]
    };
  }
};
</script>

<style scoped>
/* 全局样式 */
.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  font-family: "微软雅黑", sans-serif;
}

/* 头部样式 */
.header {
  padding: 10px 0;
  display: flex;
  align-items: center;
}
.logo-area {
  display: flex;
  align-items: center;
}
.logo-icon {
  width: 50px;
  height: 50px;
  margin-right: 10px;
}
.logo-title {
  font-size: 20px;
  font-weight: bold;
  color: #333;
}
.logo-subtitle {
  font-size: 12px;
  color: #666;
}

/* 导航栏样式 */
.nav-bar {
  background-color: #4CAF50;
  color: #fff;
  height: 40px;
  line-height: 40px;
}
.nav-list {
  display: flex;
  list-style: none;
  padding: 0;
  margin: 0;
}
.nav-item {
  padding: 0 20px;
  cursor: pointer;
  font-size: 14px;
}
.nav-item:hover {
  background-color: #45a049;
}
.has-dropdown {
  position: relative;
}

/* 银行列表样式 */
.bank-container {
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  gap: 20px;
  padding: 30px 0;
}
.bank-card {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 20px;
  background-color: #fff;
  border: 1px solid #eee;
  border-radius: 4px;
  text-align: center;
}
.bank-logo {
  width: 80px;
  height: 80px;
  margin-bottom: 10px;
}
.bank-name {
  font-size: 14px;
  color: #333;
}
</style>