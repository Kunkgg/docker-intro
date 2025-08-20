👌 那我帮你写一个 **最小可执行 Demo 脚本**，演示 Docker 没出现之前，工程师们是如何“手搓容器”的。整个过程控制在 **5 分钟** 内跑完，每一步都能看到直观的效果。

---

# 🐧 手搓容器 Demo 脚本

> ⚠️ 说明：以下命令在 Linux 环境（Ubuntu/Debian/CentOS 等）中执行，需要 `sudo` 权限。
> 目标效果：让新人直观感受到 **namespace + cgroup + rootfs** 是如何组合出一个“容器”的。

---

### Step 0. 环境准备

```bash
# 确认有 unshare / ip 命令
which unshare ip
```

---

### Step 1. 进程隔离 (PID namespace)

```bash
# 启动一个隔离的 shell，使用新的 PID 空间
sudo unshare --fork --pid --mount-proc bash
```

在新 shell 中执行：

```bash
ps aux
```

👉 你会发现这里只能看到自己的 bash + ps，宿主机上数百个进程“消失了”。

（退出用 `exit`）

---

### Step 2. 网络隔离 (NET namespace)

```bash
# 创建一个新的网络命名空间
sudo ip netns add testns

# 在这个命名空间里运行 bash
sudo ip netns exec testns bash
```

在里面执行：

```bash
ip addr
```

👉 你会发现这里只有 **lo 回环接口**，宿主机的 `eth0`、`wlan0` 不见了。

（退出用 `exit`，最后清理 `sudo ip netns del testns`）

---

### Step 3. 文件系统隔离 (chroot)

先准备一个最小 rootfs（这里直接用 busybox，最简单）：

```bash
sudo apt-get update && sudo apt-get install -y busybox-static
sudo mkdir -p /opt/myroot/bin
sudo cp /bin/busybox /opt/myroot/bin
cd /opt/myroot/bin
for cmd in sh ls echo ps; do sudo ln -s busybox $cmd; done
```

进入隔离的 rootfs：

```bash
sudo chroot /opt/myroot /bin/sh
```

在里面执行：

```bash
ls /
```

👉 你会发现 `/` 下几乎是空的，只包含我们准备的 `bin/`。

（退出用 `exit`）

---

### Step 4. 资源限制 (cgroup)

创建一个 cgroup，并限制内存为 50MB：

```bash
sudo mkdir -p /sys/fs/cgroup/mydemo
echo 50M | sudo tee /sys/fs/cgroup/mydemo/memory.max
```

新开一个终端，运行一个消耗内存的程序：

```bash
# 启动一个新 shell
bash

# 获取自己的 PID
echo $$

# 把这个进程放入 cgroup
echo <上一步的PID> | sudo tee /sys/fs/cgroup/mydemo/cgroup.procs
```

在这个 shell 里尝试：

```bash
python3 -c "a = 'x'*100*1024*1024"
```

👉 会直接报错（Killed），因为超出了 50MB 限制。

---

### Step 5. 总结

你可以在培训时说：

* **Step1** → 进程看不到宿主机（namespace: PID）
* **Step2** → 网络和宿主机隔离（namespace: NET）
* **Step3** → 文件系统隔离（chroot/rootfs）
* **Step4** → 资源受限（cgroup）
* **拼在一起 = 容器**
* **Docker 的价值**：就是把这些复杂的底层操作封装成一个简单的命令 → `docker run nginx` 🎉

---

📌 这个脚本你可以逐步演示，不用每个都深讲，效果就是让大家直观理解 **“Docker 没有发明新技术，而是把 Linux 内核特性打包成了容器”**。

---

要不要我帮你把这个 Demo 脚本改成一个 **培训用的可视化讲义（分 slide 的 PPT 大纲）**，让每一步都有“命令 + 预期效果 + 原理解读”？这样你现场操作 + PPT 同步展示，效果更震撼。
