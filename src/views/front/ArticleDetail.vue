<template>
  <div class="article-detail-page">
    <front-header></front-header>
    <div class="main-content" v-loading="loading">
      <!-- 文章内容区 -->
      <div class="article-container" v-if="article">
        <h1 class="article-title">{{ article.title }}</h1>
        
        <!-- 文章摘要 -->
        <div class="article-summary" v-if="article.summary">
          <i class="el-icon-info-filled"></i>
          {{ article.summary }}
        </div>
        
        <div class="article-meta">
          <div class="meta-left">
            <span class="publish-time">
              <i class="el-icon-time"></i>
              {{ formatTime(article.createdAt) }}
            </span>
            <span class="view-count">
              <i class="el-icon-view"></i>
              {{ article.viewCount }} 阅读
            </span>
          </div>
          <div class="meta-right">
            <el-button type="text" icon="el-icon-back" @click="$router.push('/articles')">
              返回列表
            </el-button>
          </div>
        </div>

        <!-- 封面图 -->
        <div class="cover-image" v-if="article.coverImage">
          <el-image 
            :src="article.coverImage?.startsWith('http') ? article.coverImage : `/api${article.coverImage}`"
            fit="cover">
            <div slot="error" class="image-slot">
              <i class="el-icon-picture-outline"></i>
            </div>
          </el-image>
        </div>

        <!-- 文章内容 -->
        <div class="article-content" v-html="article.content"></div>
<!-- 评论区域 -->
<!-- 评论区域 -->
<div class="comments-section" v-if="comments.length > 0 || !commentLoading">
  <h3 class="comments-title">评论 ({{ comments.length }})</h3>
  
  <!-- 添加评论输入框 -->
  <div class="add-comment">
    <el-input 
      type="textarea" 
      v-model="newComment" 
      placeholder="请输入您的评论..."
      :rows="3"
      maxlength="500"
      show-word-limit>
    </el-input>
    <div class="comment-actions">
      <el-button 
        type="primary" 
        size="small" 
        @click="submitComment" 
        :loading="submitting"
        :disabled="!newComment.trim()">
        发表评论
      </el-button>
    </div>
  </div>
  
  <div class="comments-list" v-loading="commentLoading">
    <div 
      v-for="comment in comments" 
      :key="comment.id" 
      class="comment-item"
    >
      <div class="comment-header">
        <span class="comment-user">用户ID: {{ comment.userId }}</span>
      </div>
      <div class="comment-content">
        {{ comment.comment }}
      </div>
    </div>
    
    <el-empty 
      v-if="!commentLoading && comments.length === 0" 
      description="暂无评论"
      :image-size="80"
    ></el-empty>
  </div>
</div>
<!-- >>>>>>>>>> 结束 <<<<<<<<<< -->
      </div>

      <!-- 空状态 -->
      <el-empty v-else-if="!loading" description="文章不存在或已被删除">
        <el-button type="primary" @click="$router.push('/articles')">返回列表</el-button>
      </el-empty>
    </div>
    <front-footer></front-footer>
  </div>
</template>

<script>
import FrontHeader from '@/components/front/FrontHeader.vue'
import FrontFooter from '@/components/front/FrontFooter.vue'
import Request from '@/utils/request'
import { formatTime } from '@/utils/time'

