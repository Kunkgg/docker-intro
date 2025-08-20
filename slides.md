---
theme: seriph
background: images/docker.png
transition: slide-left
---

# Docker 简介

---
transition: slide-left
---

# 提纲

- 🐳 **什么是容器? 什么是 Docker? 为什么使用 Docker?**
- 🧩 **Docker 的核心概念**
- ⚙️ **Docker 的工作原理**
- 🗂️ **Docker、Docker-Compose 和 Kubernetes 三者区别**
- 📦 **Docker 和 Docker-Compose 常见使用举例**
- 🐾 **我踩过的一些坑**
- 📚 **进一步学习资料推荐**

---
transition: slide-up
layout: image-right
image: images/container-what-is-container-1110x961.png
backgroundSize: contain
level: 2
---

### 📦 什么是容器？

* 将 **代码 + 依赖** 打包成标准化单元
* 在 **不同环境中快速且可靠运行**

<br>
<br>

### 🐳 Docker 容器镜像

* 轻量级、独立、可执行
* 包含运行应用所需的一切：
  * 代码
  * 运行时
  * 系统工具
  * 系统库
  * 配置

---
transition: slide-up
level: 2
title: 什么是容器?
---

<img src="./images/container-what-is-container-text.png" alt="What is container?" width="100%">


---
transition: slide-up
level: 2
---

# 什么是 Docker? 为什么使用 Docker?

* Docker 最初是 dotCloud 公司创始人 Solomon Hykes (opens new window)在法国期间发起的一个公司内部项目，它是基于 dotCloud 公司多年云服务技术的一次革新，并于 2013 年 3 月以 Apache 2.0 授权协议开源 (opens new window)，主要项目代码在 GitHub (opens new window)上进行维护。
* **Docker** 是一个开源的容器化平台，用于自动化应用的部署、扩展和管理
* **Docker 的优点**
  * **一致性**：在不同环境（开发、测试、生产）中运行相同的容器
  * **隔离性**：每个容器独立运行，互不干扰
  * **轻量级**：相比虚拟机，容器更轻量，启动更快
  * **便于维护**：将部署和运维的过程文本化，易于版本控制和信息的传递

---
layout: image-right
image: images/web-app.png
backgroundSize: contain
transition: slide-up
level: 2
---

<br>
<br>
<br>

# 常用 Web APP 组成

* 🎨 **前端：Vue**
* 🐍 **后端：Python Django**
* 🗄️ **数据库：MySQL**
* ⚡ **缓存：Redis**
* 🌐 **HTTP 服务：Nginx**

<style>
</style>


---
transition: slide-up
level: 2
---

# 手工部署应用的痛点: 步骤复杂

<v-clicks>

- **Step 1**：安装 Node.js
- **Step 2**：安装 npm 包
- **Step 3**：安装 Python 环境
- **Step 4**：创建 Python 虚拟环境, 安装依赖
- **Step 5**：安装 nginx, 配置 nginx
- **Step 6**：安装 MySQL, 配置 MySQL
- **Step 7**：安装 Redis, 配置 Redis
- **Step 8**：环境变量、启动脚本

</v-clicks>

---
transition: slide-up
level: 2
---

# 手工部署应用的痛点

- 需要多套环境部署
- 环境差异

<v-clicks>

- **开发环境**
- **测试环境**
- **生产环境**

</v-clicks>

---
layout: two-cols
transition: slide-up
level: 2
---

# Docker 部署

### 单个进程应用 Docker 部署

- **Step 1**：编写 Dockerfile
- **Step 2**：构建镜像
- **Step 3**：运行容器

::right::
<br>
<br>

### 使用 Docker-compose 部署

- **Step 1**：编写 Dockerfile
- **Step 2**：编写 docker-compose.yml
- **Step 3**：运行 `docker-compose up -d`

---
transition: slide-up
level: 2
---

# Docker 和虚拟机的区别

<img src="./images/virtualization-vs-containers.png" alt="Docker vs VM" width="100%">

---
transition: slide-up
level: 2
---

# Docker 和虚拟机的区别

| 特性       | Docker 容器 | 虚拟机     |
|------------|-------------|------------|
| 启动速度   | 快          | 慢         |
| 资源占用   | 低          | 高         |
| 系统依赖   | 共享宿主机内核 | 完全独立 |
| 运行环境   | 轻量级      | 重量级     |


---
transition: slide-up
level: 2
---

# Docker 不是唯一的容器技术

- **Podman**：无守护进程的容器引擎
- **LXC/LXD**：Linux 容器，提供更接近虚拟
