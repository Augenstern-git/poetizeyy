/*
 Navicat Premium Dump SQL

 Source Server         : 阿里云数据库
 Source Server Type    : MySQL
 Source Server Version : 50740 (5.7.40-log)
 Source Host           : 120.27.134.71:3306
 Source Schema         : poetize

 Target Server Type    : MySQL
 Target Server Version : 50740 (5.7.40-log)
 File Encoding         : 65001

 Date: 23/12/2025 17:08:55
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for article
-- ----------------------------
DROP TABLE IF EXISTS `article`;
CREATE TABLE `article`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `sort_id` int(11) NOT NULL COMMENT '分类ID',
  `label_id` int(11) NOT NULL COMMENT '标签ID',
  `article_cover` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '封面',
  `article_title` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '博文标题',
  `article_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '博文内容',
  `video_url` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '视频链接',
  `view_count` int(11) NOT NULL DEFAULT 0 COMMENT '浏览量',
  `like_count` int(11) NOT NULL DEFAULT 0 COMMENT '点赞数',
  `view_type` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'public' COMMENT '访问类型',
  `view_value` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '访问条件',
  `tips` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '提示',
  `recommend_status` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否推荐[0:否，1:是]',
  `comment_status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用评论[0:否，1:是]',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最终修改时间',
  `update_by` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '最终修改人',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否启用[0:未删除，1:已删除]',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of article
-- ----------------------------
INSERT INTO `article` VALUES (1, 1, 1, 4, 'https://img2.baidu.com/it/u=561871753,3829483094&fm=253&app=120&f=JPEG?w=1422&h=800', '啊啊啊', '测试内容\n![测试图片](http://www.zahl.com.cn/img/bg.a33c02cd.jpg)\n好看就行', NULL, 14, 1, 'public', NULL, NULL, 0, 1, '2025-12-03 13:08:38', '2025-12-17 14:09:21', 'Sara', 1);
INSERT INTO `article` VALUES (2, 1, 1, 2, 'https://img2.baidu.com/it/u=4065621012,3125780725&fm=253&fmt=auto&app=138&f=JPEG?w=889&h=500', '绩溪服务器', '一、服务器清单\nip	名称	描述\n172.16.201.11	jx-master01	k8s主节点\n172.16.201.12	jx-master02	k8s主节点\n172.16.201.13	jx-master03	k8s主节点\n172.16.201.14	jx-worker01	k8s从节点\n172.16.201.15	jx-worker02	k8s从节点\n172.16.201.16	jx-worker03	k8s从节点\n172.16.201.17	jx-worker04	k8s从节点\n172.16.201.18	jx-worker05	k8s从节点\n172.16.201.19	jx-worker06	k8s从节点\n172.16.201.20	jx-worker07	k8s从节点\n172.16.201.21	jx-worker08	k8s从节点\n172.16.201.22	jx-db01	polardb核心库（从)\n172.16.201.23	jx-db02	polardb核心库（主）\n172.16.201.24	jx-db03	polardb（未启用）\n172.16.201.25	jx-doris01	doris（主)\n172.16.201.26	jx-doris02	doris（从）\n172.16.201.30	jx-doris03	doris（从）\n172.16.201.28	jx-frontdb01	polardb前置库\n172.16.201.29	jx-frontdb02	polardb前置库\n\n	\n	\n	\n	\n  \n  \n \n	\n	\n	\n	\n	\n	\n	\n	\n	\n	\n	\n	\n	\n\n', NULL, 19, 1, 'public', NULL, NULL, 1, 1, '2025-12-03 14:33:07', '2025-12-17 14:09:12', 'Sara', 1);
INSERT INTO `article` VALUES (3, 1, 1, 1, 'https://img1.baidu.com/it/u=128403948,1317708046&fm=253&app=138&f=JPEG?w=889&h=500', 'Harbor镜像仓库（自建ca版）', '一、Harbor 简介\nHarbor是VMware公司开源的企业级Docker Registry项目，基于Docker开源的Registry构建，提供图形管理UI、基于角色的访问控制、AD/LDAP集成、审计日志等企业级功能，原生支持中文。其所有组件以Docker容器形式构建，通过docker-compose部署，部署模板位于harbor/docker-compose.yml。\n\n二、Harbor 部署\n2.1 环境说明\n服务器类型	IP地址	所需软件\nHarbor服务器	192.168.71.12	docker-ce、docker-compose、harbor-offline-installer-v2.14.0.tgz\n2.2 部署 Docker-Compose 服务\n# 上传Docker-Compose二进制文件到/usr/local/bin/\n# 赋予执行权限\n```\nchmod +x /usr/local/bin/docker-compose\n```\n\n# 验证版本\n`docker-compose -v`\n\n2.3 自建CA证书与Harbor配置\n1. 下载并解压Harbor安装包\nw`get https://github.com/goharbor/harbor/releases/download/v2.14.0/harbor-offline-installer-v2.14.0.tgz\ntar -xf harbor-offline-installer-v2.14.0.tgz\ncd harbor`\n# 加载Harbor镜像\n2. 自建CA证书\n# 创建证书工作目录\nmkdir -p certs/{ca,harbor-server,docker-client} \ncd /opt/harbor/certs/\n\n# 创建CA私钥\nopenssl genrsa -out ca/ca.key 4096\n\n# 生成CA根证书（设置域名范围）\nopenssl req -x509 -new -nodes -sha512 -days 3650 \\\n -subj \"/C=CN/ST=Beijing/L=Beijing/O=example/OU=Personal/CN=harbor.com\" \\\n -key ca/ca.key \\\n -out ca/ca.crt\n\n# 查看CA证书信息\nopenssl x509 -in ca/ca.crt -noout -text\n\n# 生成Harbor服务器私钥\nopenssl genrsa -out harbor-server/registry.harbor.com.key 4096\n\n# 生成服务器证书签名请求（CSR）\nopenssl req -sha512 -new \\\n    -subj \"/C=CN/ST=Beijing/L=Beijing/O=example/OU=Personal/CN=registry.harbor.com\" \\\n    -key harbor-server/registry.harbor.com.key \\\n    -out harbor-server/registry.harbor.com.csr\n\n# 创建x509 v3扩展文件\ncat > harbor-server/v3.ext <<-EOF\nauthorityKeyIdentifier=keyid,issuer\nbasicConstraints=CA:FALSE\nkeyUsage = digitalSignature, nonRepudiation, keyEncipherment, dataEncipherment\nextendedKeyUsage = serverAuth\nsubjectAltName = @alt_names\n\n[alt_names]\nDNS.1=registry.harbor.com\nEOF\n\n# 基于CA签发服务器证书\nopenssl x509 -req -sha512 -days 3650 \\\n    -extfile harbor-server/v3.ext \\\n    -CA ca/ca.crt -CAkey ca/ca.key -CAcreateserial \\\n    -in harbor-server/registry.harbor.com.csr \\\n    -out harbor-server/registry.harbor.com.crt\n3. 修改Harbor配置文件\ncd /opt/harbor\nmv harbor.yml.tmpl harbor.yml\nvi harbor.yml\n修改以下配置项：\n# 服务器域名\nhostname: registry.harbor.com\n\n# HTTPS证书配置（注释HTTP相关配置）\nhttps:\n  port: 443\n  certificate: /opt/harbor/certs/harbor-server/registry.harbor.com.crt\n  private_key: /opt/harbor/certs/harbor-server/registry.harbor.com.key\n\n# 管理员初始密码\nharbor_admin_password: Harbor12345\n\n# 数据存储路径\ndata_volume: /opt/harbor/data\n\n2.4 启动Harbor并验证\n# 执行安装脚本\n./install.sh\n\n# 查看容器状态\ndocker-compose ps\n\n# 核心端口说明：80（HTTP）、443（HTTPS）、5000（Registry）\n# 浏览器访问Harbor UI\nhttps://registry.harbor.com/\n\n三、Harbor基础管理操作\n3.1 创建新项目\n1. 浏览器访问https://registry.harbor.com/，使用账号admin/Harbor12345登录；\n2. 点击「+项目」，输入项目名称（如prod），选择访问级别（公开/私有），点击确定；\n\n3.2 镜像上传与管理\n#如果需要使用需要再配置文件修改\nvi /etc/docker/daemon.json\n{\n    \"registry-mirrors\" : [\"https://docker.lms.run\"],\n    \"insecure-registries\" : [\"192.168.71.12\"]\n}\nsystemctl restart docker\ncd /opt/harbor\ndocker-compose stop\ndocker-compose start\n# 登录Harbor（推荐交互式登录）\ndocker login https://registry.harbor.com/\n\n# 拉取测试镜像\ndocker pull swr.cn-north-4.myhuaweicloud.com/ddn-k8s/docker.io/wangyanglinux/myapp:v1 \n\n# 镜像打标签（格式：仓库域名/项目名/镜像名:标签）\ndocker tag swr.cn-north-4.myhuaweicloud.com/ddn-k8s/docker.io/wangyanglinux/myapp:v1 registry.harbor.com/prod/nginx:v1\n\n# 上传镜像至Harbor\ndocker push registry.harbor.com/prod/nginx:v1\n上传完成后，刷新Harbor UI即可在prod项目中查看镜像信息。\n附：\nsudo tee /etc/docker/daemon.json <<-\'EOF\'\n{\n  \"registry-mirrors\": [\n    \"https://0c105db5188026850f80c001def654a0.mirror.swr.myhuaweicloud.com\",\n    \"https://5tqw56kt.mirror.aliyuncs.com\",\n    \"https://docker.1panel.live\",\n    \"http://mirrors.ustc.edu.cn/\",\n    \"http://mirror.azure.cn/\",\n    \"https://hub.rat.dev/\",\n    \"https://docker.ckyl.me/\",\n    \"https://docker.chenby.cn\",\n    \"https://docker.hpcloud.cloud\",\n    \"https://docker.m.daocloud.io\"\n],\n  \"insecure-registries\" : [\"192.168.71.12\"]\n}\nEOF\n\n四、常见问题解决\n4.1 非权威CA证书信任问题\nDocker默认不信任自建CA证书，需手动配置信任：\ncd /opt/harbor/certs/\nmkdir -p /etc/docker/certs.d/registry.harbor.com\ncp ca/ca.crt /etc/docker/certs.d/registry.harbor.com/\n\n# 重启Docker生效\nsystemctl restart docker\n\n#重启harbor镜像仓库\ncd /opt/harbor\ndocker-compose stop\ndocker-compose start\n\n五、Harbor数据迁移与重置\n5.1 移除Harbor容器（保留数据）\ncd /opt/harbor/\n# 停止并移除容器（保留数据卷）\ndocker-compose down -v\n\n# 打包镜像数据（持久化数据在/data/目录）\ntar zcvf harbor-registry-data.tar.gz /opt/harbor/data/registry/\n5.2 重新部署Harbor（清除全部数据）\ncd /opt/harbor/\n# 停止并移除容器\ndocker-compose down -v\n\n# 删除数据库和镜像数据\nrm -rf /opt/harbor/data/database\nrm -rf /opt/harbor/data/registry\n\n# 重新执行部署\n./install.sh', NULL, 23, 1, 'public', NULL, NULL, 1, 1, '2025-12-03 14:34:26', '2025-12-17 13:59:55', 'Sara', 1);
INSERT INTO `article` VALUES (4, 1, 4, 5, 'http://t7c9i1eq6.hd-bkt.clouddn.com/articleCover/Sara11766031953193251.jpg', '来仙居的一天', '转发未连通的核心原因：Nginx 配置中 proxy_pass 协议不匹配（后端 HTTPS → 代理配置成 HTTP），或配置未重载；\n修正配置（proxy_pass https://zyzlAPI1）+ 重载 Nginx 后，用后端真实接口测试，只要响应和直接访问后端一致，就说明转发连通；\n证书问题（未生效）仅影响 HTTPS 合法性校验，不影响转发本身（--insecure 已跳过）。\n`http://localhost/`\n```language\ncurl -v --insecure https://10.179.200.28:9021/oauth/v1/token\n\n#下面是测试实例\n# 1. 验证端口是否在监听SSL\necho \"Q\" | openssl s_client -connect 222.222.22.32:9021 -servername 222.222.22.32 2>&1 | grep \"SSL handshake\"\n\n# 2. 测试代理\ncurl -k -v \"https://222.222.22.32:9021/oauth/v1/token?grant_type=client_credentials&client_id=Z1%2BFJszHCqB5%2BMSQIJvy8ZDogENZ8UKsHnjLstLqG2nfpw%2Fw8n%2FJhWVxH1iBBUlD&client_secret=pXjuaetrLSHJkcBPevIrk2zlcX1EKQZgrh2U3Y5BlGYcVwSUALSCgmXHttF6yz6p\" \\\n-H \"Cookie: JSESSIONID=F4E208682D571AD0B8FC1B53F8C47903\" 2>&1 | head -100\n```\n\n结束了\n', NULL, 9, 1, 'public', NULL, NULL, 1, 1, '2025-12-18 12:26:01', '2025-12-18 12:26:01', NULL, 1);
INSERT INTO `article` VALUES (5, 1, 1, 1, 'http://t7c9i1eq6.hd-bkt.clouddn.com/articleCover/Sara11766108136065920.png', 'K8S项目搭建', '## 配置基础内容（三台节点）\n```bash\n# 1、修改主机名\nhostnamectl set-hostname k8s-master01\nhostnamectl set-hostname k8s-node01\nhostnamectl set-hostname k8s-node02\n\n# 2、三台机器添加host解析\ncat >> /etc/hosts << \"EOF\"\n192.168.71.12 k8s-master01\n192.168.71.13 k8s-node01\n192.168.71.14 k8s-node02\nEOF\n\n# 关闭selinux\nsed -i \'s#enforcing#disabled#g\' /etc/selinux/config\nsetenforce 0\n \n# 禁用防火墙，网络管理，邮箱\nsystemctl disable --now firewalld NetworkManager postfix\n \n# 关闭swap分区\nswapoff -a \n\n# 注释swap分区\ncp /etc/fstab /etc/fstab_bak\nsed -i \'/swap/d\' /etc/fstab\n\n \n# 密钥登录（主机点做）:为了让后续一些远程拷贝操作更方便\nssh-keygen\nssh-copy-id -i root@k8s-master01\nssh-copy-id -i root@k8s-node01\nssh-copy-id -i root@k8s-node02\n\n#增大文件打开数量（需要退出当前会话）\ncat > /etc/security/limits.d/k8s.conf <<\'EOF\'\n* soft nofile 65535\n* hard nofile 131070\nEOF\n \nulimit -Sn \nulimit -Hn\n配置模块自动加载（三台节点）\nmodprobe br_netfilter\nmodprobe ip_conntrack\ncat >>/etc/rc.sysinit<<EOF\n#!/bin/bash\nfor file in /etc/sysconfig/modules/*.modules ; do\n[ -x $file ] && $file\ndone\nEOF\necho \"modprobe br_netfilter\" >/etc/sysconfig/modules/br_netfilter.modules\necho \"modprobe ip_conntrack\" >/etc/sysconfig/modules/ip_conntrack.modules\nchmod 755 /etc/sysconfig/modules/br_netfilter.modules\nchmod 755 /etc/sysconfig/modules/ip_conntrack.modules\nlsmod | grep br_netfilter\n同步集群时间\n#配置在主节点\n# 1、安装\nyum -y install chrony\n```\n\n\n## 2、修改配置文件\n```bash\nmv /etc/chrony.conf /etc/chrony.conf.bak\ncat > /etc/chrony.conf << EOF\nserver ntp1.aliyun.com iburst minpoll 4 maxpoll 10\nserver ntp2.aliyun.com iburst minpoll 4 maxpoll 10\nserver ntp3.aliyun.com iburst minpoll 4 maxpoll 10\nserver ntp4.aliyun.com iburst minpoll 4 maxpoll 10\nserver ntp5.aliyun.com iburst minpoll 4 maxpoll 10\nserver ntp6.aliyun.com iburst minpoll 4 maxpoll 10\nserver ntp7.aliyun.com iburst minpoll 4 maxpoll 10\ndriftfile /var/lib/chrony/drift\nmakestep 10 3\nrtcsync\nallow 0.0.0.0/0\nlocal stratum 10\nkeyfile /etc/chrony.keys\nlogdir /var/log/chrony\nstratumweight 0.05\nnoclientlog\nlogchange 0.5\nEOF\n```\n\n\n## 3、启动chronyd服务\n```bash\nsystemctl restart chronyd.service # 最好重启，这样无论原来是否启动都可以重新加载配置\nsystemctl enable chronyd.service\nsystemctl status chronyd.service\n\n\n \n#配置在从节点\n# 1、安装chrony\nyum -y install chrony\n# 2、需改客户端配置文件\nmv /etc/chrony.conf /etc/chrony.conf.bak\ncat > /etc/chrony.conf << EOF\nserver 服务端的ip地址或可解析的主机名 iburst\ndriftfile /var/lib/chrony/drift\nmakestep 10 3\nrtcsync\nlocal stratum 10\nkeyfile /etc/chrony.key\nlogdir /var/log/chrony\nstratumweight 0.05\nnoclientlog\nlogchange 0.5\nEOF\n\n# 3、启动chronyd\nsystemctl restart chronyd.service\nsystemctl enable chronyd.service\nsystemctl status chronyd.service\n```\n\n \n## 4、验证\n```bash\nchronyc sources -v\n更新基础yum源（三台机器）\n# 1、清理\nrm -rf /etc/yum.repos.d/*\nyum remove epel-release -y\nrm -rf /var/cache/yum/x86_64/6/epel/\n \n# 2、安装阿里的base与epel源\ncurl -s -o /etc/yum.repos.d/CentOS-Base.repo https://mirrors.aliyun.com/repo/Centos-7.repo \ncurl -s -o /etc/yum.repos.d/epel.repo http://mirrors.aliyun.com/repo/epel-7.repo\nyum clean all yum makecache\n \n# 或者用华为的也行\n# curl -o /etc/yum.repos.d/CentOS-Base.repo https://repo.huaweicloud.com/repository/conf/CentOS-7-reg.repo \n# yum install -y https://repo.huaweicloud.com/epel/epel-release-latest-7.noarch.rpm\n```\n\n## 5、更新系统软件和安装常用软件\n```bash\n yum update -y --exclud=kernel*\n yum -y install expect wget jq psmisc vim net-tools telnet yum-utils device-mapper-persistent-data lvm2 git ntpdate chrony bind-utils rsync unzip git\n```\n\n## 更新内核（三台机器）\n```bash\nwget https://elrepo.org/linux/kernel/el7/x86_64/RPMS/kernel-lt-5.4.274-1.el7.elrepo.x86_64.rpm\nwget https://elrepo.org/linux/kernel/el7/x86_64/RPMS/kernel-lt-devel-5.4.274-1.el7.elrepo.x86_64.rpm\n \nfor i in n1 n2 m1 ; do scp kernel-lt-* $i:/opt; done\n \n \n补充：如果下载的慢就从网盘里拿吧\n链接：https://pan.baidu.com/s/1gVyeBQsJPZjc336E8zGjyQ \n提取码：Egon\n\n #安装\nyum localinstall -y /opt/kernel-lt*\n \n#调到默认启动\ngrub2-set-default 0 && grub2-mkconfig -o /etc/grub2.cfg \n \n#查看当前默认启动的内核\ngrubby --default-kernel\n \n#重启系统\nreboot\n```\n\n## 安装IPVS（三台机器）\n```bash\n# 1、安装ipvsadm等相关工具\nyum -y install ipvsadm ipset sysstat conntrack libseccomp \n \n# 2、配置加载\ncat > /etc/sysconfig/modules/ipvs.modules <<\"EOF\" \n#!/bin/bash \nipvs_modules=\"ip_vs ip_vs_lc ip_vs_wlc ip_vs_rr ip_vs_wrr ip_vs_lblc ip_vs_lblcr ip_vs_dh ip_vs_sh ip_vs_fo ip_vs_nq ip_vs_sed ip_vs_ftp nf_conntrack\" \n \nfor kernel_module in ${ipvs_modules}; \ndo \n	/sbin/modinfo -F filename ${kernel_module} > /dev/null 2>&1 \n	if [ $? -eq 0 ]; then \n		/sbin/modprobe ${kernel_module} \n	fi \ndone \nEOF\n \nchmod 755 /etc/sysconfig/modules/ipvs.modules && bash /etc/sysconfig/modules/ipvs.modules && lsmod | grep ip_vs\n```\n\n\n## 修改内核参数\n```bash\ncat > /etc/sysctl.d/k8s.conf << EOF\nnet.ipv4.ip_forward = 1\nnet.bridge.bridge-nf-call-iptables = 1\nnet.bridge.bridge-nf-call-ip6tables = 1\nfs.may_detach_mounts = 1\nvm.overcommit_memory=1\nvm.panic_on_oom=0\nfs.inotify.max_user_watches=89100\nfs.file-max=52706963\nfs.nr_open=52706963\nnet.ipv4.tcp_keepalive_time = 600\nnet.ipv4.tcp.keepaliv.probes = 3\nnet.ipv4.tcp_keepalive_intvl = 15\nnet.ipv4.tcp.max_tw_buckets = 36000\nnet.ipv4.tcp_tw_reuse = 1\nnet.ipv4.tcp.max_orphans = 327680\nnet.ipv4.tcp_orphan_retries = 3\nnet.ipv4.tcp_syncookies = 1\nnet.ipv4.tcp_max_syn_backlog = 16384\nnet.ipv4.ip_conntrack_max = 65536\nnet.ipv4.tcp_max_syn_backlog = 16384\nnet.ipv4.top_timestamps = 0\nnet.core.somaxconn = 16384\nEOF\n \n# 立即生效\nsysctl --system\n```\n\n## 安装containerd\n```bash\nrpm -e libseccomp-2.3.1-4.el7.x86_64 --nodeps\nwget http://rpmfind.net/linux/centos/8-stream/BaseOS/x86_64/os/Packages/libseccomp-2.5.1-1.el8.x86_64.rpm\nwget https://mirrors.aliyun.com/centos/8/BaseOS/x86_64/os/Packages/libseccomp-2.5.1-1.el8.x86_64.rpm\nrpm -ivh libseccomp-2.5.1-1.el8.x86_64.rpm\nrpm -qa|grep libseccomp\n\n\n# 1、卸载之前的Docker相关组件\nyum remove docker docker-ce containerd docker-common docker-selinux docker-engine -y\n\n# 2、准备Docker CE的repo源\ncd /etc/yum.repos.d/\nwget http://mirrors.aliyun.com/docker-ce/linux/centos/docker-ce.repo\n\n# 3、安装containerd相关包\nyum install containerd* -y\n\n\n# 4、配置containerd的基础目录和默认配置\nmkdir -pv /etc/containerd\ncontainerd config default > /etc/containerd/config.toml\n\n# 5、替换默认pause镜像地址（国内环境关键步骤，避免镜像拉取失败）\n#	要让sandbox_image = registry.aliyuncs.com/google_containers/pause:3.6\ngrep sandbox_image /etc/containerd/config.toml\nsed -i \'s/registry.k8s.io/registry.cn-hangzhou.aliyuncs.com\\/google_containers/\' /etc/containerd/config.toml\ngrep sandbox_image /etc/containerd/config.toml\n\n# 6、配置systemd作为容器的cgroup driver\ngrep SystemdCgroup /etc/containerd/config.toml\nsed -i \'s/SystemdCgroup = false/SystemdCgroup = true/\' /etc/containerd/config.toml\ngrep SystemdCgroup /etc/containerd/config.toml\n\n# 7、配置镜像加速器（解决后续cni网络插件镜像拉取问题）\nsed -i \'s/config_path = .*/config_path = \"\\/etc\\/containerd\\/certs.d\"/g\' /etc/containerd/config.toml\n\n#8、配置国内镜像\nmkdir -p /etc/containerd/certs.d/docker.io\ncat > /etc/containerd/certs.d/docker.io/hosts.toml << EOF\nserver = \"https://docker.io\"\n[host.\"https://dockerproxy.com\"]\ncapabilities = [\"pull\", \"resolve\"]\n\n[host.\"https://docker.m.daocloud.io\"]\ncapabilities = [\"pull\", \"resolve\"]\n\n[host.\"https://reg-mirror.qiniu.com\"]\ncapabilities = [\"pull\", \"resolve\"]\n\n[host.\"https://registry.docker-cn.com\"]\ncapabilities = [\"pull\", \"resolve\"]\n\n[host.\"http://hub-mirror.c.163.com\"]\ncapabilities = [\"pull\", \"resolve\"]\nEOF\n\n\n# 9、配置containerd开机自启动\nsystemctl daemon-reload && systemctl restart containerd\nsystemctl enable --now containerd\nsystemctl status containerd\n\n#查看containerd的版本\nctr version\n```\n\n## 安装k8s\n```bash\ncat > /etc/yum.repos.d/kubernetes.repo << \"EOF\"\n[kubernetes]\nname=Kubernetes\nbaseurl=https://mirrors.aliyun.com/kubernetes-new/core/stable/v1.30/rpm/\nenabled=1\ngpgcheck=1\ngpgkey=https://mirrors.aliyun.com/kubernetes-new/core/stable/v1.30/rpm/repodata/repomd.xml.key\nEOF\n\nyum install -y kubelet-1.30* kubeadm-1.30* kubectl-1.30*\nsystemctl enable kubelet && systemctl start kubelet && systemctl status kubelet\n```\n## 主节点操作（node不执行）\n```bash\nkubeadm config images list\nkubeadm config print init-defaults > kubeadm.yaml\nvi kubeadm.yaml\n\n修改如下:\napiVersion: kubeadm.k8s.io/v1beta3\nbootstrapTokens:\n- groups:\n  - system:bootstrappers:kubeadm:default-node-token\n  token: abcdef.0123456789abcdef\n  ttl: 24h0m0s\n  usages:\n  - signing\n  - authentication\nkind: InitConfiguration\nlocalAPIEndpoint:\n  advertiseAddress: 192.168.71.12   #修改自己的ip\n  bindPort: 6443\nnodeRegistration:\n  criSocket: unix:///var/run/containerd/containerd.sock\n  imagePullPolicy: IfNotPresent\n  name: k8s-master01\n  taints: null\n---\napiServer:\n  timeoutForControlPlane: 4m0s\napiVersion: kubeadm.k8s.io/v1beta3\ncertificatesDir: /etc/kubernetes/pki\nclusterName: kubernetes\ncontrollerManager: {}\ndns: {}\netcd:\n  local:\n    dataDir: /var/lib/etcd\nimageRepository: registry.cn-hangzhou.aliyuncs.com/google_containers\nkind: ClusterConfiguration\nkubernetesVersion: 1.30.14   #修改安装时候的版本\nnetworking:\n  dnsDomain: cluster.local\n  serviceSubnet: 10.96.0.0/12\n  podSubnet: 10.244.0.0/16   #新增内容\nscheduler: {}\n\n#以下是新增内容\n---\napiVersion: kubeproxy.config.k8s.io/v1alpha1\nkind: KubeProxyConfiguration\nmode: ipvs\n---\napiVersion: kubelet.config.k8s.io/v1beta1\nkind: KubeletConfiguration\ncgroupDriver: systemd\n\n\n#部署（部署成功会生成token和.kube命令）\nkubeadm init --config=kubeadm.yaml --ignore-preflight-errors=SystemVerification --ignore-preflight-errors=Swap\n```\n## 从节点操作\n```bash\n加入master（由生成的复制到从节点）\nkubeadm join 192.168.71.12:6443 --token abcdef.0123456789abcdef         --discovery-token-ca-cert-hash sha256:1ba7d73f10150331dba8315602972bf78dade63634fcae5c149d19bc26dabfa5 \n```\n\n## 查看加入情况\n```bash\nkubectl get nodes\nkubectl get pods -A\n```\n\n## 部署网络插件（主节点执行）\n```bash\n wget https://github.com/flannel-io/flannel/releases/latest/download/kube-flannel.yml\n \n[root@master01 flannel]# vim kube-flannel.yml \n \napiVersion: v1\ndata:\n  ...\n  net-conf.json: |\n    {\n      \"Network\": \"10.244.0.0/16\", # 与--pod-network-cidr保持一致\n      \"Backend\": {\n        \"Type\": \"vxlan\"\n      }\n    }\n\n\n    [root@k8s-master-01 ~]# cat kube-flannel.yml \napiVersion: v1\nkind: Namespace\nmetadata:\n  labels:\n    k8s-app: flannel\n    pod-security.kubernetes.io/enforce: privileged\n  name: kube-flannel\n---\napiVersion: v1\nkind: ServiceAccount\nmetadata:\n  labels:\n    k8s-app: flannel\n  name: flannel\n  namespace: kube-flannel\n---\napiVersion: rbac.authorization.k8s.io/v1\nkind: ClusterRole\nmetadata:\n  labels:\n    k8s-app: flannel\n  name: flannel\nrules:\n- apiGroups:\n  - \"\"\n  resources:\n  - pods\n  verbs:\n  - get\n- apiGroups:\n  - \"\"\n  resources:\n  - nodes\n  verbs:\n  - get\n  - list\n  - watch\n- apiGroups:\n  - \"\"\n  resources:\n  - nodes/status\n  verbs:\n  - patch\n- apiGroups:\n  - networking.k8s.io\n  resources:\n  - clustercidrs\n  verbs:\n  - list\n  - watch\n---\napiVersion: rbac.authorization.k8s.io/v1\nkind: ClusterRoleBinding\nmetadata:\n  labels:\n    k8s-app: flannel\n  name: flannel\nroleRef:\n  apiGroup: rbac.authorization.k8s.io\n  kind: ClusterRole\n  name: flannel\nsubjects:\n- kind: ServiceAccount\n  name: flannel\n  namespace: kube-flannel\n---\napiVersion: v1\ndata:\n  cni-conf.json: |\n    {\n      \"name\": \"cbr0\",\n      \"cniVersion\": \"0.3.1\",\n      \"plugins\": [\n        {\n          \"type\": \"flannel\",\n          \"delegate\": {\n            \"hairpinMode\": true,\n            \"isDefaultGateway\": true\n          }\n        },\n        {\n          \"type\": \"portmap\",\n          \"capabilities\": {\n            \"portMappings\": true\n          }\n        }\n      ]\n    }\n   net-conf.json: |\n    {\n      \"Network\": \"10.244.0.0/16\",\n      \"Backend\": {\n        \"Type\": \"vxlan\"\n      }\n    }\n kind: ConfigMap\nmetadata:\n  labels:\n    app: flannel\n    k8s-app: flannel\n    tier: node\n  name: kube-flannel-cfg\n  namespace: kube-flannel\n---\napiVersion: apps/v1\nkind: DaemonSet\nmetadata:\n  labels:\n    app: flannel\n    k8s-app: flannel\n    tier: node\n  name: kube-flannel-ds\n  namespace: kube-flannel\nspec:\n  selector:\n    matchLabels:\n      app: flannel\n      k8s-app: flannel\n  template:\n    metadata:\n      labels:\n        app: flannel\n        k8s-app: flannel\n        tier: node\n    spec:\n      affinity:\n        nodeAffinity:\n          requiredDuringSchedulingIgnoredDuringExecution:\n            nodeSelectorTerms:\n            - matchExpressions:\n              - key: kubernetes.io/os\n                operator: In\n                values:\n                - linux\n      containers:\n      - args:\n        - --ip-masq\n        - --kube-subnet-mgr\n        command:\n        - /opt/bin/flanneld\n        env:\n        - name: POD_NAME\n          valueFrom:\n            fieldRef:\n              fieldPath: metadata.name\n        - name: POD_NAMESPACE\n          valueFrom:\n            fieldRef:\n              fieldPath: metadata.namespace\n        - name: EVENT_QUEUE_DEPTH\n          value: \"5000\"\n        image: docker.io/flannel/flannel:v0.25.1\n        name: kube-flannel\n        resources:\n          requests:\n            cpu: 100m\n            memory: 50Mi\n        securityContext:\n          capabilities:\n            add:\n            - NET_ADMIN\n            - NET_RAW\n          privileged: false\n        volumeMounts:\n        - mountPath: /run/flannel\n          name: run\n        - mountPath: /etc/kube-flannel/\n          name: flannel-cfg\n        - mountPath: /run/xtables.lock\n          name: xtables-lock\n      hostNetwork: true\n      initContainers:\n      - args:\n        - -f\n        - /flannel\n        - /opt/cni/bin/flannel\n        command:\n        - cp\n        image: docker.io/flannel/flannel-cni-plugin:v1.4.0-flannel1\n        name: install-cni-plugin\n        volumeMounts:\n        - mountPath: /opt/cni/bin\n          name: cni-plugin\n      - args:\n        - -f\n        - /etc/kube-flannel/cni-conf.json\n        - /etc/cni/net.d/10-flannel.conflist\n        command:\n        - cp\n        image: docker.io/flannel/flannel:v0.25.1\n        name: install-cni\n        volumeMounts:\n        - mountPath: /etc/cni/net.d\n          name: cni\n        - mountPath: /etc/kube-flannel/\n          name: flannel-cfg\n      priorityClassName: system-node-critical\n      serviceAccountName: flannel\n      tolerations:\n      - effect: NoSchedule\n        operator: Exists\n      volumes:\n      - hostPath:\n          path: /run/flannel\n        name: run\n      - hostPath:\n          path: /opt/cni/bin\n        name: cni-plugin\n      - hostPath:\n          path: /etc/cni/net.d\n        name: cni\n      - configMap:\n          name: kube-flannel-cfg\n        name: flannel-cfg\n      - hostPath:\n          path: /run/xtables.lock\n          type: FileOrCreate\n        name: xtables-lock\n\n\n\n\nkubectl -n kube-flannel get pods\nkubectl -n kube-flannel get pods -w\n# 全部ready\nkubectl get nodes\n# 两个coredns的pod也都ready\nkubectl -n kube-system get pods \n```\n\n \n## 部署kubectl命令提示\n```bash\nyum install bash-completion* -y\n \nkubectl completion bash > ~/.kube/completion.bash.inc\necho \"source \'$HOME/.kube/completion.bash.inc\'\" >> $HOME/.bash_profile\nsource $HOME/.bash_profile\n```\n\n## 铲掉K8S环境重新部署\n```bash\n# ==============================》铲掉\n# 在master节点上\nkubeadm reset -f\n \n \n# 在所有节点包括master节点在内上执行如下命令\ncd /tmp # 有时候在当前目录下可能与要卸载的包重名的而导致卸载报错，可以切个目录\nrm -rf ~/.kube/\nrm -rf /etc/kubernetes/\nrm -rf /etc/cni\nrm -rf /opt/cni\nrm -rf /var/lib/etcd\nrm -rf /var/etcd\n \n \nrm -rf /run/flannel\nrm -rf /opt/cni\nrm -rf /etc/cni/net.d\nrm -rf /run/xtables.lock\n \n \nsystemctl stop kubelet\nyum remove kube* -y\n \nfor i in `df |grep kubelet |awk \'{print $NF}\'`;do umount -l $i ;done # 先卸载所有kubelet挂载否则下条命令无法删除\nrm -rf /var/lib/kubelet\nrm -rf /etc/systemd/system/kubelet.service.d\nrm -rf /etc/systemd/system/kubelet.service\nrm -rf /usr/bin/kube*\n \niptables -F\n \nreboot # 重新启动，从头再来\n \n \n \n \n# ==============================》然后重新部署\n# 第一步：在所有节点执行\nyum install -y kubelet-1.30* kubeadm-1.30* kubectl-1.30*\nsystemctl enable kubelet && systemctl start kubelet && systemctl status kubelet\n \n \n \n# 第二步：只在master节点上执行\n \n[root@k8s-master-01 ~]# kubeadm init --config=kubeadm.yaml --ignore-preflight-errors=SystemVerification --ignore-preflight-errors=Swap\n \n \n# 第三步：部署网络插件\nkubectl  apply -f kube-flannel.yml \n```\n ', NULL, 13, 1, 'public', NULL, NULL, 1, 1, '2025-12-19 09:35:39', '2025-12-19 09:35:39', NULL, 0);
INSERT INTO `article` VALUES (6, 1, 5, 6, 'https://assets.papegames.com/resources/cdn/20251121/ed61c4660f814911.mp4?x-oss-process=video/snapshot,t_0,f_jpg', '文章测试', '# 欢迎来到博客测试平台\n以下是示例文章：\n\n🔥暖妈集合！刷到就是欧气预警！《无限暖暖》2.0版本福利炸场，这波冒险绝对不能错过✨\n\n【核心亮点暴击】不用肝到秃头/不用氪到心疼！《无限暖暖》直接把诚意拉满——UE5打造的奇迹大陆任你探索，飞行、潜行多种服装能力解锁惊喜，参与「直面！野性狂潮」活动轻松拿下三星套装【海风的召唤】，钻石、启示水晶等奖励拿到手软！搭配对决+开放冒险，和暖暖&大喵一起解锁时尚与奇遇的双重快乐～\n![niki](https://webstatic.papegames.com/5af052bffce5c899/images/bg/7tU57I6x1Wz93baW.png)\n\n📣重点划重点！本次2.0版本新增「野性狂潮」开放地图，落日沙漠、绿洲秘境藏满彩蛋，穿搭对应主题服装还能触发专属剧情CG！现在登录即领新手福利包，连续7天签到解锁限定发型【沙丘掠影】，邀请好友组队冒险还能额外瓜分10万钻石池！\n', 'https://assets.papegames.com/resources/cdn/20251126/36790859a4134bbd.0%E7%89%88%E6%9C%ACpv%E6%B7%B7%E5%89%AA2.mp4', 13, 0, 'public', NULL, NULL, 1, 1, '2025-12-19 15:26:38', '2025-12-19 15:26:38', NULL, 0);
INSERT INTO `article` VALUES (7, 1, 5, 7, ' https://webstatic.papegames.com/5af052bffce5c899/images/bg/7tU57I6x1Wz93baW.png', '登录文档测试', '# 欢迎来到NIKKI的世界\n亮眼微博宣传文案\n\n💖暖妈狂喜！《无限暖暖》新赛季「星梦漫游」甜度超标，时尚与冒险的双重狂欢来袭～\n\n谁能拒绝在UE5打造的梦幻大陆自由穿梭啊！解锁悬浮穿搭就能漫步云端，触发隐藏剧情还能get专属定制服装！新赛季限定五星套装【星落织梦】美到窒息，裙摆流转星光特效，拍照出片率100%！\n\n🎁新人专属福利加码：登录即领30连抽+限定头饰【星云发带】，连续签到7天直接抱走全套新手时装！参与跨服搭配赛，赢取钻石大奖和实体周边（暖暖主题手账本+徽章套装）～\n![nikki](https://webstatic.papegames.com/5af052bffce5c899/images/bg/AOiXfHnMrtt4ydts.jpg)\n快来和暖暖一起解锁星梦旅程！👇评论区晒出你的本命暖暖套装，抽5位欧气选手送150钻石兑换码！转发本博还能参与双人同行礼包抽奖，拉上闺蜜组队冒险更快乐～#无限暖暖星梦漫游新赛季# #暖暖新套装美到犯规#\n\n', NULL, 3, 0, 'login', '', '', 1, 1, '2025-12-19 15:30:45', '2025-12-19 15:30:45', NULL, 0);

