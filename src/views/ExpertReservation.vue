<template>
  <div class="expert-home-container">
    <div class="dashboard-wrapper">
      <!-- 数据概览卡片 -->
      <div class="stat-cards">
        <el-card class="stat-card" shadow="hover">
          <div class="stat-header">
            <i class="el-icon-date stat-icon"></i>
            <div class="stat-title">待处理预约</div>
          </div>
          <div class="stat-value">
            <count-to :startVal="0" :endVal="reservationStats.pending" :duration="2000">
            </count-to>
          </div>
        </el-card>

        <el-card class="stat-card" shadow="hover">
          <div class="stat-header">
            <i class="el-icon-check stat-icon"></i>
            <div class="stat-title">已接受预约</div>
          </div>
          <div class="stat-value">
            <count-to :startVal="0" :endVal="reservationStats.accepted" :duration="2000">
            </count-to>
          </div>
        </el-card>
      </div>

      <div class="content-wrapper">
        <!-- 最近预约列表 -->
        <el-card class="chart-card" shadow="hover">
          <div slot="header" class="chart-header">
            <span>最近预约</span>
            <el-button type="text" @click="fetchRecentReservations">刷新</el-button>
          </div>
          <div class="chart-content">
            <el-table :data="recentReservations" style="width: 100%" stripe>
              <el-table-column prop="id" label="ID" width="80"></el-table-column>
              <el-table-column prop="address" label="地址" show-overflow-tooltip></el-table-column>
              <el-table-column prop="crop" label="作物"></el-table-column>
              <el-table-column prop="area" label="面积(亩)"></el-table-column>
              <el-table-column prop="phone" label="电话"></el-table-column>
              <el-table-column prop="consultant" label="咨询者"></el-table-column>
              <el-table-column prop="status" label="状态" width="100">
                <template slot-scope="scope">
                  <el-tag :type="getStatusType(scope.row.status)">
                    {{ getStatusText(scope.row.status) }}
                  </el-tag>
                </template>
              </el-table-column>
              <el-table-column label="操作" width="150">
                <template slot-scope="scope">
                  <el-button v-if="scope.row.status === 0" type="text" size="small" @click="acceptReservation(scope.row)">接受</el-button>
                  <span v-else>-</span>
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
    layout="prev, pager, next, jumper, ->, total"
    background
  >
  </el-pagination>
</div>
        </el-card>
      </div>
    </div>
  </div>
</template>

<script>
import Header from '@/components/Header.vue'
import { Timeline, TimelineItem, Card, Button } from 'element-ui'
import CountTo from 'vue-count-to'
import Request from '@/utils/request'

export default {
  name: 'ExpertHome',
  components: {
    Header,
    [Card.name]: Card,
    [Timeline.name]: Timeline,
    [TimelineItem.name]: TimelineItem,
    [Button.name]: Button,
    CountTo
  },
  data() {
    return {
      reservationStats: {
        pending: 0,
        accepted: 0
      },
      recentReservations: [],
      pagination: {
      currentPage: 1,
      pageSize: 5,
      total: 0
    }
    }
  },
  created() {
    this.fetchAllData()
  },
  methods: {
    fetchAllData() {
      this.fetchReservationStats()
      this.fetchRecentReservations()
    },
    
    async fetchReservationStats() {
      try {
        const res = await Request.get('/statistics/expert/reservations')
        if (res.code === '0') {
          this.reservationStats = res.data
        }
      } catch (error) {
        console.error('获取预约统计数据失败:', error)
      }
    },
    
    async fetchRecentReservations() {
  try {
    // 使用 PersonalReserve 接口只获取当前专家的预约
    const res = await Request.get('/reserve/PersonalReserve', {
      params: {
        page: this.pagination.currentPage,
        pageSize: this.pagination.pageSize
      }
    })
    if (res.code === '0') {
      // 解析预约内容
      this.recentReservations = (res.data.rows || []).map(item => {
        const content = item.content || ''
        const fields = content.split(';')
        const contentObj = {}
        
        fields.forEach(field => {
          const [key, value] = field.split(':')
          if (key && value) {
            contentObj[key] = value
          }
        })
        
        return {
          id: item.id,
          address: contentObj['地址'] || '',
          crop: contentObj['作物'] || '',
          area: contentObj['面积'] || '',
          phone: contentObj['电话'] || '',
          consultant: contentObj['咨询者'] || '',
          status: item.status,
          createTime: item.createTime
        }
      })
      
      // 更新分页信息
      this.pagination.total = res.data.total || 0
      
      // 直接从预约列表中统计待处理和已接受的预约数量
      this.reservationStats.pending = this.recentReservations.filter(item => item.status === 0).length
      this.reservationStats.accepted = this.recentReservations.filter(item => item.status === 1).length
    }
  } catch (error) {
    console.error('获取最近预约列表失败:', error)
  }
},
    
    getStatusText(status) {
      const statusMap = {
        0: '待处理',
        1: '已接受',
        2: '已拒绝'
      }
      return statusMap[status] || '未知'
    },
    handlePageChange(page) {
  this.pagination.currentPage = page
  this.fetchRecentReservations()
},
    
    getStatusType(status) {
      const typeMap = {
        0: 'warning',
        1: 'success',
        2: 'danger'
      }
      return typeMap[status] || 'info'
    },
    
    async acceptReservation(row) {
  try {
    // 使用 PUT 类型的 /reserve/accept 接口，参数为 id
    const res = await Request.put('/reserve/accept', null, {
      params: {
        id: row.id
      }
    })
    
    if (res.code === '0') {
      this.$message.success('预约已接受')
      // 更新本地状态
      row.status = 1
      // 重新获取统计数据
      this.fetchReservationStats()
    } else {
      this.$message.error(res.msg || '操作失败')
    }
  } catch (error) {
    console.error('接受预约失败:', error)
    this.$message.error('操作失败')
  }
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
    
    .el-pagination__total {
      margin-left: 10px;
    }
  }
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