export default {
  name: 'ArticleDetail',
  components: {
    FrontHeader,
    FrontFooter
  },
  data() {
    return {
      loading: false,
      article: null,
      comments: [],
      commentLoading: false,
      newComment: '', // 新评论内容
      submitting: false // 提交状态
    }
  },
  created() {
    this.getArticleDetail()
    this.getComments()

  },
  methods: {
    formatTime,
    async getArticleDetail() {
      const id = this.$route.params.id
      if (!id) {
        this.$router.push('/articles')
        return
      }

      this.loading = true
      try {
        const res = await Request.get(`/article/${id}`)
        if (res.code === '0') {
          this.article = res.data
          // 更新浏览量
          // await Request.put(`/article/${id}/view`)
          // this.article.viewCount++
        } else {
          this.$message.error(res.msg||'获取文章详情失败')
        }
      } catch (error) {
        console.error('获取文章详情失败:', error)
        this.$message.error(error.message||'获取文章详情失败')
      } finally {
        this.loading = false
      }
    },

  async getComments() {
  const articleId = this.$route.params.id
  if (!articleId) return
  
  this.commentLoading = true
  try {
    const res = await Request.get('/article/context', {
      params: {
        articleId: articleId
      }
    })
      if (res.code === '0') {
        this.comments = res.data
      } else {
        this.$message.error(res.msg || '获取评论失败')
      }
    } catch (error) {
      console.error('获取评论失败:', error)
      this.$message.error('获取评论失败')
    } finally {
      this.commentLoading = false
    }
  },
  // >>>>>>>>>> 添加以下方法 <<<<<<<<<<
  async submitComment() {
    if (!this.newComment.trim()) {
      this.$message.warning('请输入评论内容');
      return;
    }
    
    if (!this.article) {
      this.$message.error('文章信息获取失败');
      return;
    }
    
    this.submitting = true;
    try {
      const res = await Request.post('/article/context', {
      comment: this.newComment
    }, {
      params: {
        articleId: parseInt(this.$route.params.id)
      }
    });
      
      if (res.code === '0') {
        this.$message.success('评论发表成功');
        this.newComment = ''; // 清空输入框
        this.getComments(); // 重新获取评论列表
      } else {
        this.$message.error(res.msg || '评论发表失败');
      }
    } catch (error) {
      console.error('发表评论失败:', error);
      this.$message.error('评论发表失败');
    } finally {
      this.submitting = false;
    }
  }
  // >>>>>>>>>> 结束 <<<<<<<<<<
  }
}
</script>

<style scoped>
.article-detail-page {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  background: linear-gradient(135deg, #f8faf5 0%, #f5f7fa 100%);
}

.main-content {
  flex: 1;
  padding: 32px;
  max-width: 1000px;
  margin: 0 auto;
  width: 100%;
  box-sizing: border-box;
}

.article-container {
  background: white;
  padding: 32px;
  border-radius: 12px;
  border: 1px solid #ebeef5;
  position: relative;
  overflow: hidden;
}

.article-container::before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  width: 4px;
  height: 100%;
  background: linear-gradient(to bottom, #67C23A, #85ce61);
}

.article-title {
  font-size: 28px;
  font-weight: 500;
  color: #2c3e50;
  margin: 0 0 24px 0;
  line-height: 1.4;
}

.article-meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-bottom: 24px;
  margin-bottom: 24px;
  border-bottom: 1px solid #ebeef5;
  background: #f8faf5;
  padding: 16px 24px;
  border-radius: 8px;
}

.meta-left {
  display: flex;
  gap: 20px;
  color: #909399;
  font-size: 14px;
}

.publish-time, .view-count {
  display: flex;
  align-items: center;
  gap: 4px;
}

.meta-right :deep(.el-button) {
  font-size: 14px;
}

.meta-right :deep(.el-button:hover) {
  color: #67c23a;
}

.cover-image {
  margin-bottom: 32px;
  border-radius: 8px;
  overflow: hidden;
  border: 1px solid #ebeef5;
  transition: all 0.3s ease;
}

.cover-image:hover {
  transform: scale(1.01);
}

.cover-image :deep(.el-image) {
  width: 100%;
  max-height: 400px;
}

.article-content {
  line-height: 1.8;
  color: #303133;
  font-size: 16px;
  padding: 0 24px;
}

/* 取消 scoped 以便样式能作用于富文本内容 */
.article-content :deep(.w-e-text-container) {
  background: transparent;
  border: none;
}

.article-content :deep(img) {
  max-width: 100%;
  height: auto !important;
  border-radius: 4px;
  margin: 16px 0;
  display: block;
}

.article-content :deep(p) {
  margin: 16px 0;
  line-height: 1.8;
}

