-- 1. 用户表
CREATE TABLE IF NOT EXISTS t_user (
                                      id          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                      username    VARCHAR(32)  NOT NULL COMMENT '登录账号',
                                      password    VARCHAR(100) NOT NULL COMMENT 'BCrypt加密密码',
                                      nickname    VARCHAR(32)  NOT NULL COMMENT '显示昵称',
                                      avatar      VARCHAR(255) NOT NULL DEFAULT '' COMMENT '头像URL',
                                      create_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                      update_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                      is_deleted  TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
                                      PRIMARY KEY (id),
                                      UNIQUE KEY uk_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户表';