-- ----------------------------
-- Table structure for article_like
-- ----------------------------
DROP TABLE IF EXISTS `article_like`;
CREATE TABLE `article_like`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `article_id` int(11) NOT NULL COMMENT '文章ID',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_article_user`(`article_id`, `user_id`) USING BTREE,
  INDEX `idx_article_id`(`article_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章点赞记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of article_like
-- ----------------------------
INSERT INTO `article_like` VALUES (3, 3, 1, '2025-12-17 14:10:03');
INSERT INTO `article_like` VALUES (5, 2, 1, '2025-12-17 14:14:18');
INSERT INTO `article_like` VALUES (8, 4, 1, '2025-12-18 12:31:24');
INSERT INTO `article_like` VALUES (9, 1, 1, '2025-12-18 12:50:05');
INSERT INTO `article_like` VALUES (10, 5, 1, '2025-12-19 14:09:12');

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `source` int(11) NOT NULL COMMENT '评论来源标识',
  `type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '评论来源类型',
  `parent_comment_id` int(11) NOT NULL DEFAULT 0 COMMENT '父评论ID',
  `user_id` int(11) NOT NULL COMMENT '发表用户ID',
  `floor_comment_id` int(11) NULL DEFAULT NULL COMMENT '楼层评论ID',
  `parent_user_id` int(11) NULL DEFAULT NULL COMMENT '父发表用户名ID',
  `like_count` int(11) NOT NULL DEFAULT 0 COMMENT '点赞数',
  `comment_content` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '评论内容',
  `comment_info` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '评论额外信息',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `source`(`source`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章评论表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES (6, 0, 'message', 0, 1, NULL, NULL, 0, '[呲牙][呲牙][呲牙]', NULL, '2025-12-17 15:58:33');

-- ----------------------------
-- Table structure for family
-- ----------------------------
DROP TABLE IF EXISTS `family`;
CREATE TABLE `family`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `bg_cover` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '背景封面',
  `man_cover` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '男生头像',
  `woman_cover` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '女生头像',
  `man_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '男生昵称',
  `woman_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '女生昵称',
  `timing` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '计时',
  `countdown_title` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '倒计时标题',
  `countdown_time` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '倒计时时间',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用[0:否，1:是]',
  `family_info` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '额外信息',
  `like_count` int(11) NOT NULL DEFAULT 0 COMMENT '点赞数',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最终修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '家庭信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of family
-- ----------------------------
INSERT INTO `family` VALUES (1, 1, 'http://t7c9i1eq6.hd-bkt.clouddn.com/love/bgCover/Sara11765956540846301.jpeg', 'http://t7c9i1eq6.hd-bkt.clouddn.com/love/manCover/Sara11765956452879381.jpeg', 'http://t7c9i1eq6.hd-bkt.clouddn.com/love/womanCover/Sara11765956486733118.jpeg', 'Sara', 'Abby', '2000-01-01 00:00:00', '春节倒计时', '2026-02-17 00:00:00', 1, '', 0, '2000-01-01 00:00:00', '2025-12-03 13:56:07');

-- ----------------------------
-- Table structure for history_info
-- ----------------------------
DROP TABLE IF EXISTS `history_info`;
CREATE TABLE `history_info`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户ID',
  `ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'ip',
  `nation` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '国家',
  `province` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份',
  `city` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '城市',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 66 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '历史信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of history_info
