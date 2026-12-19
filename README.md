# database-learning

华南理工大学《数据库技术应用》课程（辅修）学习记录，包含 Access 与 SQL Server 两部分的实验、练习、笔记和报告。

## 目录结构

```
.
├── Access-learning/                # Access 部分
│   └── new_exp/
│       └── exp1/                   # 实验一：数据库的定义与更新
│           ├── 社团-学生(raw).accdb    # 原始数据库文件
│           └── 社团-学生.accdb        # 练习用数据库
└── sqlserver-learning/             # SQL Server 部分
    ├── exp1/                       # 实验一 SQL 脚本
    │   ├── 1.sql                   # 建库、建表（student 数据库）
    │   ├── 2.sql                   # 单表查询
    │   ├── 3.sql                   # 分组统计、条件汇总（case when）
    │   └── 4.sql                   # 建表与完整性约束
    ├── exp2/                       # 实验二 SQL 脚本
    │   ├── 1.sql                   # 创建 credits 表
    │   └── 2.sql                   # 触发器（选课成绩变动后自动更新学分）
    ├── practice/                   # 课堂练习 SQL
    │   ├── query.sql               # 建表、主键/聚集索引、约束
    │   ├── query2.sql              # 多表连接查询
    │   ├── query3.sql              # 数据更新（INSERT / UPDATE / DELETE）
    │   └── cursor.sql              # 游标
    ├── notes/                      # 学习笔记
    │   ├── concept.md              # 概念速记（数据模型、三级模式等）
    │   └── notes.md                # 分章课堂笔记（chp1 …）
    └── lab-report/                 # 实验二报告
        ├── 实验二报告.tex           # LaTeX 源码
        ├── 实验二报告.pdf           # 编译结果
        └── shots/                  # 结果截图（q1～q9、s1～s4、ext.png）
```

## 环境与编译

- 实验 SQL 在 SQL Server 2022（Docker 容器，端口 1433）中执行。
- 报告使用 XeLaTeX 编译，`lab-report/` 下同时保留 `.tex` 源码与对应的 `.pdf`。
- 笔记为 Markdown，可直接用任意 Markdown 阅读器查看。

## 目录说明

| 目录 | 用途 |
| --- | --- |
| `Access-learning/new_exp/exp1/` | Access 实验一：数据库的定义与更新（`.accdb`） |
| `sqlserver-learning/exp1/` | 实验一：建库建表、数据查询与约束 |
| `sqlserver-learning/exp2/` | 实验二：触发器与完整性 |
| `sqlserver-learning/practice/` | 课堂练习：建表、查询、数据更新、游标 |
| `sqlserver-learning/notes/` | 概念速记与分章笔记 |
| `sqlserver-learning/lab-report/` | 实验二报告（源码 + PDF + 截图） |
