<!-- src/views/front/QuestionDetail.vue -->
<template>
  <div class="question-detail-page">
    <front-header></front-header>
    <div class="main-content">
      <!-- 页面标题 -->
      <div class="page-header">
        <h2>问题详情</h2>
        <el-button type="primary" @click="goBack" class="back-btn">
          <i class="el-icon-arrow-left"></i> 返回专家指导
        </el-button>
      </div>
      
      <!-- 问题详情内容 -->
      <div class="content-layout" v-loading="loading">
        <div class="detail-panel">
          <!-- 问题信息 -->
          <div class="question-section" v-if="question">
            <div class="question-header">
              <div class="question-info">
                <span class="question-id">问题ID: {{ question.id }}</span>
                <span class="asker-id">提问者ID: {{ question.askerId }}</span>
                <span class="expert-id">专家ID: {{ question.answerId }}</span>
              </div>
            </div>
            
            <div class="question-content">
              <h3 class="section-title">问题描述</h3>
              <div class="question-text">{{ question.question }}</div>
            </div>
            
            <div class="answer-content">
              <h3 class="section-title">专家解答</h3>
              <div class="answer-text">{{ question.answer }}</div>
            </div>
          </div>
          
          <!-- 空状态 -->
          <el-empty v-else description="问题不存在或加载失败"></el-empty>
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
  name: 'QuestionDetail',
  components: {
    FrontHeader,
    FrontFooter
  },
  data() {
    return {
      loading: false,
      question: null
    }
  },
  created() {
    this.getQuestionDetail()
  },
  methods: {
    async getQuestionDetail() {
      const questionId = this.$route.params.id
      if (!questionId) {
        this.$message.error('问题ID不能为空')
        return
      }
      
      this.loading = true
      try {
        const res = await Request.get(`/question/${questionId}`)
        
        if (res.code === '0') {
          this.question = res.data
        } else {
          this.$message.error(res.msg || '获取问题详情失败')
        }
      } catch (error) {
        console.error('获取问题详情失败:', error)
        this.$message.error('获取问题详情失败')
      } finally {
        this.loading = false
      }
    },
    
    goBack() {
      this.$router.go(-1) // 返回上一页
    }
  }
}
</script>

<style scoped>
.question-detail-page {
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

.back-btn {
  height: 36px;
  display: flex;
  align-items: center;
  padding: 0 16px;
}

.content-layout {
  display: flex;
  height: calc(100vh - 200px);
}

.detail-panel {
  flex: 1;
  background: white;
  border-radius: 12px;
  border: 1px solid #ebeef5;
  padding: 24px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.05);
  display: flex;
  flex-direction: column;
  overflow-y: auto;
}

.question-header {
  padding-bottom: 20px;
  border-bottom: 1px solid #ebeef5;
  margin-bottom: 24px;
}

.question-info {
  display: flex;
  gap: 20px;
  font-size: 14px;
  color: #606266;
}

.question-info span {
  background: #f5f7fa;
  padding: 4px 12px;
  border-radius: 16px;
}

.section-title {
  font-size: 18px;
  color: #2c3e50;
  margin: 0 0 16px 0;
  padding-bottom: 8px;
  border-bottom: 1px solid #f0f2f5;
}

.question-content, .answer-content {
  margin-bottom: 32px;
}

.question-text, .answer-text {
  font-size: 16px;
  color: #303133;
  line-height: 1.8;
  padding: 20px;
  background: #f8faf5;
  border-radius: 8px;
  border-left: 4px solid #67C23A;
}

.answer-text {
  background: #f0f7ff;
  border-left-color: #409EFF;
}
</style>