-- ----------------------------
INSERT INTO `history_info` VALUES (1, NULL, '192.168.7.196', NULL, NULL, '内网IP', '2025-12-03 08:51:53');
INSERT INTO `history_info` VALUES (2, 1, '192.168.7.196', NULL, NULL, '内网IP', '2025-12-03 09:50:40');
INSERT INTO `history_info` VALUES (3, NULL, '192.168.205.158', NULL, NULL, '内网IP', '2025-12-03 11:58:35');
INSERT INTO `history_info` VALUES (4, 1, '192.168.205.158', NULL, NULL, '内网IP', '2025-12-03 12:08:45');
INSERT INTO `history_info` VALUES (5, NULL, '192.168.7.196', NULL, NULL, '内网IP', '2025-12-16 09:06:13');
INSERT INTO `history_info` VALUES (6, 1, '192.168.7.196', NULL, NULL, '内网IP', '2025-12-16 09:06:25');
INSERT INTO `history_info` VALUES (7, 1, '223.104.166.215', '中国', '浙江省', NULL, '2025-12-16 11:59:11');
INSERT INTO `history_info` VALUES (8, NULL, '223.104.166.215', '中国', '浙江省', NULL, '2025-12-16 12:05:27');
INSERT INTO `history_info` VALUES (9, 1, '111.3.118.23', '中国', '浙江省', '台州市', '2025-12-16 12:07:53');
INSERT INTO `history_info` VALUES (10, NULL, '111.3.118.23', '中国', '浙江省', '台州市', '2025-12-16 12:15:36');
INSERT INTO `history_info` VALUES (11, NULL, '111.3.118.23', '中国', '浙江省', '台州市', '2025-12-17 13:57:21');
INSERT INTO `history_info` VALUES (12, 1, '111.3.118.23', '中国', '浙江省', '台州市', '2025-12-17 13:57:52');
INSERT INTO `history_info` VALUES (13, 1, '218.75.13.254', '中国', '浙江省', '台州市', '2025-12-17 15:46:11');
INSERT INTO `history_info` VALUES (14, 1, '218.75.13.250', '中国', '浙江省', '台州市', '2025-12-17 15:46:11');
INSERT INTO `history_info` VALUES (15, NULL, '218.75.13.250', '中国', '浙江省', '台州市', '2025-12-17 16:03:01');
INSERT INTO `history_info` VALUES (16, NULL, '218.75.13.254', '中国', '浙江省', '台州市', '2025-12-17 16:03:11');
INSERT INTO `history_info` VALUES (17, 1, '223.104.166.215', '中国', '浙江省', NULL, '2025-12-17 16:19:39');
INSERT INTO `history_info` VALUES (18, NULL, '223.104.166.215', '中国', '浙江省', NULL, '2025-12-17 21:02:02');
INSERT INTO `history_info` VALUES (19, 1, '115.216.234.212', '中国', '浙江省', '台州市', '2025-12-17 21:35:27');
INSERT INTO `history_info` VALUES (20, 1, '125.104.87.189', '中国', '浙江省', '台州市', '2025-12-17 21:35:40');
INSERT INTO `history_info` VALUES (21, NULL, '125.104.87.189', '中国', '浙江省', '台州市', '2025-12-17 21:36:59');
INSERT INTO `history_info` VALUES (22, NULL, '115.216.234.212', '中国', '浙江省', '台州市', '2025-12-17 21:36:59');
INSERT INTO `history_info` VALUES (23, NULL, '111.3.118.23', '中国', '浙江省', '台州市', '2025-12-18 08:42:38');
INSERT INTO `history_info` VALUES (24, 1, '111.3.118.23', '中国', '浙江省', '台州市', '2025-12-18 11:51:18');
INSERT INTO `history_info` VALUES (25, 1, '223.104.166.165', '中国', '浙江省', NULL, '2025-12-18 11:57:54');
INSERT INTO `history_info` VALUES (26, NULL, '223.104.166.165', '中国', '浙江省', NULL, '2025-12-18 12:00:04');
INSERT INTO `history_info` VALUES (27, NULL, '42.194.128.82', '中国', '广东省', '广州市', '2025-12-18 14:44:23');
INSERT INTO `history_info` VALUES (28, NULL, '81.71.99.63', '中国', '广东省', '广州市', '2025-12-18 14:44:23');
INSERT INTO `history_info` VALUES (29, NULL, '129.204.118.204', '中国', '广东省', '广州市', '2025-12-18 14:44:23');
INSERT INTO `history_info` VALUES (30, NULL, '129.204.105.50', '中国', '广东省', '广州市', '2025-12-18 14:46:53');
INSERT INTO `history_info` VALUES (31, NULL, '42.194.226.229', '中国', '广东省', '广州市', '2025-12-18 14:46:53');
INSERT INTO `history_info` VALUES (32, NULL, '81.71.98.166', '中国', '广东省', '广州市', '2025-12-18 14:48:47');
INSERT INTO `history_info` VALUES (33, NULL, '81.71.101.106', '中国', '广东省', '广州市', '2025-12-18 14:48:48');
INSERT INTO `history_info` VALUES (34, NULL, '139.199.162.133', '中国', '广东省', '广州市', '2025-12-18 14:48:53');
INSERT INTO `history_info` VALUES (35, NULL, '42.194.245.125', '中国', '广东省', '广州市', '2025-12-18 14:48:54');
INSERT INTO `history_info` VALUES (36, NULL, '81.71.99.67', '中国', '广东省', '广州市', '2025-12-18 14:48:55');
INSERT INTO `history_info` VALUES (37, NULL, '203.195.164.241', '中国', '广东省', '广州市', '2025-12-18 14:53:53');
INSERT INTO `history_info` VALUES (38, NULL, '193.112.35.218', '中国', '广东省', '广州市', '2025-12-18 14:53:53');
INSERT INTO `history_info` VALUES (39, NULL, '223.104.166.82', '中国', '浙江省', NULL, '2025-12-18 20:50:13');
INSERT INTO `history_info` VALUES (40, 1, '60.189.221.36', '中国', '浙江省', '台州市', '2025-12-18 20:56:33');
INSERT INTO `history_info` VALUES (41, 1, '115.202.194.111', '中国', '浙江省', '台州市', '2025-12-18 20:56:42');
INSERT INTO `history_info` VALUES (42, NULL, '115.202.194.111', '中国', '浙江省', '台州市', '2025-12-18 21:00:49');
INSERT INTO `history_info` VALUES (43, NULL, '60.189.221.36', '中国', '浙江省', '台州市', '2025-12-18 21:00:49');
INSERT INTO `history_info` VALUES (44, NULL, '106.52.146.234', '中国', '广东省', '广州市', '2025-12-18 23:27:02');
INSERT INTO `history_info` VALUES (45, NULL, '42.194.226.108', '中国', '广东省', '广州市', '2025-12-18 23:45:17');
INSERT INTO `history_info` VALUES (46, NULL, '81.71.98.254', '中国', '广东省', '广州市', '2025-12-18 23:45:17');
INSERT INTO `history_info` VALUES (47, NULL, '42.194.192.36', '中国', '广东省', '广州市', '2025-12-18 23:45:17');
INSERT INTO `history_info` VALUES (48, NULL, '111.3.118.23', '中国', '浙江省', '台州市', '2025-12-19 08:33:24');
INSERT INTO `history_info` VALUES (49, 1, '111.3.118.23', '中国', '浙江省', '台州市', '2025-12-19 08:52:48');
INSERT INTO `history_info` VALUES (50, 1, '218.75.13.254', '中国', '浙江省', '台州市', '2025-12-19 14:54:33');
INSERT INTO `history_info` VALUES (51, 1, '218.75.13.250', '中国', '浙江省', '台州市', '2025-12-19 14:54:33');
INSERT INTO `history_info` VALUES (52, NULL, '218.75.13.250', '中国', '浙江省', '台州市', '2025-12-19 15:31:14');
INSERT INTO `history_info` VALUES (53, 1, '223.104.166.165', '中国', '浙江省', NULL, '2025-12-19 18:40:45');
INSERT INTO `history_info` VALUES (54, NULL, '223.104.166.165', '中国', '浙江省', NULL, '2025-12-19 18:40:53');
INSERT INTO `history_info` VALUES (55, NULL, '120.228.19.36', '中国', '湖南省', '怀化市', '2025-12-19 20:11:26');
INSERT INTO `history_info` VALUES (56, NULL, '123.6.49.44', '中国', '河南省', '郑州市', '2025-12-19 20:11:44');
INSERT INTO `history_info` VALUES (57, NULL, '123.6.49.47', '中国', '河南省', '郑州市', '2025-12-19 20:11:44');
INSERT INTO `history_info` VALUES (58, NULL, '123.6.49.15', '中国', '河南省', '郑州市', '2025-12-19 20:11:44');
INSERT INTO `history_info` VALUES (59, 1, '120.228.19.36', '中国', '湖南省', '怀化市', '2025-12-19 20:11:51');
INSERT INTO `history_info` VALUES (60, NULL, '61.174.129.211', '中国', '浙江省', '杭州市', '2025-12-20 09:48:23');
INSERT INTO `history_info` VALUES (61, 1, '61.174.129.211', '中国', '浙江省', '杭州市', '2025-12-20 09:52:21');
INSERT INTO `history_info` VALUES (62, NULL, '45.156.129.126', '荷兰', NULL, NULL, '2025-12-21 14:18:18');
INSERT INTO `history_info` VALUES (63, NULL, '61.174.129.211', '中国', '浙江省', '杭州市', '2025-12-21 20:05:42');
INSERT INTO `history_info` VALUES (64, NULL, '122.233.42.1', '中国', '浙江省', '杭州市', '2025-12-22 21:17:15');
INSERT INTO `history_info` VALUES (65, 1, '122.233.42.1', '中国', '浙江省', '杭州市', '2025-12-22 21:24:17');