.article-content :deep(h1) { font-size: 28px; margin: 28px 0 18px; }
.article-content :deep(h2) { font-size: 24px; margin: 24px 0 16px; }
.article-content :deep(h3) { font-size: 20px; margin: 20px 0 14px; }
.article-content :deep(h4) { font-size: 18px; margin: 18px 0 12px; }
.article-content :deep(h5) { font-size: 16px; margin: 16px 0 10px; }
.article-content :deep(h6) { font-size: 15px; margin: 15px 0 10px; }

.article-content :deep(h1),
.article-content :deep(h2),
.article-content :deep(h3),
.article-content :deep(h4),
.article-content :deep(h5),
.article-content :deep(h6) {
  color: #2c3e50;
  font-weight: 600;
  line-height: 1.4;
}

.article-content :deep(a) {
  color: #67c23a;
  text-decoration: none;
  border-bottom: 1px solid transparent;
  transition: all 0.3s;
}

.article-content :deep(a:hover) {
  border-bottom-color: #67c23a;
}

.article-content :deep(blockquote) {
  margin: 16px 0;
  padding: 16px 24px;
  background: #f8f9fa;
  border-left: 4px solid #67c23a;
  color: #606266;
}

.article-content :deep(pre) {
  background: #f8f9fa;
  padding: 16px;
  border-radius: 8px;
  overflow-x: auto;
  margin: 16px 0;
}

.article-content :deep(code) {
  background: #f8f9fa;
  padding: 2px 6px;
  border-radius: 4px;
  color: #e6a23c;
  font-family: Consolas, Monaco, 'Andale Mono', monospace;
}

.article-content :deep(ul),
.article-content :deep(ol) {
  padding-left: 24px;
  margin: 16px 0;
}

.article-content :deep(li) {
  margin: 8px 0;
  line-height: 1.6;
}

.article-content :deep(table) {
  border-collapse: collapse;
  width: 100%;
  margin: 16px 0;
}

.article-content :deep(th),
.article-content :deep(td) {
  border: 1px solid #ebeef5;
  padding: 12px;
  text-align: left;
}

.article-content :deep(th) {
  background-color: #f8f9fa;
  font-weight: 500;
}

.article-content :deep(hr) {
  border: none;
  border-top: 1px solid #ebeef5;
  margin: 24px 0;
}

/* 代码块样式优化 */
.article-content :deep(pre code) {
  background: transparent;
  padding: 0;
  color: inherit;
  display: block;
}

/* 图片说明文字样式 */
.article-content :deep(figure) {
  margin: 16px 0;
  text-align: center;
}

.article-content :deep(figcaption) {
  color: #909399;
  font-size: 14px;
  margin-top: 8px;
}

/* 摘要样式 */
.article-summary {
  background: #f8faf5;
  padding: 16px 24px;
  border-radius: 8px;
  margin: 0 0 24px 0;
  color: #606266;
  font-size: 15px;
  line-height: 1.6;
  display: flex;
  align-items: flex-start;
  gap: 12px;
  position: relative;
  overflow: hidden;
}

.article-summary::before {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(135deg, rgba(103, 194, 58, 0.05), transparent);
}

.article-summary i {
  color: #67c23a;
  font-size: 18px;
  margin-top: 3px;
}
/* >>>>>>>>>> 添加以下样式 <<<<<<<<<< */
.comments-section {
  margin-top: 40px;
  padding-top: 32px;
  border-top: 1px solid #ebeef5;
}

.comments-title {
  font-size: 20px;
  font-weight: 500;
  color: #2c3e50;
  margin: 0 0 24px 0;
}

.comment-item {
  background: #f8faf5;
  padding: 16px 20px;
  border-radius: 8px;
  margin-bottom: 16px;
}

.comment-item:last-child {
  margin-bottom: 0;
}

.comment-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.comment-user {
  font-size: 14px;
  color: #909399;
  font-weight: 500;
}

.comment-content {
  font-size: 15px;
  color: #303133;
  line-height: 1.6;
}

.add-comment {
  margin-bottom: 32px;
  padding: 20px;
  background: #f8faf5;
  border-radius: 8px;
}

.comment-actions {
  margin-top: 12px;
  text-align: right;
}
/* >>>>>>>>>> 结束 <<<<<<<<<< */
</style> 