# K8s

## ====21= Demon Set===========

### 这个 Pod 有如下三个特征：
1. 这个 Pod 运行在 Kubernetes 集群里的每一个节点（Node）上；
2. 每个节点上只有一个这样的 Pod 实例；
3. 当有新的节点加入 Kubernetes 集群后，该 Pod 会自动地在新节点上被创建出来；而当
   旧节点被删除后，它上面的 Pod 也相应地会被回收掉。
### 使用好处
1. 各种网络插件的 Agent 组件，都必须运行在每一个节点上，用来处理这个节点上的容器
   网络；
2. 各种存储插件的 Agent 组件，也必须运行在每一个节点上，用来在这个节点上挂载远程
   存储目录，操作容器的 Volume 目录；
3. 各种监控组件和日志组件，也必须运行在每一个节点上，负责这个节点上的监控信息和
   日志搜集。

## 日志保存在宿主机
3.需要注意的是，Docker 容器里应用的日志，默认会保存在宿主机的
/var/lib/docker/containers/{{. 容器 ID}}/{{. 容器 ID}}-json.log 文件里，所以这个目录正
是 fluentd 的搜集目标。


# P50=============
Kubernetes 容器日志方案的第二种，就是对这种特殊情况的一个处理，即：当容
器的日志只能输出到某些文件里的时候，我们可以通过一个 sidecar 容器把这些日志文件
重新输出到 sidecar 的 stdout 和 stderr 上，这样就能够继续使用第一种方案了。

# Links
万字长文，带你搞懂 Kubernetes 网络模型  
https://www.cnblogs.com/lvzhenjiang/articles/16573968.html  

cgroups/ cpu
https://blog.csdn.net/qq_34556414/article/details/120654931

# debug 
好工具在开源git: netshoot  
k debug pod-name -it --image=nicolaka/netshoot --share-processes=true --target=containerName -- bash
================