-- ----------------------------
-- Table structure for label
-- ----------------------------
DROP TABLE IF EXISTS `label`;
CREATE TABLE `label`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `sort_id` int(11) NOT NULL COMMENT '分类ID',
  `label_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '标签名称',
  `label_description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '标签描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '标签' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of label
-- ----------------------------
INSERT INTO `label` VALUES (1, 1, 'kubernetes', '111');
INSERT INTO `label` VALUES (2, 1, 'linux', '1');
INSERT INTO `label` VALUES (3, 1, 'mysql', '2');
INSERT INTO `label` VALUES (4, 1, '容器', '3');
INSERT INTO `label` VALUES (5, 4, '测试', '1');
INSERT INTO `label` VALUES (6, 5, 'Vue', '前端vue');
INSERT INTO `label` VALUES (7, 5, 'Java', '后端Java');

-- ----------------------------
-- Table structure for resource
-- ----------------------------
DROP TABLE IF EXISTS `resource`;
CREATE TABLE `resource`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '资源类型',
  `path` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '资源路径',
  `size` int(11) NULL DEFAULT NULL COMMENT '资源内容的大小，单位：字节',
  `original_name` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件名称',
  `mime_type` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资源的 MIME 类型',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用[0:否，1:是]',
  `store_type` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '存储平台',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_path`(`path`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '资源信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of resource
-- ----------------------------
INSERT INTO `resource` VALUES (1, 1, 'webBackgroundImage', 'C:\\Users\\Administrator\\Desktop\\poetize-master\\filewebBackgroundImage/Sara11764741959187824.jpg', 482937, '108ef08c-218c-4234-8fc2-fab1fccc0a1c.jpg', 'image/jpeg', 1, 'local', '2025-12-03 14:05:59');
INSERT INTO `resource` VALUES (2, 1, 'webAvatar', 'C:\\Users\\Administrator\\Desktop\\poetize-master\\filewebAvatar/Sara117647420292456.jpg', 482937, '108ef08c-218c-4234-8fc2-fab1fccc0a1c.jpg', 'image/jpeg', 1, 'local', '2025-12-03 14:07:09');
INSERT INTO `resource` VALUES (3, 1, 'webBackgroundImage', 'C:\\Users\\Administrator\\Desktop\\poetize-master\\filewebBackgroundImage/Sara11764742197578181.jpg', 1165344, '2610163765kf.jpg', 'image/jpeg', 1, 'local', '2025-12-03 14:09:57');
INSERT INTO `resource` VALUES (4, 1, 'webAvatar', 'C:\\Users\\Administrator\\Desktop\\poetize-master\\filewebAvatar/Sara11764742281429963.jpg', 482937, '108ef08c-218c-4234-8fc2-fab1fccc0a1c.jpg', 'image/jpeg', 1, 'local', '2025-12-03 14:11:21');
INSERT INTO `resource` VALUES (5, 1, 'articlePicture', 'C:\\Users\\Administrator\\Desktop\\poetize-master\\filearticlePicture/Sara11764742612828362.png', 3267126, 'd7c261e0093de343.png', 'image/png', 1, 'local', '2025-12-03 14:16:52');
INSERT INTO `resource` VALUES (6, 1, 'webBackgroundImage', 'http://t7c9i1eq6.hd-bkt.clouddn.com/webBackgroundImage/Sara11765849330827389.jpg', 280278, 'd0e78275-945d-48b8-88ae-3055aaeec7c6.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-16 09:42:11');
INSERT INTO `resource` VALUES (7, 1, 'webAvatar', 'http://t7c9i1eq6.hd-bkt.clouddn.com/webAvatar/Sara1176584940015130.jpg', 482937, '108ef08c-218c-4234-8fc2-fab1fccc0a1c.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-16 09:43:20');
INSERT INTO `resource` VALUES (8, 1, 'webBackgroundImage', 'http://t7c9i1eq6.hd-bkt.clouddn.com/webBackgroundImage/Sara11765849442384650.jpg', 914792, 'backgroundPicture.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-16 09:44:02');
INSERT INTO `resource` VALUES (9, 1, 'webBackgroundImage', 'http://t7c9i1eq6.hd-bkt.clouddn.com/webBackgroundImage/Sara11765858080428983.jpg', 116921, 'friendLetterMiddle.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-16 12:08:00');
INSERT INTO `resource` VALUES (10, 1, 'randomAvatar', 'http://t7c9i1eq6.hd-bkt.clouddn.com/randomAvatar/Sara11765858577838564.jpg', 112196, 'loveMessage.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-16 12:16:18');
INSERT INTO `resource` VALUES (11, 1, 'webAvatar', 'http://t7c9i1eq6.hd-bkt.clouddn.com/webAvatar/Sara1176595142254416.jpg', 112196, 'loveMessage.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-17 14:03:43');
INSERT INTO `resource` VALUES (12, 1, 'webAvatar', 'http://t7c9i1eq6.hd-bkt.clouddn.com/webAvatar/Sara11765951553505933.jpg', 482937, '108ef08c-218c-4234-8fc2-fab1fccc0a1c.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-17 14:05:54');
INSERT INTO `resource` VALUES (13, 1, 'userAvatar', 'http://t7c9i1eq6.hd-bkt.clouddn.com/userAvatar/Sara11765951696301365.jpg', 482937, '108ef08c-218c-4234-8fc2-fab1fccc0a1c.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-17 14:08:17');
INSERT INTO `resource` VALUES (14, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11765952019920688.jpg', 482937, '108ef08c-218c-4234-8fc2-fab1fccc0a1c.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-17 14:13:41');
INSERT INTO `resource` VALUES (15, 1, 'love/manCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/love/manCover/Sara11765956452879381.jpeg', 169123, 'mmexport1756795835202.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-17 15:27:34');
INSERT INTO `resource` VALUES (16, 1, 'love/womanCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/love/womanCover/Sara11765956486733118.jpeg', 259685, '17337245203903.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-17 15:28:07');
INSERT INTO `resource` VALUES (17, 1, 'love/bgCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/love/bgCover/Sara11765956540846301.jpeg', 389063, 'mmexport1765069761834.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-17 15:29:01');
INSERT INTO `resource` VALUES (18, 1, 'lovePhotoCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/lovePhotoCover/Sara11765966988891645.jpg', 1165344, '2610163765kf.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-17 18:23:10');
INSERT INTO `resource` VALUES (19, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11765968908290519.jpg', 280278, 'd0e78275-945d-48b8-88ae-3055aaeec7c6.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-17 18:55:09');
INSERT INTO `resource` VALUES (20, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11765968916285785.jpg', 1165344, '2610163765kf.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-17 18:55:17');
INSERT INTO `resource` VALUES (21, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11765976758173352.jpeg', 389063, 'mmexport1765069761834.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-17 21:06:00');
INSERT INTO `resource` VALUES (22, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766029938141653.jpeg', 86297, '525成都大熊猫基地.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-18 11:52:19');
INSERT INTO `resource` VALUES (23, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766029938170997.jpeg', 123901, '525春熙路.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-18 11:52:19');
INSERT INTO `resource` VALUES (24, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766029938219441.jpeg', 51919, '525宽窄巷子.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-18 11:52:19');
INSERT INTO `resource` VALUES (25, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766029938242206.jpeg', 217097, '525文殊院.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-18 11:52:20');
INSERT INTO `resource` VALUES (26, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766029938194279.jpeg', 756576, '525春熙路2.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-18 11:52:20');
INSERT INTO `resource` VALUES (27, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766029938313174.jpeg', 98843, 'banner.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-18 11:52:20');
INSERT INTO `resource` VALUES (28, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766029938079791.jpg', 304281, '525成都bg.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-18 11:52:20');
INSERT INTO `resource` VALUES (29, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766029938265782.jpeg', 161744, '525武侯祠.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-18 11:52:20');
INSERT INTO `resource` VALUES (30, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara1176602993829071.jpeg', 2286988, 'background.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-18 11:52:20');
INSERT INTO `resource` VALUES (31, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766030024739155.jpeg', 98843, 'banner.jpeg', 'image/jpeg', 1, 'qiniu', '2025-12-18 11:53:46');
INSERT INTO `resource` VALUES (32, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766030147064940.jpg', 304281, '525成都bg.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-18 11:55:48');
INSERT INTO `resource` VALUES (33, 1, 'articleCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/articleCover/Sara11766031953193251.jpg', 304281, '525成都bg.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-18 12:25:54');
INSERT INTO `resource` VALUES (34, 1, 'lovePhotoCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/lovePhotoCover/Sara11766061702869224.jpg', 401416, '微信图片_20251218193756_135_85.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-18 20:41:44');
INSERT INTO `resource` VALUES (35, 1, 'randomAvatar', 'http://t7c9i1eq6.hd-bkt.clouddn.com/randomAvatar/Sara11766106340348573.jpg', 427434, '微信图片_20251219090505_153_85.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-19 09:05:40');
INSERT INTO `resource` VALUES (36, 1, 'randomAvatar', 'http://t7c9i1eq6.hd-bkt.clouddn.com/randomAvatar/Sara11766106348673931.jpg', 221245, '微信图片_20251219090506_154_85.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-19 09:05:49');
INSERT INTO `resource` VALUES (37, 1, 'randomAvatar', 'http://t7c9i1eq6.hd-bkt.clouddn.com/randomAvatar/Sara11766106354358254.jpg', 503660, '微信图片_20251219090504_152_85.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-19 09:05:54');
INSERT INTO `resource` VALUES (38, 1, 'randomCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/randomCover/Sara11766106371256121.jpg', 347601, '微信图片_20251218193801_142_85.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-19 09:06:11');
INSERT INTO `resource` VALUES (39, 1, 'randomCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/randomCover/Sara11766106381043838.jpg', 181141, '微信图片_20251218193807_149_85.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-19 09:06:21');
INSERT INTO `resource` VALUES (40, 1, 'randomCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/randomCover/Sara11766106392347687.jpg', 214667, '微信图片_20251218193805_147_85.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-19 09:06:32');
INSERT INTO `resource` VALUES (41, 1, 'randomCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/randomCover/Sara11766106411209113.jpg', 310708, '微信图片_20251218193804_145_85.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-19 09:06:51');
INSERT INTO `resource` VALUES (42, 1, 'randomCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/randomCover/Sara11766106419526202.jpg', 200081, '微信图片_20251218193802_143_85.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-19 09:06:59');
INSERT INTO `resource` VALUES (43, 1, 'articleCover', 'http://t7c9i1eq6.hd-bkt.clouddn.com/articleCover/Sara11766108136065920.png', 20565, 'Snipaste_2025-12-19_09-34-56.png', 'image/png', 1, 'qiniu', '2025-12-19 09:35:36');
INSERT INTO `resource` VALUES (44, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara1176612961564091.jpg', 359779, 'ed61c4660f814911.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-19 15:33:35');
INSERT INTO `resource` VALUES (45, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766129615587326.jpg', 455378, 'sZb_BzysKeSgKDJCGKK6E.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-19 15:33:35');
INSERT INTO `resource` VALUES (46, 1, 'commentPicture', 'http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara1176614099801925.jpg', 119919, 'MVIMG_20251219_184256.jpg', 'image/jpeg', 1, 'qiniu', '2025-12-19 18:43:24');

-- ----------------------------
-- Table structure for resource_path
-- ----------------------------
DROP TABLE IF EXISTS `resource_path`;
CREATE TABLE `resource_path`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '标题',
  `classify` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分类',
  `cover` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '封面',
  `url` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '链接',
  `introduction` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '简介',
  `type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '资源类型',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用[0:否，1:是]',
  `remark` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '资源聚合' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of resource_path
