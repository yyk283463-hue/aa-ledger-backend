-- 2. 账本表
CREATE TABLE IF NOT EXISTS t_ledger (
                                        id          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                        name        VARCHAR(64)  NOT NULL COMMENT '账本名称',
                                        description VARCHAR(255) NOT NULL DEFAULT '' COMMENT '账本简介',
                                        invite_code CHAR(6)      NOT NULL COMMENT '6位邀请码',
                                        creator_id  BIGINT       NOT NULL COMMENT '创建人用户ID',
                                        status      TINYINT      NOT NULL DEFAULT 0 COMMENT '账本状态：0-进行中，1-已结清，2-已归档',
                                        create_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                        update_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                        is_deleted  TINYINT      NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
                                        PRIMARY KEY (id),
                                        UNIQUE KEY uk_invite_code (invite_code),
                                        KEY idx_creator (creator_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='账本表';