<template>
  <div class="expert-guidance-page">
    <front-header></front-header>
    <div class="main-content">
      <!-- 修改页面标题样式 -->
      <div class="page-header">
        <h2>专家指导</h2>
        <div class="article-count">共 {{ total }} 个问题</div>
      </div>
      
      <!-- 页面主体内容 -->
      <div class="content-layout">
        <!-- 左侧问题列表区域 -->
        <div class="left-panel">
          <!-- 问题查询框 -->
          <div class="search-section">
            <el-form :inline="true" @submit.native.prevent>
              <el-form-item>
                <el-input 
                  v-model="searchKey" 
                  placeholder="请输入关键词进行查询" 
                  @keyup.enter.native="searchQuestion"
                ></el-input>
              </el-form-item>
              <el-form-item>
                <el-button type="primary" @click="searchQuestion">查询</el-button>
                <el-button @click="resetSearch">重置</el-button>
                <el-button type="primary" @click="goToAskQuestion" class="ask-btn">
                  <i class="el-icon-edit"></i> 在线提问
                </el-button>
              </el-form-item>
            </el-form>
          </div>
          
          <!-- 问题列表 -->
          <div class="questions-section" v-loading="loading">
            <div 
              v-for="question in questions" 
              :key="question.id" 
              class="question-item"
              @click="selectQuestion(question)"
            >
              <div class="question-header">
                <span class="question-id">ID: {{ question.id }}</span>
                <span class="asker-id">提问者: {{ question.questionerName }}</span>
              </div>
              <div class="question-content">
                <h3 class="question-title">{{ question.question }}</h3>
                <p class="answer-preview">{{ question.answer }}</p>
              </div>
            </div>
            
            <!-- 空状态 -->
            <el-empty v-if="!loading && questions.length === 0" description="暂无问题数据"></el-empty>
          </div>
          
          <!-- 分页 -->
          <div class="pagination-section" v-if="total > 0">
            <el-pagination
              background
              :current-page="currentPage"
              :page-size="pageSize"
              :total="total"
              layout="prev, pager, next, jumper"
              @current-change="handlePageChange">
            </el-pagination>
          </div>
        </div>
        
        <!-- 右侧专家列表区域 -->
        <div class="right-panel">
          <!-- 专家列表区域 -->
          <div class="experts-section">
            <h3 class="experts-title">专家列表</h3>
            <div class="experts-list" v-loading="expertsLoading">
              <div 
  v-for="expert in experts" 
  :key="expert.id" 
  class="expert-item"
>
                <div class="expert-avatar">
                  <img :src="leadImage" alt="专家头像" class="avatar-img">
                </div>
                <div class="expert-info">
                  <div class="expert-name">{{ expert.username }}</div>
                  <div class="expert-email">{{ expert.email }}</div>
                </div>
                <div class="expert-actions">
                  <el-button 
                    size="small" 
                    type="primary" 
                    @click.stop="goToReservation(expert.id)"
                  >
                    线下预约
                  </el-button>
                </div>
              </div>
              
              <!-- 空状态 -->
              <el-empty 
                v-if="!expertsLoading && experts.length === 0" 
                description="暂无专家信息"
                :image-size="80">
              </el-empty>
            </div>
          </div>
        </div>
      </div>
    </div>
    <front-footer></front-footer>
  </div>
</template>

<script>
import FrontHeader from '@/components/front/FrontHeader.vue'
import FrontFooter from '@/components/front/FrontFooter.vue'
import Request from '@/utils/request'

export default {
  name: 'ExpertGuidance',
  components: {
    FrontHeader,
    FrontFooter
  },
  data() {
    return {
      loading: false,
      questions: [],
      currentPage: 1,
      pageSize: 5,
      total: 0,
      searchKey: '', // 修改为关键词搜索
      selectedQuestion: null,
      experts: [],
    expertsLoading: false,
    leadImage: require('@/assets/imgs/lead.png')
    }
  },
  created() {
    this.getQuestions()
    this.getExperts()
  },
  methods: {
    // 获取问题列表
    async getQuestions() {
      this.loading = true
      try {
        const res = await Request.get('/question/List', {
          params: {
            page: this.currentPage,
            pageSize: this.pageSize,
            key: this.searchKey // 添加关键词参数
          }
        })
        
        if (res.code === '0') {
          this.questions = res.data.rows
          this.total = res.data.total
        } else {
          this.$message.error(res.msg || '获取问题列表失败')
        }
      } catch (error) {
        console.error('获取问题列表失败:', error)
        this.$message.error('获取问题列表失败')
      } finally {
        this.loading = false
      }
      
    },
        goToReservation(expertId) {
      this.$router.push({
        path: '/reservation',
        query: { expertId: expertId }
      })
    },
    async getExperts() {
  this.expertsLoading = true
  try {
    const res = await Request.get('/question/ExpertList', {
      params: {
        page: 1,
        pageSize: 10,
        key: ''
      }
    })
    
    if (res.code === '0') {
      this.experts = res.data.rows || res.data.records || res.data || []
    } else {
      this.$message.error(res.msg || '获取专家列表失败')
    }
  } catch (error) {
    console.error('获取专家列表失败:', error)
    this.$message.error('获取专家列表失败')
  } finally {
    this.expertsLoading = false
  }
},
    // 根据关键词查询问题
    async searchQuestion() {
      this.currentPage = 1; // 每次搜索都从第一页开始
      this.getQuestions(); // 调用通用的获取问题方法
    },
    
    // 重置搜索
    resetSearch() {
      this.searchKey = ''
      this.currentPage = 1
      this.getQuestions()
    },
    
    // 处理分页变化
    handlePageChange(page) {
      this.currentPage = page
      this.getQuestions()
    },
        goToAskQuestion() {
      this.$router.push('/ask-question')
    },
    
    // 选择问题（右侧显示详情）
      selectQuestion(question) {
    this.$router.push(`/question/${question.id}`)
  },
    
    refreshPage() {
      window.location.reload()
    }
  }
}
</script>

