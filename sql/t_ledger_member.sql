-- 3. 账本成员关联表
CREATE TABLE IF NOT EXISTS t_ledger_member (
                                               id          BIGINT   NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                               ledger_id   BIGINT   NOT NULL COMMENT '账本ID',
                                               user_id     BIGINT   NOT NULL COMMENT '用户ID',
                                               role        TINYINT  NOT NULL DEFAULT 0 COMMENT '成员角色：0-普通成员，1-管理员',
                                               create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '加入时间',
                                               update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                               PRIMARY KEY (id),
                                               UNIQUE KEY uk_ledger_user (ledger_id, user_id),
                                               KEY idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='账本成员表';