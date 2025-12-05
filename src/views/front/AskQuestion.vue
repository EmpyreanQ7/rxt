<template>
  <div class="ask-question-page">
    <front-header></front-header>
    <div class="main-content">
      <div class="page-header">
        <h2>在线提问</h2>
        <el-button type="primary" @click="goBack" class="back-btn">
          <i class="el-icon-arrow-left"></i> 返回专家指导
        </el-button>
      </div>
      
      <div class="content-layout">
        <div class="ask-form-panel">
          <el-form 
            :model="questionForm" 
            :rules="rules" 
            ref="questionForm" 
            label-width="100px"
            class="question-form">
            
            <el-form-item label="问题描述" prop="question">
              <el-input
                type="textarea"
                :rows="6"
                placeholder="请输入您的问题描述..."
                v-model="questionForm.question"
                maxlength="500"
                show-word-limit>
              </el-input>
            </el-form-item>
            
            <el-form-item>
              <el-button type="primary" @click="submitQuestion" :loading="submitting">
                提交问题
              </el-button>
              <el-button @click="resetForm">重置</el-button>
            </el-form-item>
          </el-form>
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
  name: 'AskQuestion',
  components: {
    FrontHeader,
    FrontFooter
  },
  data() {
    return {
      submitting: false,
      questionForm: {
        question: ''
      },
      rules: {
        question: [
          { required: true, message: '请输入问题描述', trigger: 'blur' },
          { min: 5, message: '问题描述至少5个字符', trigger: 'blur' }
        ]
      }
    }
  },
  methods: {
    submitQuestion() {
      this.$refs.questionForm.validate(async (valid) => {
        if (valid) {
          this.submitting = true
          try {
            const res = await Request.post('/question/add', {
              id: 0,
              askerId: 0,
              answerId: 0,
              question: this.questionForm.question,
              answer: '',
              status: '',
              createdAt: 0,
              updatedAt: 0
            })
            
            if (res.code === '0') {
              this.$message.success('问题提交成功，请等待专家回复')
              this.resetForm()
            } else {
              this.$message.error(res.msg || '提交问题失败')
            }
          } catch (error) {
            console.error('提交问题失败:', error)
            this.$message.error('提交问题失败')
          } finally {
            this.submitting = false
          }
        }
      })
    },
    
    resetForm() {
      this.$refs.questionForm.resetFields()
    },
    
    goBack() {
      this.$router.go(-1)
    }
  }
}
</script>

<style scoped>
.ask-question-page {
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

.ask-form-panel {
  flex: 1;
  background: white;
  border-radius: 12px;
  border: 1px solid #ebeef5;
  padding: 24px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.05);
  display: flex;
  flex-direction: column;
}

.question-form {
  flex: 1;
  max-width: 800px;
  margin: 0 auto;
  width: 100%;
}

:deep(.el-form-item__label) {
  font-weight: 500;
  color: #303133;
}

:deep(.el-textarea__inner) {
  font-size: 16px;
  line-height: 1.6;
}
</style>