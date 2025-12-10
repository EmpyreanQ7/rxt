<template>
  <div class="expert-home-container">
    <div class="dashboard-wrapper">
      <!-- 数据概览卡片 -->
      <div class="stat-cards">
        <el-card class="stat-card" shadow="hover">
          <div class="stat-header">
            <i class="el-icon-date stat-icon"></i>
            <div class="stat-title">全部问题</div>
          </div>
          <div class="stat-value">
            <count-to :startVal="0" :endVal="pagination.total" :duration="2000">
            </count-to>
          </div>
        </el-card>
      </div>

      <div class="content-wrapper">
        <!-- 问题列表 -->
        <el-card class="chart-card" shadow="hover">
          <div slot="header" class="chart-header">
            <span>问题列表</span>
            <el-button type="text" @click="fetchQuestions">刷新</el-button>
          </div>
          <div class="chart-content">
            <el-table :data="questions" style="width: 100%" stripe>
              <el-table-column prop="id" label="ID" width="80"></el-table-column>
              <el-table-column prop="question" label="问题" show-overflow-tooltip></el-table-column>
              <el-table-column prop="answer" label="回答" show-overflow-tooltip>
                <template slot-scope="scope">
                  <span v-if="scope.row.answer">{{ scope.row.answer }}</span>
                  <span v-else class="no-answer">-</span>
                </template>
              </el-table-column>
              <el-table-column prop="questionerName" label="提问者"></el-table-column>
              <el-table-column prop="status" label="状态" width="100">
                <template slot-scope="scope">
                  <el-tag :type="getStatusType(scope.row.status)">
                    {{ getStatusText(scope.row.status) }}
                  </el-tag>
                </template>
              </el-table-column>
              <el-table-column label="操作" width="200">
                <template slot-scope="scope">
                  <el-button 
                    v-if="!scope.row.answer || scope.row.answer.trim() === ''" 
                    type="text" 
                    size="small" 
                    @click="answerQuestion(scope.row)"
                  >
                    回答
                  </el-button>
                  <el-button 
                    v-else 
                    type="text" 
                    size="small" 
                    @click="editAnswer(scope.row)"
                  >
                    修改
                  </el-button>
                  <el-button 
                    type="text" 
                    size="small" 
                    @click="viewDetail(scope.row)"
                  >
                    查看详情
                  </el-button>
                </template>
              </el-table-column>
            </el-table>
          </div>
          <div class="pagination-container">
            <el-pagination
              @current-change="handlePageChange"
              :current-page="pagination.currentPage"
              :page-size="pagination.pageSize"
              :total="pagination.total"
              layout="prev, pager, next, jumper"
              background
            >
            </el-pagination>
          </div>
        </el-card>
      </div>
    </div>

    <!-- 回答/修改对话框 -->
    <el-dialog 
      :title="dialogTitle" 
      :visible.sync="dialogVisible" 
      width="50%"
      @close="handleDialogClose"
    >
      <el-form :model="currentQuestion" label-width="80px">
        <el-form-item label="问题">
          <el-input 
            type="textarea" 
            :value="currentQuestion.question" 
            readonly
          ></el-input>
        </el-form-item>
        <el-form-item label="回答">
          <el-input 
            type="textarea" 
            v-model="currentQuestion.answer" 
            :rows="4"
            placeholder="请输入回答内容"
          ></el-input>
        </el-form-item>
      </el-form>
      <span slot="footer" class="dialog-footer">
        <el-button @click="dialogVisible = false">取 消</el-button>
        <el-button type="primary" @click="saveAnswer">确 定</el-button>
      </span>
    </el-dialog>

    <!-- 问题详情对话框 -->
    <el-dialog 
      title="问题详情" 
      :visible.sync="detailDialogVisible" 
      width="50%"
    >
      <el-form label-width="80px">
        <el-form-item label="问题ID">
          <el-input :value="detailQuestion.id" readonly></el-input>
        </el-form-item>
        <el-form-item label="问题">
          <el-input 
            type="textarea" 
            :value="detailQuestion.question" 
            readonly
            :rows="3"
          ></el-input>
        </el-form-item>
        <el-form-item label="提问者">
          <el-input :value="detailQuestion.questionerName" readonly></el-input>
        </el-form-item>
        <el-form-item label="回答">
          <el-input 
            type="textarea" 
            :value="detailQuestion.answer || '暂无回答'" 
            readonly
            :rows="4"
          ></el-input>
        </el-form-item>
        <el-form-item label="状态">
          <el-tag :type="getStatusType(detailQuestion.status)">
            {{ getStatusText(detailQuestion.status) }}
          </el-tag>
        </el-form-item>
      </el-form>
      <span slot="footer" class="dialog-footer">
        <el-button @click="detailDialogVisible = false">关 闭</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import Header from '@/components/Header.vue'
import { Timeline, TimelineItem, Card, Button, Dialog, Form, FormItem, Input } from 'element-ui'
import CountTo from 'vue-count-to'
import Request from '@/utils/request'