-- ----------------------------
INSERT INTO `resource_path` VALUES (2, '芷岸花澜文旅', '个人网站', 'https://img1.baidu.com/it/u=553657874,3677360887&fm=253&app=138&f=JPEG?w=500&h=500', 'http://www.zahl.com.cn', '', 'favorites', 1, '', '2025-12-18 20:43:02');

-- ----------------------------
-- Table structure for sort
-- ----------------------------
DROP TABLE IF EXISTS `sort`;
CREATE TABLE `sort`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `sort_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '分类名称',
  `sort_description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '分类描述',
  `sort_type` tinyint(4) NOT NULL DEFAULT 1 COMMENT '分类类型[0:导航栏分类，1:普通分类]',
  `priority` int(11) NULL DEFAULT NULL COMMENT '分类优先级：数字小的在前面',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '分类' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sort
-- ----------------------------
INSERT INTO `sort` VALUES (1, '运维', '啊啊啊', 0, 2);
INSERT INTO `sort` VALUES (5, '开发', '程序员专属', 0, 1);

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `config_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '名称',
  `config_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '键名',
  `config_value` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '1 私用 2 公开',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '参数配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, 'QQ邮箱号', 'spring.mail.username', '2904390296@qq.com', '1');
INSERT INTO `sys_config` VALUES (2, 'QQ邮箱授权码', 'spring.mail.password', 'zesdpntcpeoxdfda', '1');
INSERT INTO `sys_config` VALUES (3, '邮箱验证码模板', 'user.code.format', '【小源子的站点】%s为本次验证的验证码，请在5分钟内完成验证。为保证账号安全，请勿泄漏此验证码。', '1');
INSERT INTO `sys_config` VALUES (4, '邮箱订阅模板', 'user.subscribe.format', '【小源子的站点】您订阅的专栏【%s】新增一篇文章：%s。', '1');
INSERT INTO `sys_config` VALUES (5, '默认存储平台', 'store.type', 'qiniu', '2');
INSERT INTO `sys_config` VALUES (6, '本地存储启用状态', 'local.enable', 'false', '2');
INSERT INTO `sys_config` VALUES (7, '七牛云存储启用状态', 'qiniu.enable', 'true', '2');
INSERT INTO `sys_config` VALUES (8, '本地存储上传文件根目录', 'local.uploadUrl', '/www/wwwroot/120.27.134.71_81/static', '1');
INSERT INTO `sys_config` VALUES (9, '本地存储下载前缀', 'local.downloadUrl', '/www/wwwroot/120.27.134.71_81/static', '2');
INSERT INTO `sys_config` VALUES (10, '七牛云-accessKey', 'qiniu.accessKey', 'EGnXSWYjuRhkvlB2RNNONZJN51n15ceYaxAY08KY', '1');
INSERT INTO `sys_config` VALUES (11, '七牛云-secretKey', 'qiniu.secretKey', 'Z4-MYoFKQE4tgEB0hDMe0o2uv8XN2kvbjYG49B8k', '1');
INSERT INTO `sys_config` VALUES (12, '七牛云-bucket', 'qiniu.bucket', 'yypoetize', '1');
INSERT INTO `sys_config` VALUES (13, '七牛云-域名', 'qiniu.downloadUrl', 'http://t7c9i1eq6.hd-bkt.clouddn.com/', '2');
INSERT INTO `sys_config` VALUES (16, '七牛云上传地址', 'qiniuUrl', 'https://upload.qiniup.com', '2');
INSERT INTO `sys_config` VALUES (17, '备案号', 'test', '', '2');
INSERT INTO `sys_config` VALUES (18, '前端静态资源路径前缀', 'webStaticResourcePrefix', '/static/', '2');
INSERT INTO `sys_config` VALUES (19, '导航栏菜单显示', 'bar.menu.show', '首页,记录,家,随笔,旅拍,百宝箱,留言,联系我,后台', '2');
INSERT INTO `sys_config` VALUES (20, '邮箱通知启用状态', 'mail.enable', 'true', '1');
INSERT INTO `sys_config` VALUES (21, '友链-网站名称', 'friendWebName', 'POETIZE', '2');
INSERT INTO `sys_config` VALUES (22, '友链-网址', 'friendUrl', 'http://www.zahlblog.cn', '2');
INSERT INTO `sys_config` VALUES (23, '友链-头像', 'friendAvatar', 'http://120.27.134.71:8081/api/online-travel-sys/v1.0/files/images/2025/07/108ef08c-218c-4234-8fc2-fab1fccc0a1c.jpg', '2');
INSERT INTO `sys_config` VALUES (24, '友链-描述', 'friendIntroduction', '这个是个人开发博客', '2');
INSERT INTO `sys_config` VALUES (25, '友链-网站封面', 'friendCover', 'https://s1.ax1x.com/2022/11/10/z9VlHs.png', '2');

