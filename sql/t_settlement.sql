-- 6. 智能结算转账记录表
CREATE TABLE IF NOT EXISTS t_settlement (
                                            id           BIGINT         NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                            ledger_id    BIGINT         NOT NULL COMMENT '所属账本ID',
                                            batch_no     VARCHAR(32)    NOT NULL COMMENT '结算批次号',
                                            from_user_id BIGINT         NOT NULL COMMENT '付款人用户ID',
                                            to_user_id   BIGINT         NOT NULL COMMENT '收款人用户ID',
                                            amount       DECIMAL(10, 2) NOT NULL COMMENT '转账金额',
                                            status       TINYINT        NOT NULL DEFAULT 0 COMMENT '状态：0-待转账，1-已转账待确认，2-已确认收款，3-已作废',
                                            paid_at      DATETIME       DEFAULT NULL COMMENT '付款人点击我已转账时间',
                                            confirmed_at DATETIME       DEFAULT NULL COMMENT '收款人确认收款时间',
                                            create_time  DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                            update_time  DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                            is_deleted   TINYINT        NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
                                            PRIMARY KEY (id),
                                            KEY idx_ledger_batch (ledger_id, batch_no),
                                            KEY idx_from_to (from_user_id, to_user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='智能结算转账记录表';