<!-- 创建新文件 src/views/front/Reservation.vue -->
<template>
  <div class="reservation-page">
    <front-header></front-header>
    <div class="main-content">
      <div class="page-header">
        <h2>线下预约</h2>
      </div>
      
      <div class="reservation-form-container">
        <el-form 
          :model="reservationForm" 
          :rules="rules" 
          ref="reservationForm" 
          label-width="100px"
          class="reservation-form"
        >
          <el-form-item label="地址" prop="address">
            <el-input 
              v-model="reservationForm.address" 
              placeholder="请输入详细地址"
            ></el-input>
          </el-form-item>
          
          <el-form-item label="种植作物" prop="crop">
            <el-input 
              v-model="reservationForm.crop" 
              placeholder="请输入种植作物"
            ></el-input>
          </el-form-item>
          
          <el-form-item label="面积" prop="area">
            <el-input 
              v-model="reservationForm.area" 
              placeholder="请输入种植面积（亩）"
            >
              <template slot="append">亩</template>
            </el-input>
          </el-form-item>
          
          <el-form-item label="联系电话" prop="phone">
            <el-input 
              v-model="reservationForm.phone" 
              placeholder="请输入联系电话"
            ></el-input>
          </el-form-item>
          
          <el-form-item label="咨询者" prop="consultant">
            <el-input 
              v-model="reservationForm.consultant" 
              placeholder="请输入咨询者姓名"
            ></el-input>
          </el-form-item>
          
          <el-form-item>
            <el-button 
              type="primary" 
              @click="submitReservation"
              :loading="submitting"
            >
              提交预约
            </el-button>
            <el-button @click="goBack">返回</el-button>
          </el-form-item>
        </el-form>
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
  name: 'Reservation',
  components: {
    FrontHeader,
    FrontFooter
  },
  data() {
    return {
      submitting: false,
      reservationForm: {
        address: '',
        crop: '',
        area: '',
        phone: '',
        consultant: ''
      },
      rules: {
        address: [
          { required: true, message: '请输入地址', trigger: 'blur' }
        ],
        crop: [
          { required: true, message: '请输入种植作物', trigger: 'blur' }
        ],
        area: [
          { required: true, message: '请输入种植面积', trigger: 'blur' }
        ],
        phone: [
          { required: true, message: '请输入联系电话', trigger: 'blur' }
        ],
        consultant: [
          { required: true, message: '请输入咨询者姓名', trigger: 'blur' }
        ]
      }
    }
  },
  methods: {
    goBack() {
      this.$router.go(-1)
    },
    
    async submitReservation() {
      this.$refs.reservationForm.validate(async (valid) => {
        if (valid) {
          this.submitting = true
          try {
            // 构造预约内容字符串
            const content = `地址:${this.reservationForm.address};作物:${this.reservationForm.crop};面积:${this.reservationForm.area};电话:${this.reservationForm.phone};咨询者:${this.reservationForm.consultant}`
            
            const res = await Request.post('/reserve/add', {
              responderId: this.$route.query.expertId,
              content: content
            })
            
            if (res.code === '0') {
              this.$message.success('预约提交成功')
              this.$router.go(-1)
            } else {
              this.$message.error(res.msg || '预约提交失败')
            }
          } catch (error) {
            console.error('预约提交失败:', error)
            this.$message.error('预约提交失败')
          } finally {
            this.submitting = false
          }
        }
      })
    }
  }
}
</script>

<style scoped>
.reservation-page {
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

.reservation-form-container {
  background: white;
  border-radius: 12px;
  border: 1px solid #ebeef5;
  padding: 24px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.05);
  max-width: 600px;
  margin: 0 auto;
}

.reservation-form {
  margin-top: 20px;
}

:deep(.el-form-item__label) {
  font-weight: 500;
}
</style>