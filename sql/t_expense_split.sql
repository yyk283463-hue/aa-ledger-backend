-- 5. 消费分摊明细表
CREATE TABLE IF NOT EXISTS t_expense_split (
                                               id           BIGINT         NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                               expense_id   BIGINT         NOT NULL COMMENT '消费账单ID',
                                               ledger_id    BIGINT         NOT NULL COMMENT '所属账本ID（冗余字段）',
                                               user_id      BIGINT         NOT NULL COMMENT '参与分摊用户ID',
                                               share_amount DECIMAL(10, 2) NOT NULL COMMENT '该用户应付金额',
                                               create_time  DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                               update_time  DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                               is_deleted   TINYINT        NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
                                               PRIMARY KEY (id),
                                               KEY idx_expense_id (expense_id),
                                               KEY idx_ledger_user (ledger_id, user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='消费分摊明细表';