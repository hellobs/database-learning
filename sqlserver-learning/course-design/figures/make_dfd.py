#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""生成训练数据管理系统的第一层数据流图。

dfd.svg —— 源文件，Illustrator 可直接编辑
dfd.pdf —— 由 cairosvg 转换，供 LaTeX 以 16cm 宽度插入

画布 1500×1000，单位 px。
"""

import math
import sys

W, H = 1500, 880
FONT = "Songti SC, STSong, SimSun, serif"

NAME_SIZE = 24
TAG_SIZE = 17

EW, EH = 200, 78
PW, PH = 210, 92
SW, SH = 210, 84

out = []


def add(s):
    out.append(s)


ENTITIES = {
    "student": (170, 110, "学员"),
    "coach":   (510, 110, "教练"),
    "admin":   (850, 110, "管理员"),
    "sim":     (1330, 110, "仿真平台"),
}

PROCS = {
    "p1": (170, 430, "P1", "登录验证"),
    "p2": (470, 430, "P2", "训练会话控制"),
    "p4": (760, 430, "P4", "查询统计"),
    "p3": (1030, 430, "P3", "采样数据入库"),
    "p5": (1310, 430, "P5", "基础数据维护"),
}

STORES = {
    "d1": (170, 780, "D1", "人员"),
    "d2": (470, 780, "D2", "指标与评价"),
    "d3": (760, 780, "D3", "训练数据"),
    "d4": (1310, 780, "D4", "资源"),
}


def line(p1, p2, arrow=True, width=1.4):
    ax = ' marker-end="url(#arrow)"' if arrow else ""
    add(f'<line x1="{p1[0]:.1f}" y1="{p1[1]:.1f}" x2="{p2[0]:.1f}" y2="{p2[1]:.1f}" '
        f'stroke="#000000" stroke-width="{width}"{ax}/>')


def label(p, text, size=21):
    add(f'<text x="{p[0]:.1f}" y="{p[1]:.1f}" font-family="{FONT}" font-size="{size}" '
        f'text-anchor="middle" fill="#000000">{text}</text>')


def flow_label(p, text, size=18):
    w = len(text) * size * 1.0 + 14
    add(f'<rect x="{p[0]-w/2:.1f}" y="{p[1]-size-2:.1f}" width="{w:.1f}" height="{size+10:.1f}" '
        f'fill="#ffffff"/>')
    add(f'<text x="{p[0]:.1f}" y="{p[1]+4:.1f}" font-family="{FONT}" font-size="{size}" '
        f'text-anchor="middle" fill="#000000">{text}</text>')


def entity(key):
    cx, cy, name = ENTITIES[key]
    x, y = cx - EW / 2, cy - EH / 2
    add(f'<g id="ent-{key}">')
    add(f'<rect x="{x:.1f}" y="{y:.1f}" width="{EW}" height="{EH}" fill="#ffffff" '
        f'stroke="#000000" stroke-width="1.7"/>')
    label((cx, cy + 8), name, NAME_SIZE)
    add('</g>')


def process(key):
    cx, cy, tag, name = PROCS[key]
    x, y = cx - PW / 2, cy - PH / 2
    add(f'<g id="proc-{key}">')
    add(f'<rect x="{x:.1f}" y="{y:.1f}" width="{PW}" height="{PH}" rx="16" ry="16" '
        f'fill="#ffffff" stroke="#000000" stroke-width="1.7"/>')
    add(f'<text x="{x+18:.1f}" y="{y+26:.1f}" font-family="{FONT}" font-size="{TAG_SIZE}" '
        f'fill="#000000">{tag}</text>')
    label((cx, cy + 16), name, NAME_SIZE - 2)
    add('</g>')


def store(key):
    cx, cy, tag, name = STORES[key]
    x, y = cx - SW / 2, cy - SH / 2
    add(f'<g id="store-{key}">')
    add(f'<rect x="{x:.1f}" y="{y:.1f}" width="{SW}" height="{SH}" fill="#ffffff" '
        f'stroke="#000000" stroke-width="1.7"/>')
    add(f'<line x1="{x+36:.1f}" y1="{y:.1f}" x2="{x+36:.1f}" y2="{y+SH:.1f}" '
        f'stroke="#000000" stroke-width="1.7"/>')
    label((x + 18, cy + 8), tag, TAG_SIZE)
    label((cx + 20, cy + 8), name, NAME_SIZE - 2)
    add('</g>')


def ebot(k):
    return (ENTITIES[k][0], ENTITIES[k][1] + EH / 2)


def ptop(k, dx=0):
    return (PROCS[k][0] + dx, PROCS[k][1] - PH / 2)


def pbot(k, dx=0):
    return (PROCS[k][0] + dx, PROCS[k][1] + PH / 2)


def pleft(k):
    return (PROCS[k][0] - PW / 2, PROCS[k][1])


def pright(k):
    return (PROCS[k][0] + PW / 2, PROCS[k][1])


def stop(k, dx=0):
    return (STORES[k][0] + dx, STORES[k][1] - SH / 2)


# ------------------------------------------------------------------ 数据流
add('<g id="flows">')

# 中线上放标签
def on_line(p1, p2, f, text, side=-1, gap=22):
    x = p1[0] + f * (p2[0] - p1[0])
    y = p1[1] + f * (p2[1] - p1[1])
    dx, dy = p2[0] - p1[0], p2[1] - p1[1]
    n = math.hypot(dx, dy) or 1.0
    flow_label((x + side * (-dy / n) * gap, y + side * (dx / n) * gap + 6), text)


# 三类人员登录
for k, dx, f, side in (("student", -10, 0.22, -1), ("coach", 20, 0.22, -1), ("admin", 55, 0.26, -1)):
    a, b = ebot(k), ptop("p1", dx)
    line(a, b)
    on_line(a, b, f, "账号密码", side)

# 学员 / 教练 进入训练
a, b = (205, 149), ptop("p2", -30)
line(a, b); on_line(a, b, 0.55, "训练请求")
a, b = (540, 149), ptop("p2", 40)
line(a, b); on_line(a, b, 0.45, "评价")

# 学员查询
a, b = (140, 149), ptop("p4", -40)
line(a, b); on_line(a, b, 0.55, "查询条件")

# 管理员维护
a, b = (880, 149), ptop("p5", -20)
line(a, b); on_line(a, b, 0.5, "维护请求")

# 仿真平台：数据上行、控制下行
a, b = (1300, 149), ptop("p3", -20)
line(a, b); on_line(a, b, 0.5, "飞行数据")
a, b = (540, 384), (1250, 152)
line(a, b); on_line(a, b, 0.42, "启动/停止", 1, 14)

# 处理与存储
line(pbot("p1"), stop("d1"))
line(pbot("p2", -40), stop("d2", -40))
line(pbot("p2", 60), stop("d3", -60))
line(pbot("p3", -30), stop("d3", 55))
line(stop("d3", 0), ptop("p4", 30))
line(stop("d2", 40), ptop("p4", -50))
line(pbot("p5"), stop("d4"))

add('</g>')

# ------------------------------------------------------------------ 图形
add('<g id="entities">')
for k in ENTITIES:
    entity(k)
add('</g>')

add('<g id="processes">')
for k in PROCS:
    process(k)
add('</g>')

add('<g id="stores">')
for k in STORES:
    store(k)
add('</g>')

svg = f'''<?xml version="1.0" encoding="UTF-8"?>
<svg xmlns="http://www.w3.org/2000/svg" width="16cm" height="9.39cm"
     viewBox="0 0 {W} {H}" version="1.1">
<title>训练数据管理数据流图</title>
<defs>
  <marker id="arrow" viewBox="0 0 10 10" refX="10" refY="5" markerWidth="7" markerHeight="7"
          orient="auto-start-reverse">
    <path d="M 0 0 L 10 5 L 0 10 z" fill="#000000"/>
  </marker>
</defs>
<rect x="0" y="0" width="{W}" height="{H}" fill="#ffffff"/>
{chr(10).join(out)}
</svg>
'''

target = sys.argv[1] if len(sys.argv) > 1 else "dfd.svg"
with open(target, "w", encoding="utf-8") as f:
    f.write(svg)
print("written", target)
