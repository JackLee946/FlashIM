# FlashIM 服务端 Ubuntu 部署流程

## 组件说明
 - chatserver：IM 主服务（客户端长连接、监控、HTTP）
 - fileserver：文件上传下载
 - imgserver：图片上传下载

## 系统与依赖
 - 推荐 Ubuntu 20.04+/22.04+
 - 基础工具
 
```bash
sudo apt update
sudo apt install -y build-essential cmake git
```
 - MySQL 及开发库
 
```bash
sudo apt install -y mysql-server mysql-client libmysqlclient-dev
```

## 构建
 - 假设源码路径：/opt/FlashIM/FlashIMServer
 
```bash
cd /opt/FlashIM/FlashIMServer
mkdir -p build && cd build
cmake ..
make -j$(nproc)
```
 - 产物：chatserver、fileserver、imgserver（位于 build 目录）

## 数据库初始化
 - 创建库与字符集
 
```bash
sudo mysql -u root
CREATE DATABASE FlashIM CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE FlashIM;
```
 - 导入表结构（已提供去注释版本：FlashIMServer/table_mysql.sql）
 
```bash
mysql -u root -p FlashIM < /opt/FlashIM/FlashIMServer/table_mysql.sql
```
 - 业务账号（可选）
 
```sql
CREATE USER 'flashim'@'%' IDENTIFIED BY 'strong_password';
GRANT ALL ON FlashIM.* TO 'flashim'@'%';
FLUSH PRIVILEGES;
```
 - 修改 root 密码（如需）
 
```sql
SET PASSWORD FOR 'root'@'localhost' = PASSWORD('newpass');
```

## 配置
 - chatserver：etc/chatserver.conf
   - listenport=20000、monitorlistenport=8888、httplistenport=12345
   - logfiledir、logfilename
   - dbserver、dbuser、dbpassword、dbname=FlashIM
 - fileserver：etc/fileserver.conf
   - listenport=20001
   - filecachedir、logfiledir
 - imgserver：etc/imgserver.conf
   - listenport=20002
   - imgcachedir、logfiledir
 - 目录与权限
 
```bash
sudo mkdir -p /var/log/flamingo/chat /opt/flamingo/filecache /opt/flamingo/imgcache
sudo chown -R $USER:$USER /var/log/flamingo /opt/flamingo
```
 - 建议配置
   - chatserver.conf: logfiledir=/var/log/flamingo/chat/
   - fileserver.conf: filecachedir=/opt/flamingo/filecache/、logfiledir=/var/log/flamingo/chat/
   - imgserver.conf: imgcachedir=/opt/flamingo/imgcache/、logfiledir=/var/log/flamingo/chat/

## 运行
 - 前台调试
 
```bash
cd /opt/FlashIM/FlashIMServer/build
./chatserver
./fileserver
./imgserver
```
 - 守护模式（支持 -d）
 
```bash
./chatserver -d
./fileserver -d
./imgserver -d
```
 - systemd
 
```bash
# /etc/systemd/system/chatserver.service
[Unit]
Description=FlashIM Chat Server
After=network.target mysql.service

[Service]
WorkingDirectory=/opt/FlashIM/FlashIMServer/build
ExecStart=/opt/FlashIM/FlashIMServer/build/chatserver -d
Restart=always
User=flashim

[Install]
WantedBy=multi-user.target
```
 
```bash
sudo systemctl daemon-reload
sudo systemctl enable chatserver fileserver imgserver
sudo systemctl start chatserver fileserver imgserver
sudo systemctl status chatserver
```

## 防火墙
 - 端口：20000、8888、12345、20001、20002
 
```bash
sudo ufw allow 20000/tcp
sudo ufw allow 8888/tcp
sudo ufw allow 12345/tcp
sudo ufw allow 20001/tcp
sudo ufw allow 20002/tcp
sudo ufw reload
```

## 客户端对接
 - Windows 客户端配置服务地址与端口（SetServer/SetPort/SetFileServer/SetImgServer）

## 验证与排障
 - 监听端口与日志
 
```bash
ss -ltnp | grep -E '20000|20001|20002|8888|12345'
tail -f /var/log/flamingo/chat/chatserver
tail -f /var/log/flamingo/chat/fileserver
tail -f /var/log/flamingo/chat/imgserver
```
 - 常见问题
   - 找不到 libmysqlclient.so：安装 libmysqlclient-dev 并确保 CMake 能找到库
   - 数据库连接失败：检查 chatserver.conf 的 dbserver/dbuser/dbpassword
   - 目录不可写：确保 logfiledir、filecachedir、imgcachedir 存在且可写
   - 端口未开放：检查 ufw/安全组
   - SQL 注释格式：使用 table_mysql.sql

## 关键文件索引
 - 构建：FlashIMServer/CMakeLists.txt
 - 主程序入口：chatserversrc/main.cpp、fileserversrc/main.cpp、imgserversrc/main.cpp
 - 配置：etc/chatserver.conf、etc/fileserver.conf、etc/imgserver.conf
 - 建表：FlashIMServer/table_mysql.sql
