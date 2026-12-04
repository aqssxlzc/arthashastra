# 实利论 · 梵译中

《实利论》（Kauṭilīya Arthaśāstra）十五卷一百五十章的梵译中全书，逐节标〔书.章.节〕编号，附题解、校注、新增术语、译名对照表与底本说明。

**在线阅读：<https://aqssxlzc.github.io/arthashastra/>**

**下载 EPUB**：<https://github.com/aqssxlzc/arthashastra/releases/latest>（当前发行版 `v.1.0.0-20261205`）

## 内容

全书依 Kangle 校订本分为十五卷：

| 卷 | 题名 | 章 |
|---|---|---|
| 第一卷 | 调伏（vinaya） | 21 |
| 第二卷 | 国土建置与诸司职守 | 36 |
| 第三卷 | 法制 | 20 |
| 第四卷 | 拔除荆棘 | 13 |
| 第五卷 | 拔除荆棘（暗刑） | 6 |
| 第六卷 | 曼荼罗之本 | 2 |
| 第七卷 | 六策 | 18 |
| 第八卷 | 灾厄篇 | 5 |
| 第九卷 | 出征篇 | 7 |
| 第十卷 | 战阵篇 | 6 |
| 第十一卷 | 团体篇 | 1 |
| 第十二卷 | 使者与谋战 | 5 |
| 第十三卷 | 策反与密术 | 5 |
| 第十四卷 | 密法 | 4 |
| 第十五卷 | 论典之术 | 1 |

现有译稿按卷合并为 12 个文件（第二卷分上下，第五、六卷合卷，第八至第十五卷按相邻卷合并），站点按此分页；正文编号仍逐节保留。

体例：

- 逐节译出，句末标〔书.章.节〕，保留底本于节号后所附的字母后缀（如 1.1.3a），不并、不改；
- 校注记录底本讹字、异读与句读疑难；无问题则不设校注；
- 附译名对照表与底本说明。

## 底本

- **正文**：GRETIL《Kauṭilīya Arthaśāstra》，Kangle 校订本（University of Bombay, 1969）。
- **数据**：Tokunaga 1992 录入，京都 Joint Seminar 1993 校。
- **编号**：Kangle「书.章.节」。底本复合词以点号分写（`artha.mūla`），外连音作 `^`（`artha^eva`）。

底本的电子本声明学术用途免费、商业用途须获授权，详见 `sources.md`。原典本身属公有领域。

## 仓库结构

```
zh/               中文译稿（按卷合并，实利论-01…14-15）
build/packets/    各章工作包（梵文原文，150 章）
build/normalized/ 标题层级归一后的稿
txt/              可用底本文本
src/              底本原始电子本（XML／TXT）
tools/            归一、合并、站点生成脚本
docs/             生成的在线阅读站（GitHub Pages 发布目录）
dist/             合并全文与 EPUB
fonts/            网页与 EPUB 用字体
BRIEF.md          译例与工作说明
sources.md        底本、编号与许可
glossary.md       全书统一译名表
```

本仓库自 `trivarga`（三要文献合集）拆出，只收《实利论》。

## 构建

### 在线阅读站

依赖 Python 3 与 [Python-Markdown](https://python-markdown.github.io/)：

```bash
python -m venv .venv
. .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install markdown
python tools/build_site.py .
```

生成 `docs/`：首页、12 个卷页、译名表、底本说明、全帙与站点地图。

### EPUB

`tools/build_book.sh` 先归一标题层级，再合并各卷并调用 pandoc 生成 `dist/实利论.epub`。

## 版权

梵文原典为公有领域文献。中文译文、校注、新增术语及本仓库的构建代码，著作权归译者与项目作者所有。底本电子本的许可见 `sources.md`。
