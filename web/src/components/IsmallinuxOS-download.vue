<template>
  <div class="page-wrapper">
    <div class="container">
      <header>
        <div class="badge">v17.0.1 ServerProt • Powered by Android (AOSP)</div>
        <h1>Ismallinux OS</h1>
        <p>Official Smartphone Operating System &amp; Recovery Downloads</p>
      </header>

      <main>
        <h2>📥 Official Release Files</h2>

        <div class="cards">
          <div v-for="file in releaseFiles" :key="file.name" class="card">
            <div class="file-info">
              <h3>{{ file.icon }} {{ file.name }}</h3>
              <p>{{ file.description }}</p>
              <span class="size-tag">Size: {{ file.size }}</span>
            </div>
            <a
              :class="['dl-btn', { secondary: file.isSecondary }]"
              :href="file.url"
            >
              {{ file.buttonLabel }}
            </a>
          </div>
        </div>
      </main>

      <footer>
        <p>&copy; 2026 Ismallinux OS. All rights reserved. Proprietary software.</p>
      </footer>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue';

const baseDownloadUrl = 'https://github.com/ismalinux/new-phone-os-powered-by-android-/releases/download/v17.0.1';

const releaseFiles = ref([
  {
    icon: '📱',
    name: 'IsmallinuxOS-17.0-ServerProt.img.xz',
    description: 'Compressed AOSP mobile system image for supported smartphones.',
    size: '1.8 GB',
    buttonLabel: 'Download .img.xz',
    url: `${baseDownloadUrl}/IsmallinuxOS-17.0-ServerProt.img.xz`,
    isSecondary: false
  },
  {
    icon: '🛠️',
    name: 'IsmallinuxOS-Recovery-Tools.zip',
    description: 'Official smartphone recovery scripts and flashing utilities.',
    size: '3.1 KB',
    buttonLabel: 'Download .zip',
    url: `${baseDownloadUrl}/IsmallinuxOS-Recovery-Tools.zip`,
    isSecondary: false
  },
  {
    icon: '💿',
    name: 'IsmallinuxOS-x86_64-ServerProt.iso',
    description: 'Bootable x86_64 edition image (ServerProt build).',
    size: '965.5 MB',
    buttonLabel: 'Download .iso',
    url: `${baseDownloadUrl}/IsmallinuxOS-x86_64-ServerProt.iso`,
    isSecondary: true
  }
]);
</script>

<style scoped>
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}
.page-wrapper {
  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
  background-color: #000000;
  color: #f3f4f6;
  line-height: 1.6;
  min-height: 100vh;
  padding: 30px 15px;
}
.container {
  max-width: 900px;
  margin: 0 auto;
}
header {
  text-align: center;
  padding: 40px 20px;
  background: linear-gradient(135deg, #064e3b 0%, #090d16 100%);
  border: 1px solid #10b981;
  border-radius: 16px;
  margin-bottom: 30px;
}
header h1 {
  font-size: 2.5rem;
  color: #ffffff;
  margin-bottom: 8px;
}
header p {
  font-size: 1.1rem;
  color: #a7f3d0;
}
.badge {
  display: inline-block;
  background: rgba(16, 185, 129, 0.15);
  color: #34d399;
  padding: 5px 14px;
  border-radius: 999px;
  font-size: 0.85rem;
  font-weight: 600;
  margin-bottom: 15px;
  border: 1px solid #10b981;
}
h2 {
  font-size: 1.5rem;
  color: #10b981;
  margin-bottom: 18px;
}
.cards {
  display: grid;
  grid-template-columns: 1fr;
  gap: 18px;
  margin-bottom: 35px;
}
.card {
  background-color: #0f0f0f;
  border: 1px solid #262626;
  border-radius: 14px;
  padding: 22px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 15px;
}
.card:hover {
  border-color: #10b981;
}
.file-info h3 {
  font-size: 1.15rem;
  color: #ffffff;
  margin-bottom: 4px;
  word-break: break-all;
}
.file-info p {
  font-size: 0.92rem;
  color: #a3a3a3;
  margin-bottom: 8px;
}
.size-tag {
  display: inline-block;
  background-color: #171717;
  color: #34d399;
  border: 1px solid #262626;
  font-size: 0.8rem;
  font-weight: 700;
  padding: 3px 10px;
  border-radius: 6px;
}
.dl-btn {
  background-color: #10b981;
  color: #000000;
  text-decoration: none;
  font-weight: 700;
  padding: 12px 20px;
  border-radius: 10px;
  white-space: nowrap;
}
.dl-btn:hover {
  background-color: #34d399;
}
.dl-btn.secondary {
  background-color: #3b82f6;
  color: #ffffff;
}
.dl-btn.secondary:hover {
  background-color: #60a5fa;
}
footer {
  text-align: center;
  color: #525252;
  font-size: 0.85rem;
  padding-top: 20px;
  border-top: 1px solid #171717;
}
</style>
