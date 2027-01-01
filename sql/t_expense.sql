-- 4. 消费账单主表
CREATE TABLE IF NOT EXISTS t_expense (
                                         id           BIGINT         NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                         ledger_id    BIGINT         NOT NULL COMMENT '所属账本ID',
                                         payer_id     BIGINT         NOT NULL COMMENT '垫付人用户ID',
                                         creator_id   BIGINT         NOT NULL COMMENT '记账人用户ID',
                                         amount       DECIMAL(10, 2) NOT NULL COMMENT '消费总金额',
                                         category     VARCHAR(32)    NOT NULL COMMENT '消费分类（餐饮/交通/住宿/娱乐/其他等）',
                                         split_type   TINYINT        NOT NULL COMMENT '分摊方式：1-全员均摊，2-部分人均摊，3-自定义金额',
                                         remark       VARCHAR(255)   NOT NULL DEFAULT '' COMMENT '消费备注',
                                         expense_time DATETIME       NOT NULL COMMENT '实际消费时间',
                                         create_time  DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                         update_time  DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                         is_deleted   TINYINT        NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
                                         PRIMARY KEY (id),
                                         KEY idx_ledger_time (ledger_id, expense_time),
                                         KEY idx_ledger_cat (ledger_id, category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='消费账单主表';