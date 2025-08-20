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
- ⚙️ **Docker 的实现原理**
- 🧩 **Docker 的核心概念**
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
transition: slide-left
level: 2
---

# Docker 不是唯一的容器技术

- **Podman**：无守护进程的容器引擎
- **LXC/LXD**：Linux 容器，提供更接近虚拟

---
transition: slide-up
---

# ⚙️ **Docker 的实现原理**

- namespace
- cgroup
- union filesystem

---
transition: slide-up
level: 2
---

# namespace 简介

* Linux 内核提供的隔离机制
* 每个容器有独立的 namespace
* 主要类型：
  * **PID**：进程隔离
  * **Network**：网络隔离
  * **Mount**：文件系统隔离
  * **IPC**：进程间通信隔离
  * **UTS**：主机名隔离
  * **User**：用户隔离

---
transition: slide-up
level: 2
---

# cgroup 简介

* Linux 内核提供的资源限制机制
* 控制容器使用的 CPU、内存、磁盘等资源
* 主要功能：
  * **限制资源使用**：如 CPU、内存、磁盘 I/O、网络带宽
  * **监控资源使用**：实时监控容器资源使用情况


---
transition: slide-up
level: 2
---

# union filesystem 简介

* Linux 内核提供的文件系统合并机制
* 将多个文件系统层联合挂载到单一视图
* 写时复制(Copy-on-Write)机制
* 镜像分层，共享基础层，节省空间
* Overlay2, AUFS, Device Mapper

<img src="./images/overlay_constructs.webp" alt="Union Filesystem" width="100%">


---
transition: slide-left
level: 2
---

# namespace、cgroup 和 union filesystem 简单 demo


---
transition: slide-up
level: 2
---

# 🧩 **Docker 的核心概念**

- **镜像（Image）**：只读模板，包含应用和依赖
- **容器（Container）**：镜像的运行实例，隔离的进程环境
- **仓库（Registry）**：存储和分发镜像的地方（如 Docker Hub）

---
transition: slide-up
level: 2
---

# **镜像（Image）**：只读模板，包含应用和依赖

---
transition: slide-up
level: 2
---

# **容器（Container）**：镜像的运行实例，隔离的进程环境


---
transition: slide-up
level: 2
---

# **仓库（Registry）**：存储和分发镜像的地方（如 Docker Hub）

---
transition: slide-up
level: 2
---

# 🗂️ **Docker、Docker-Compose 和 Kubernetes 三者区别**

- Docker：单机容器管理
- Docker-Compose：多容器应用编排
- Kubernetes：集群容器编排

---
transition: slide-left
level: 2
---

# 📦 **Docker 和 Docker-Compose 常见使用举例**

---
transition: slide-left
---

# 🐾 **我踩过的一些坑**

* **下载镜像**: 镜像源不可用, 拉不到镜像。需要有科学上网环境或者配置国内镜像加速站
* **默认路径**: 默认路径 `/var/lib/docker` 占用空间大，需要定期清理, 手动指定路径, 防止系统盘满了
* **镜像版本**：确保使用的镜像版本与生产环境一致，避免因版本差异导致的问题。
* **镜像大小**：尽量使用小体积的基础镜像（如 Alpine），减少不必要的依赖。常见的镜像后缀:
  * `-slim`：精简版, 体积小
  * `-alpine`：基于 Alpine Linux, 体积小
  * `-buster`：基于 Debian Buster, 稳定版
* **数据持久化**：使用卷（Volumes）来持久化数据，避免数据丢失。


---
transition: slide-left
---

# 📚 **进一步学习资料推荐**

- [Docker 官方文档](https://docs.docker.com/)
- [Docker Compose 官方文档](https://docs.docker.com/compose/)
- [roadmap.sh - docker](https://roadmap.sh/docker)
- [Docker 官方文档 - 最佳实践](https://docs.docker.com/build/building/best-practices/)
