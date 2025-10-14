<template>
  <div>
    <h1>Vue Focus Directive Example</h1>
    <input v-focus type="text" placeholder="This should be focused on load" />
    <br><br>
    <input type="text" placeholder="This is a normal input" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample'
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 4px;
}
</style>