const { defineConfig } = require("@vue/cli-service");
module.exports = defineConfig({
  transpileDependencies: true,
  lintOnSave: false, //关闭语法检查
  devServer: {  
    client: {
      overlay: false
    },              //设置本地默认端口  选填
    port: 9572,
    proxy: {                 //设置代理，必须填
      '/api': {              //设置拦截器  拦截器格式   斜杠+拦截器名字，名字可以自己定
        target: 'http://8.138.25.239:9571',     //代理的目标地址
        changeOrigin: true,              //是否设置同源，输入是的
      }
    }
 
  },
});