export default {
  name: 'ExpertQA',
  components: {
    Header,
    [Card.name]: Card,
    [Timeline.name]: Timeline,
    [TimelineItem.name]: TimelineItem,
    [Button.name]: Button,
    [Dialog.name]: Dialog,
    [Form.name]: Form,
    [FormItem.name]: FormItem,
    [Input.name]: Input,
    CountTo
  },
  data() {
    return {
      questions: [],
      pagination: {
        currentPage: 1,
        pageSize: 5,
        total: 0
      },
      dialogVisible: false,
      dialogTitle: '',
      currentQuestion: {
        id: null,
        question: '',
        answer: '',
        questionerName: '',
        status: 0
      },
      isEditing: false,
      detailDialogVisible: false,
      detailQuestion: {
        id: null,
        question: '',
        answer: '',
        questionerName: '',
        status: 0
      }
    }
  },
  created() {
    this.fetchAllData()
  },
  methods: {
    fetchAllData() {
      this.fetchQuestions()
    },
    
    async fetchQuestions() {
      try {
        const res = await Request.get('/question/List', {
          params: {
            page: this.pagination.currentPage,
            pageSize: this.pagination.pageSize
          }
        })
        
        if (res.code === '0') {
          // 根据实际返回的数据结构调整
          this.questions = (res.data.rows || []).map(item => {
            return {
              id: item.id,
              question: item.question || '',
              answer: item.answer || '',
              questionerName: item.questionerName || '',
              status: (item.answer && item.answer.trim() !== '') ? 1 : 0
            }
          })
          
          // 更新分页信息
          this.pagination.total = res.data.total || 0
        }
      } catch (error) {
        console.error('获取问题列表失败:', error)
      }
    },
    
    getStatusText(status) {
      const statusMap = {
        0: '未回答',
        1: '已回答'
      }
      return statusMap[status] || '未知'
    },
    
    getStatusType(status) {
      const typeMap = {
        0: 'warning',
        1: 'success'
      }
      return typeMap[status] || 'info'
    },
    
    handlePageChange(page) {
      this.pagination.currentPage = page
      this.fetchQuestions()
    },
    
    answerQuestion(row) {
      this.currentQuestion = { ...row }
      this.dialogTitle = '回答问题'
      this.isEditing = false
      this.dialogVisible = true
    },
    
    editAnswer(row) {
      this.currentQuestion = { ...row }
      this.dialogTitle = '修改回答'
      this.isEditing = true
      this.dialogVisible = true
    },
    
    async saveAnswer() {
  try {
    // 使用新的PUT接口 /question/answer，参数作为查询参数传递
    const res = await Request.put('/question/answer', null, {
      params: {
        id: this.currentQuestion.id,
        answer: this.currentQuestion.answer
      }
    })
    
    if (res.code === '0') {
      this.$message.success(this.isEditing ? '回答修改成功' : '回答保存成功')
      this.dialogVisible = false
      // 更新本地状态
      const index = this.questions.findIndex(q => q.id === this.currentQuestion.id)
      if (index !== -1) {
        this.questions[index].answer = this.currentQuestion.answer
        this.questions[index].status = this.currentQuestion.answer.trim() !== '' ? 1 : 0
      }
      // 重新获取数据
      this.fetchQuestions()
    } else {
      this.$message.error(res.msg || '操作失败')
    }
  } catch (error) {
    console.error('保存回答失败:', error)
    this.$message.error('操作失败')
  }
},
    
    handleDialogClose() {
      this.currentQuestion = {
        id: null,
        question: '',
        answer: '',
        questionerName: '',
        status: 0
      }
    },
    
    viewDetail(row) {
      this.detailQuestion = { ...row }
      this.detailDialogVisible = true
    }
  }
}
</script>

<style lang="less" scoped>
.expert-home-container {
  display: flex;
  flex-direction: column;
  height: 100%;
}

.dashboard-wrapper {
  padding: 20px;
  flex: 1;
  overflow-y: auto;
}

.stat-cards {
  display: flex;
  gap: 20px;
  margin-bottom: 20px;
}

.stat-card {
  flex: 1;
  min-width: 240px;

  .stat-header {
    display: flex;
    align-items: center;
    margin-bottom: 16px;
  }

  .stat-icon {
    font-size: 24px;
    margin-right: 12px;
    color: #409eff;
  }

  .stat-title {
    font-size: 16px;
    color: #606266;
  }

  .stat-value {
    font-size: 24px;
    font-weight: bold;
    color: #303133;
    margin-bottom: 16px;
  }
}

.content-wrapper {
  display: flex;
  gap: 20px;
  margin-top: 20px;

  .chart-card {
    flex: 1;
    min-width: 400px;
  }

  .notice-card {
    flex: 1;
    min-width: 400px;
  }
}

.chart-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 16px;
  font-weight: bold;
}

.chart-content {
  min-height: 400px;
}

.notice-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 16px;
  font-weight: bold;
}

.notice-content {
  max-height: 600px;
  overflow-y: auto;
}

.notice-item {
  margin-bottom: 8px;

  h4 {
    margin: 0 0 8px;
    color: #303133;
  }

  .notice-text {
    color: #606266;
    margin: 0;
    line-height: 1.6;
  }
}

:deep(.el-timeline-item__node--primary) {
  background-color: #409eff;
}

:deep(.el-timeline-item__node--success) {
  background-color: #67c23a;
}

:deep(.el-timeline-item__node--warning) {
  background-color: #e6a23c;
}

:deep(.el-timeline-item__node--danger) {
  background-color: #f56c6c;
}

.pagination-container {
  display: flex;
  justify-content: center;
  padding: 20px 0;
  
  :deep(.el-pagination) {
    .el-pager li.active {
      background-color: #409eff;
      color: white;
    }
  }
}

.no-answer {
  color: #909399;
}

@media screen and (max-width: 1200px) {
  .content-wrapper {
    flex-direction: column;

    .chart-card,
    .notice-card {
      width: 100%;
    }
  }
}
</style>