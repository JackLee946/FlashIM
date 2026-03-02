CREATE TABLE IF NOT EXISTS t_user (
  f_id            BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '自增ID',
  f_user_id       BIGINT(20) NOT NULL COMMENT '用户ID',
  f_username      VARCHAR(64) NOT NULL COMMENT '用户名',
  f_nickname      VARCHAR(64) NOT NULL COMMENT '用户昵称',
  f_password      VARCHAR(64) DEFAULT NULL COMMENT '用户密码',
  f_facetype      INT(10) DEFAULT 0 COMMENT '用户头像类型',
  f_customface    VARCHAR(32) DEFAULT NULL COMMENT '自定义头像名',
  f_customfacefmt VARCHAR(6)  DEFAULT NULL COMMENT '自定义头像格式',
  f_gender        INT(2) DEFAULT 0 COMMENT '性别',
  f_birthday      BIGINT(20) DEFAULT 19900101 COMMENT '生日',
  f_signature     VARCHAR(256) DEFAULT NULL COMMENT '个性签名',
  f_address       VARCHAR(256) DEFAULT NULL COMMENT '地址',
  f_phonenumber   VARCHAR(64)  DEFAULT NULL COMMENT '电话',
  f_mail          VARCHAR(256) DEFAULT NULL COMMENT '邮箱',
  f_register_time DATETIME NOT NULL COMMENT '注册时间',
  f_owner_id      BIGINT(20) DEFAULT 0 COMMENT '群账号群主userid',
  f_remark        VARCHAR(64) DEFAULT NULL COMMENT '备注',
  f_update_time   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  f_teaminfo      BLOB NULL COMMENT '好友分组信息',
  PRIMARY KEY (f_user_id),
  INDEX f_user_id_idx (f_user_id),
  KEY f_id (f_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS t_user_relationship (
  f_id                BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '自增ID',
  f_user_id1          BIGINT(20) NOT NULL COMMENT '第一个用户id',
  f_user_id2          BIGINT(20) NOT NULL COMMENT '第二个用户id',
  f_user1_teamname    VARCHAR(32) NOT NULL DEFAULT '我的好友' COMMENT '用户2在用户1的好友分组名称',
  f_user1_markname    VARCHAR(32) DEFAULT NULL COMMENT '用户2在用户1的备注名称',
  f_user2_teamname    VARCHAR(32) NOT NULL DEFAULT '我的好友' COMMENT '用户1在用户2的好友分组名称',
  f_user2_markname    VARCHAR(32) DEFAULT NULL COMMENT '用户1在用户2的备注名称',
  f_update_time       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  f_remark            VARCHAR(64) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (f_id),
  KEY f_id_idx (f_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS t_chatmsg (
  f_id          BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '自增ID',
  f_senderid    BIGINT(20) NOT NULL COMMENT '发送者id',
  f_targetid    BIGINT(20) NOT NULL COMMENT '接收者id',
  f_msgcontent  BLOB NOT NULL COMMENT '聊天内容',
  f_create_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  f_remark      VARCHAR(64) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (f_id),
  KEY f_id_idx (f_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
