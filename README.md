# database-learning

华南理工大学《数据库技术及应用》辅修课的实验、练习与笔记，包含 Access 与 SQL Server 两部分。

## 目录结构

```
.
├── Access-learning/
│   └── exp1/                       # 实验一：数据库的定义与更新
│       ├── 社团-学生(raw).accdb        # 原始数据库
│       ├── 社团-学生.accdb            # 完成后的数据库
│       └── (图形窗口练习)社团-学生.accdb  # 图形界面练习版
└── sqlserver-learning/
    ├── exp1/                       # 实验一 SQL 脚本
    │   ├── 1.sql                   # 建库建表与初始数据
    │   ├── 2.sql                   # 查询与更新
    │   ├── 3.sql                   # 补充题
    │   └── 4.sql                   # 先修课程扩充题
    ├── exp2/                       # 实验二：完整性与触发器
    │   ├── 1.sql
    │   └── 2.sql
    ├── practice/                   # 课堂练习
    │   ├── query.sql               # 建表、identity、约束
    │   ├── query2.sql              # 多表连接查询
    │   ├── query3.sql              # 数据更新
    │   └── cursor.sql              # 游标
    └── notes/                      # 课堂笔记
        ├── concept.md
        └── notes.md
```

## 实验内容

### Access 实验一：数据库的定义与更新

以“社团-学生”数据库为对象，建立表结构与表间关系，录入初始数据，完成记录的插入、修改与删除。`raw` 为原始文件，`(图形窗口练习)` 为图形界面操作版本。

### SQL Server 实验一：数据库定义与交互式 SQL

- `1.sql`：创建 `student` 数据库及 `students`、`courses`、`sc` 三表，定义主键外键并插入初始数据。
- `2.sql`：10 条查询（条件、三表连接、`exists` 嵌套、`group by`、空值判断等）与 3 条更新。
- `3.sql`：5 道补充题——`case when` 统计男女生、成绩与先修课程筛选、`left join`、平均成绩视图 `AV`。
- `4.sql`：建先修课程表 `prereq`（自参照外键），查询有资格选修 CS-220 的学生。

### SQL Server 实验二：交互式 SQL 与完整性约束

- `1.sql`：创建 `credits` 表与 `Student_Grade` 视图。
- `2.sql`：触发器 `Upd_Credit`（插入后重算学分与不及格门数）、`Upd_StuView`（视图插入校验），以及用触发器实现主键去重与外键检查的 `PK_SC`、`FK_SC_SNO`、`FK_SC_CNO`。

### 课堂练习与笔记

- `practice/query.sql`：建表（`identity` 自增列、聚集主键）、约束；
- `practice/query2.sql`：多表连接；`practice/query3.sql`：数据更新；`practice/cursor.sql`：游标；
- `notes/concept.md`、`notes/notes.md`：概念速记与分章课堂笔记。
