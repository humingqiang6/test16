import { createApp } from 'vue'
import './style.css'
import App from './App.vue'

const app = createApp(App)

// Define the custom focus directive
app.directive('focus', {
  mounted(el) {
    el.focus()
  }
})

app.mount('#app')
