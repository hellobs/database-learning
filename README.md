# database-learning

包含 Access 与 SQL Server 两部分的实验、练习、笔记和报告。

## 目录结构

```
.
├── Access-learning/                # Access 部分
│   └── new_exp/
│       └── exp1/                   # 实验一：数据库的定义与更新
│           ├── 社团-学生(raw).accdb    # 原始数据库文件
│           ├── 社团-学生.accdb        # 完成后数据库
│           └── (图形窗口练习)社团-学生.accdb  # 图形界面练习版
└── sqlserver-learning/             # SQL Server 部分
    ├── exp1/                       # 实验一 SQL 脚本
    │   ├── 1.sql                   # 建库、建表（student 数据库）与初始数据
    │   ├── 2.sql                   # 10 条查询 + 3 条更新
    │   ├── 3.sql                   # 5 道补充题（含视图）
    │   └── 4.sql                   # 扩充题：先修课程表 prereq
    ├── exp2/                       # 实验二 SQL 脚本（完整性约束）
    │   ├── 1.sql                   # 建 credits 表、Student_Grade 视图
    │   └── 2.sql                   # 触发器：学分统计、视图插入、主/外键约束
    ├── practice/                   # 课堂练习 SQL
    │   ├── query.sql               # 建表、identity、聚集索引、约束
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

## 实验内容

### Access 实验一：数据库的定义与更新

目录：`Access-learning/new_exp/exp1/`

以“社团-学生”数据库为对象，在 Access 中完成数据库的定义与数据更新：建立表结构（字段、类型、主键），建立表间关系，录入初始数据，并完成记录的插入、修改和删除。`raw` 为原始数据库，`(图形窗口练习)` 为用图形界面操作后的版本。

### SQL Server 实验一：数据库定义与交互式 SQL

目录：`sqlserver-learning/exp1/`

- `1.sql`：创建 `student` 数据库及 `students`（学号、姓名、性别、生日、身高、所在系）、`courses`（课程号、课程名、学时、学分、学期）、`sc`（学号、课程号、成绩）三张表；定义主键、外键（`sc` 参照 `students`、`courses`），并插入若干学生、课程、选课记录（含空成绩）。
- `2.sql`：13 项操作——10 条查询（条件查询、三表连接、`exists`/`not exists` 嵌套、`group by` 统计、`is null` 空值、按出生年份筛选等），以及 3 条更新（删除 `01` 开头的学生及其选课、插入两名新生、修改 CS-221 的学分与学时）。
- `3.sql`：5 道补充题——用 `case when` 按系统计男女生人数；成绩 90 分以上且修过编译原理/数据库/体系结构的学生；未修电子技术但修过数字电路/数字逻辑的学生数；`left join` 列出所有课程的选课成绩；建立视图 `AV` 求平均成绩最高的学生。
- `4.sql`：扩充题——建立先修课程表 `prereq(CNO, PRE_CNO)`（自参照外键），插入 CS-220 的先修课 CS-110，并查询有资格选修该课的学生。

### SQL Server 实验二：交互式 SQL 与数据库完整性约束

目录：`sqlserver-learning/exp2/`、`sqlserver-learning/lab-report/`

- `exp2/1.sql`：创建 `credits` 表（每个学生的累计学分 `sumcredit`、不及格门数 `nopass`）与 `Student_Grade` 视图（姓名、课程名、成绩）。
- `exp2/2.sql`：触发器实验——
  - `Upd_Credit`（`after insert` on `sc`）：选课记录插入后，自动重算该生已通过课程的学分和与不及格门数；
  - `Upd_StuView`（`instead of insert` on `Student_Grade`）：向视图插成绩时先校验学生、课程是否存在，再写入 `sc`；
  - `PK_SC`、`FK_SC_SNO`、`FK_SC_CNO`：用触发器自行实现主键去重和外键检查，违规时 `raiserror` 并回滚事务。
- `lab-report/实验二报告.tex`、`实验二报告.pdf`：实验二报告，内容包括实验目的、环境、库表结构与测试数据、13 项查询与更新、5 道补充题、先修课扩充题、数据库安全与完整性约束，并附运行截图。

### 课堂练习与笔记

- `practice/query.sql`：建表（`identity` 自增列、聚集主键）、约束等；
- `practice/query2.sql`：多表连接查询；
- `practice/query3.sql`：`INSERT` / `UPDATE` / `DELETE` 数据更新；
- `practice/cursor.sql`：游标的声明、打开、取数、关闭与释放；
- `notes/concept.md`、`notes/notes.md`：概念速记与分章课堂笔记。
