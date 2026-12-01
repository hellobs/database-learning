#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""生成无人机仿真训练平台全局 ER 图。

er.svg  —— 源文件，Illustrator 可直接编辑（分组：连接线 / 联系 / 实体）
er.pdf  —— 由 cairosvg 转换，供 LaTeX 以 16cm 宽度插入

坐标单位 px，viewBox 0 0 1500 1220，画布宽度 16cm。
人员部分采用超类/子类联系：用户为超类，学员、教练、管理员为子类。
"""

import math
import sys

W, H = 1500, 1220
FONT = "Songti SC, STSong, SimSun, serif"

NAME_SIZE = 26
ATTR_SIZE = 21
ATTR_LH = 27
HEAD_PAD = 48

REL_W, REL_H = 104, 58

out = []


def add(s):
    out.append(s)


# ------------------------------------------------------------------ 实体
ENTITIES = {
    "user":    dict(cx=700,  cy=150,  w=220, name="用户",     attrs=["用户编号", "用户名", "密码", "真实姓名"]),
    "student": dict(cx=330,  cy=530,  w=200, name="学员",     attrs=["学员编号", "培训批次", "累计学时"]),
    "coach":   dict(cx=700,  cy=530,  w=200, name="教练",     attrs=["教练编号", "专业方向", "职称"]),
    "admin":   dict(cx=1070, cy=530,  w=200, name="管理员",   attrs=["管理员编号", "管理范围"]),
    "map":     dict(cx=100,  cy=810,  w=170, name="地图",     attrs=["地图编号", "地图名称", "场景类型"]),
    "mission": dict(cx=400,  cy=810,  w=170, name="任务",     attrs=["任务编号", "任务名称", "难度等级"]),
    "session": dict(cx=760,  cy=810,  w=210, name="训练会话", attrs=["会话编号", "开始时间", "完成状态"]),
    "review":  dict(cx=1120, cy=810,  w=200, name="教练评价", attrs=["评价编号", "评分", "评语"]),
    "metric":  dict(cx=150,  cy=1100, w=180, name="训练指标", attrs=["指标编号", "综合得分", "完成率"]),
    "sample":  dict(cx=470,  cy=1100, w=190, name="飞行采样点", attrs=["采样编号", "采样时刻", "飞行速度"]),
    "event":   dict(cx=800,  cy=1100, w=180, name="事件",     attrs=["事件编号", "事件时刻", "事件类型"]),
    "device":  dict(cx=1200, cy=1100, w=180, name="设备",     attrs=["设备编号", "设备类型", "型号"]),
}

for e in ENTITIES.values():
    e["h"] = HEAD_PAD + 18 + len(e["attrs"]) * ATTR_LH + 16
    e["x"] = e["cx"] - e["w"] / 2
    e["y"] = e["cy"] - e["h"] / 2


def L(k):
    return ENTITIES[k]["x"]


def R(k):
    return ENTITIES[k]["x"] + ENTITIES[k]["w"]


def T(k):
    return ENTITIES[k]["y"]


def B(k):
    return ENTITIES[k]["y"] + ENTITIES[k]["h"]


def CX(k):
    return ENTITIES[k]["cx"]


# ------------------------------------------------------------------ 联系位置
RELS = {
    "d_train": (515, 668, "受训"),
    "d_give":  (908, 680, "给出"),
    "d_def":   (250, 810, "定义"),
    "d_cont":  (570, 810, "包含"),
    "d_match": (942, 810, "对应"),
    "d_agg":   (425, 952, "汇总"),
    "d_coll":  (615, 952, "采集"),
    "d_gen":   (812, 952, "产生"),
    "d_use":   (1000, 944, "使用"),
}


# ------------------------------------------------------------------ 绘图工具
def line(p1, p2, width=1.4, dash=None):
    d = f' stroke-dasharray="{dash}"' if dash else ""
    add(f'<line x1="{p1[0]:.1f}" y1="{p1[1]:.1f}" x2="{p2[0]:.1f}" y2="{p2[1]:.1f}" '
        f'stroke="#000000" stroke-width="{width}"{d}/>')


def label(p, text, size=21):
    add(f'<text x="{p[0]:.1f}" y="{p[1]:.1f}" font-family="{FONT}" font-size="{size}" '
        f'text-anchor="middle" fill="#000000">{text}</text>')


def seg_label(p1, p2, f, text, side=-1, gap=15):
    x = p1[0] + f * (p2[0] - p1[0])
    y = p1[1] + f * (p2[1] - p1[1])
    dx, dy = p2[0] - p1[0], p2[1] - p1[1]
    n = math.hypot(dx, dy) or 1.0
    label((x + side * (-dy / n) * gap, y + side * (dx / n) * gap + 7), text)


def diamond(p, text):
    cx, cy = p
    pts = f"{cx},{cy - REL_H/2} {cx + REL_W/2},{cy} {cx},{cy + REL_H/2} {cx - REL_W/2},{cy}"
    add(f'<polygon points="{pts}" fill="#ffffff" stroke="#000000" stroke-width="1.5"/>')
    label((cx, cy + 7), text, 21)


def text_width(s, size):
    return sum(size if ord(c) > 127 else size * 0.56 for c in s)


def entity(key):
    e = ENTITIES[key]
    x, y, w, h = e["x"], e["y"], e["w"], e["h"]
    add(f'<g id="ent-{key}">')
    add(f'<rect x="{x:.1f}" y="{y:.1f}" width="{w:.1f}" height="{h:.1f}" rx="8" ry="8" '
        f'fill="#ffffff" stroke="#000000" stroke-width="1.6"/>')
    add(f'<text x="{e["cx"]}" y="{y + HEAD_PAD:.1f}" font-family="{FONT}" '
        f'font-size="{NAME_SIZE}" font-weight="bold" text-anchor="middle" '
        f'fill="#000000">{e["name"]}</text>')
    line((x + 20, y + HEAD_PAD + 16), (x + w - 20, y + HEAD_PAD + 16), 0.9, "4,4")
    for i, a in enumerate(e["attrs"]):
        ty = y + HEAD_PAD + 18 + (i + 1) * ATTR_LH - 7
        add(f'<text x="{e["cx"]}" y="{ty:.1f}" font-family="{FONT}" '
            f'font-size="{ATTR_SIZE}" text-anchor="middle" fill="#000000">{a}</text>')
        if i == 0:
            half = text_width(a, ATTR_SIZE) / 2
            line((e["cx"] - half, ty + 5), (e["cx"] + half, ty + 5), 1.3)
    add('</g>')


# ------------------------------------------------------------------ 连接线
add('<g id="connections">')

# 超类/子类：用户 —ISA△— 学员 / 教练 / 管理员
add('<g id="isa">')
line((CX("user"), B("user")), (700, 284))
add('<polygon points="700,284 654,346 746,346" fill="#ffffff" stroke="#000000" stroke-width="1.5"/>')
label((700, 338), "ISA", 17)
line((700, 346), (CX("student"), T("student")))
line((700, 346), (CX("coach"), T("coach")))
line((700, 346), (CX("admin"), T("admin")))
add('</g>')

# 学员 —受训— 训练会话
p_st = (CX("student"), B("student"))
d = RELS["d_train"]
line(p_st, (d[0], d[1] - REL_H / 2))
line((d[0], d[1] + REL_H / 2), (700, T("session")))
seg_label(p_st, (d[0], d[1] - REL_H / 2), 0.5, "1", -1, 14)
seg_label((700, T("session")), (d[0], d[1] + REL_H / 2), 0.35, "N", 1, 16)

# 教练 —给出— 教练评价
p_co = (CX("coach"), B("coach"))
d = RELS["d_give"]
line(p_co, (d[0], d[1] - REL_H / 2))
line((d[0], d[1] + REL_H / 2), (1020, 760))
seg_label(p_co, (d[0], d[1] - REL_H / 2), 0.5, "1", -1, 14)
seg_label((1020, 760), (d[0], d[1] + REL_H / 2), 0.32, "N", 1, 16)


def chain(k1, dk, k2, c1="1", c2="N"):
    dc = RELS[dk][:2]
    e1 = (R(k1), (T(k1) + B(k1)) / 2)
    e2 = (L(k2), (T(k2) + B(k2)) / 2)
    line(e1, (dc[0] - REL_W / 2, dc[1]))
    line((dc[0] + REL_W / 2, dc[1]), e2)
    seg_label(e1, (dc[0] - REL_W / 2, dc[1]), 0.5, c1, -1, 13)
    seg_label(e2, (dc[0] + REL_W / 2, dc[1]), 0.5, c2, -1, 13)


chain("map", "d_def", "mission")
chain("mission", "d_cont", "session")
chain("session", "d_match", "review")

# 训练会话 —训练指标 / 飞行采样点 / 事件
for dk, key, exit_dx, c2 in (("d_agg", "metric", -60, "1"),
                             ("d_coll", "sample", 0, "N"),
                             ("d_gen", "event", 60, "N")):
    dc = RELS[dk][:2]
    p_s = (CX("session") + exit_dx, B("session"))
    top = (dc[0], dc[1] - REL_H / 2)
    line(p_s, top)
    seg_label(p_s, top, 0.55, "1", -1, 14)
    bot = (dc[0], dc[1] + REL_H / 2)
    tgt = (ENTITIES[key]["cx"], T(key))
    line(bot, tgt)
    seg_label(bot, tgt, 0.6, c2, -1, 14)

# 训练会话 —使用— 设备
d = RELS["d_use"]
p_s = (R("session"), 860)
p_e = (1130, T("device"))
line(p_s, (d[0], d[1] - REL_H / 2))
line((d[0], d[1] + REL_H / 2), p_e)
seg_label(p_s, (d[0], d[1] - REL_H / 2), 0.5, "m", -1, 14)
seg_label(p_e, (d[0], d[1] + REL_H / 2), 0.5, "n", 1, 16)

add('</g>')

# ------------------------------------------------------------------ 联系
add('<g id="relationships">')
for key, (cx, cy, name) in RELS.items():
    add(f'<g id="rel-{key}">')
    diamond((cx, cy), name)
    add('</g>')
add('</g>')

# ------------------------------------------------------------------ 实体
add('<g id="entities">')
for k in ENTITIES:
    entity(k)
add('</g>')

svg = f'''<?xml version="1.0" encoding="UTF-8"?>
<svg xmlns="http://www.w3.org/2000/svg" width="16cm" height="13.01cm"
     viewBox="0 0 {W} {H}" version="1.1">
<title>无人机仿真训练平台全局 ER 图</title>
<desc>矩形为实体，菱形为联系，三角形为超类子类联系，实体框内列出主要属性。</desc>
<rect x="0" y="0" width="{W}" height="{H}" fill="#ffffff"/>
{chr(10).join(out)}
</svg>
'''

target = sys.argv[1] if len(sys.argv) > 1 else "er.svg"
with open(target, "w", encoding="utf-8") as f:
    f.write(svg)
print("written", target)