<style scoped>
.expert-guidance-page {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  background: linear-gradient(135deg, #f8faf5 0%, #f5f7fa 100%);
}

.main-content {
  flex: 1;
  padding: 32px;
  max-width: 1200px;
  margin: 0 auto;
  width: 100%;
  box-sizing: border-box;
}

/* 修改页面标题样式，与农业资讯保持一致 */
.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 24px;
  background: white;
  padding: 20px 24px;
  border-radius: 12px;
  border: 1px solid #ebeef5;
  position: relative;
  overflow: hidden;
}

.page-header::before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  width: 4px;
  height: 100%;
  background: linear-gradient(to bottom, #67C23A, #85ce61);
}

.page-header h2 {
  font-size: 24px;
  font-weight: 500;
  color: #2c3e50;
  margin: 0;
}

.article-count {
  color: #606266;
  font-size: 14px;
  font-weight: 500;
  background: rgba(103, 194, 58, 0.1);
  padding: 6px 16px;
  border-radius: 20px;
}

/* 主体布局 */
.content-layout {
  display: flex;
  gap: 24px;
  height: calc(100vh - 200px);
}

/* 左侧面板 */
.left-panel {
  flex: 2;
  background: white;
  border-radius: 12px;
  border: 1px solid #ebeef5;
  padding: 24px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.05);
  display: flex;
  flex-direction: column;
}

/* 搜索区域 */
.search-section {
  margin-bottom: 24px;
  padding-bottom: 24px;
  border-bottom: 1px solid #ebeef5;
}

.ask-btn {
  margin-left: 10px;
}

/* 问题列表区域 */
.questions-section {
  flex: 1;
  overflow-y: auto;
}

.question-item {
  padding: 20px;
  border: 1px solid #ebeef5;
  border-radius: 8px;
  margin-bottom: 16px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.question-item:hover {
  border-color: #67C23A;
  box-shadow: 0 2px 8px rgba(103, 194, 58, 0.15);
}

.question-header {
  display: flex;
  justify-content: space-between;
  margin-bottom: 12px;
  font-size: 14px;
  color: #909399;
}

.question-id {
  font-weight: 500;
}

.asker-id {
  background: #f5f7fa;
  padding: 2px 8px;
  border-radius: 4px;
}

.question-title {
  font-size: 18px;
  color: #303133;
  margin: 0 0 12px 0;
  font-weight: 500;
}

.answer-preview {
  color: #606266;
  font-size: 14px;
  line-height: 1.6;
  margin: 0;
  display: -webkit-box;
  -webkit-box-orient: vertical;
  -webkit-line-clamp: 2;
  overflow: hidden;
}

/* 分页区域 */
.pagination-section {
  margin-top: 24px;
  display: flex;
  justify-content: center;
  padding-top: 24px;
  border-top: 1px solid #ebeef5;
}

/* 右侧面板 */
.right-panel {
  flex: 1;
  background: white;
  border-radius: 12px;
  border: 1px solid #ebeef5;
  padding: 24px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.05);
  display: flex;
  flex-direction: column;
}

/* 专家列表样式 */
.experts-section {
  width: 100%;
  display: flex;
  flex-direction: column;
  height: 100%;
}

.experts-title {
  font-size: 18px;
  color: #2c3e50;
  margin: 0 0 16px 0;
  padding-bottom: 12px;
  border-bottom: 1px solid #ebeef5;
  font-weight: 500;
}

.experts-list {
  flex: 1;
  overflow-y: auto;
}

.expert-item {
  display: flex;
  align-items: center;
  padding: 16px;
  border: 1px solid #ebeef5;
  border-radius: 8px;
  margin-bottom: 12px;
  transition: all 0.3s ease;
}

.expert-item:hover {
  border-color: #67C23A;
  box-shadow: 0 2px 8px rgba(103, 194, 58, 0.15);
}

.expert-avatar {
  margin-right: 16px;
}

.avatar-img {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid #f0f2f5;
}

.expert-info {
  flex: 1;
}

.expert-name {
  font-size: 16px;
  font-weight: 500;
  color: #303133;
  margin-bottom: 4px;
}

.expert-email {
  font-size: 14px;
  color: #909399;
}

/* 分页样式 */
:deep(.el-pagination.is-background .el-pager li:not(.disabled).active) {
  background-color: #67c23a;
}

:deep(.el-pagination.is-background .el-pager li:not(.disabled):hover) {
  color: #67c23a;
}
/* 在 ExpertGuidance.vue 的样式部分添加 */
.expert-item {
  display: flex;
  align-items: center;
  padding: 16px;
  border: 1px solid #ebeef5;
  border-radius: 8px;
  margin-bottom: 12px;
  transition: all 0.3s ease;
}

.expert-actions {
  margin-left: auto;
}
</style>