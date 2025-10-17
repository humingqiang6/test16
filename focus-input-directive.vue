<!-- 自定义指令：聚焦输入框 -->
<template>
  <div class="focus-input-example">
    <h2>Vue 自定义聚焦指令示例</h2>
    <input 
      type="text" 
      v-focus 
      placeholder="页面加载后自动聚焦到此输入框" 
    />
    <br><br>
    <input 
      type="text" 
      placeholder="普通输入框" 
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义自定义指令
    focus: {
      // 当被绑定的元素挂载到 DOM 时聚焦
      mounted(el) {
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
.focus-input-example {
  padding: 20px;
}

input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>