-- ----------------------------
-- Table structure for tree_hole
-- ----------------------------
DROP TABLE IF EXISTS `tree_hole`;
CREATE TABLE `tree_hole`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `avatar` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `message` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '留言',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '树洞' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of tree_hole
-- ----------------------------
INSERT INTO `tree_hole` VALUES (1, 'http://120.27.134.71:8081/api/online-travel-sys/v1.0/files/images/2025/07/108ef08c-218c-4234-8fc2-fab1fccc0a1c.jpg', '好好看', '2025-12-03 13:54:18');
INSERT INTO `tree_hole` VALUES (2, 'http://t7c9i1eq6.hd-bkt.clouddn.com/userAvatar/Sara11765951696301365.jpg', '大佬666', '2025-12-17 14:19:29');
INSERT INTO `tree_hole` VALUES (3, 'http://t7c9i1eq6.hd-bkt.clouddn.com/userAvatar/Sara11765951696301365.jpg', '太厉害了', '2025-12-17 14:19:37');
INSERT INTO `tree_hole` VALUES (4, 'http://t7c9i1eq6.hd-bkt.clouddn.com/userAvatar/Sara11765951696301365.jpg', '可以开源吗', '2025-12-17 14:19:43');
INSERT INTO `tree_hole` VALUES (5, 'http://t7c9i1eq6.hd-bkt.clouddn.com/userAvatar/Sara11765951696301365.jpg', '我也想要这个网站', '2025-12-17 14:19:53');
INSERT INTO `tree_hole` VALUES (6, 'http://t7c9i1eq6.hd-bkt.clouddn.com/userAvatar/Sara11765951696301365.jpg', '冲冲冲', '2025-12-18 20:59:35');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `username` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `password` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密码',
  `phone_number` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `email` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户邮箱',
  `user_status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用[0:否，1:是]',
  `gender` tinyint(4) NULL DEFAULT NULL COMMENT '性别[1:男，2:女，0:保密]',
  `open_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'openId',
  `avatar` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `admire` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '赞赏',
  `subscribe` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '订阅',
  `introduction` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '简介',
  `user_type` tinyint(4) NOT NULL DEFAULT 2 COMMENT '用户类型[0:admin，1:管理员，2:普通用户]',
  `user_lv` tinyint(4) NOT NULL DEFAULT 1 COMMENT '用户等级',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最终修改时间',
  `update_by` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '最终修改人',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否启用[0:未删除，1:已删除]',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'Sara', '47bce5c74f589f4867dbd57e9ca9f808', '', '', 1, 2, '', 'http://t7c9i1eq6.hd-bkt.clouddn.com/userAvatar/Sara11765951696301365.jpg', '', '[1]', '', 0, 6, '2025-12-03 08:47:02', '2025-12-17 15:25:52', NULL, 0);

-- ----------------------------
-- Table structure for web_info
-- ----------------------------
DROP TABLE IF EXISTS `web_info`;
CREATE TABLE `web_info`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `web_name` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '网站名称',
  `web_title` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '网站信息',
  `notices` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '公告',
  `footer` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '页脚',
  `background_image` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '背景',
  `avatar` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '头像',
  `random_avatar` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '随机头像',
  `random_name` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '随机名称',
  `random_cover` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '随机封面',
  `waifu_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '看板娘消息',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用[0:否，1:是]',
  `new_year_effect` tinyint(1) NOT NULL DEFAULT 0 COMMENT '新年效果[0:否，1:是]',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '网站信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of web_info
-- ----------------------------
INSERT INTO `web_info` VALUES (1, '小源子的站点', '欢迎来到我的博客乐园', '[\"本次网站进行测试阶段，2026年进行开放\"]', 'Copyright © 芷岸花澜文旅系统 版权所有  |  湘ICP备2025130031号  |  湘公网安备43122802000159号', 'http://t7c9i1eq6.hd-bkt.clouddn.com/webBackgroundImage/Sara11765849442384650.jpg', 'http://t7c9i1eq6.hd-bkt.clouddn.com/webAvatar/Sara11765951553505933.jpg', '[\"http://t7c9i1eq6.hd-bkt.clouddn.com/randomAvatar/Sara11766106340348573.jpg\",\"http://t7c9i1eq6.hd-bkt.clouddn.com/randomAvatar/Sara11766106348673931.jpg\",\"http://t7c9i1eq6.hd-bkt.clouddn.com/randomAvatar/Sara11766106354358254.jpg\"]', '[\"月白\"]', '[\"http://t7c9i1eq6.hd-bkt.clouddn.com/randomCover/Sara11766106371256121.jpg\",\"http://t7c9i1eq6.hd-bkt.clouddn.com/randomCover/Sara11766106381043838.jpg\",\"http://t7c9i1eq6.hd-bkt.clouddn.com/randomCover/Sara11766106392347687.jpg\",\"http://t7c9i1eq6.hd-bkt.clouddn.com/randomCover/Sara11766106411209113.jpg\",\"http://t7c9i1eq6.hd-bkt.clouddn.com/randomCover/Sara11766106419526202.jpg\"]', '{}', 1, 1);

-- ----------------------------
-- Table structure for wei_yan
-- ----------------------------
DROP TABLE IF EXISTS `wei_yan`;
CREATE TABLE `wei_yan`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `like_count` int(11) NOT NULL DEFAULT 0 COMMENT '点赞数',
  `content` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '内容',
  `type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '类型',
  `source` int(11) NULL DEFAULT NULL COMMENT '来源标识',
  `is_public` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否公开[0:仅自己可见，1:所有人可见]',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '微言表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wei_yan
-- ----------------------------
INSERT INTO `wei_yan` VALUES (2, 1, 0, '目前还是第一版本', 'news', 3, 1, '2025-12-03 14:37:46');
INSERT INTO `wei_yan` VALUES (8, 1, 0, '这是第一条朋友圈[Sara,http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara1176612961564091.jpg][Sara,http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara11766129615587326.jpg]', 'friend', NULL, 1, '2025-12-19 15:33:37');
INSERT INTO `wei_yan` VALUES (9, 1, 0, '这下真的可以回家了😆😆😆[Sara,http://t7c9i1eq6.hd-bkt.clouddn.com/commentPicture/Sara1176614099801925.jpg]', 'friend', NULL, 1, '2025-12-19 18:43:47');

-- ----------------------------
-- Table structure for wei_yan_like
-- ----------------------------
DROP TABLE IF EXISTS `wei_yan_like`;
CREATE TABLE `wei_yan_like`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `wei_yan_id` int(11) NOT NULL COMMENT '微言ID',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_weiyan_user`(`wei_yan_id`, `user_id`) USING BTREE,
  INDEX `idx_wei_yan_id`(`wei_yan_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '微言点赞记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wei_yan_like
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
