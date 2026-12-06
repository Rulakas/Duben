[![License](https://img.shields.io/github/license/Rulakas/duben)](./LICENSE)
[![Release](https://img.shields.io/github/v/release/Rulakas/duben)](https://github.com/Rulakas/duben/releases)
![Repo Size](https://img.shields.io/github/repo-size/Rulakas/duben)
![Last Commit](https://img.shields.io/github/last-commit/Rulakas/duben)
![Stars](https://img.shields.io/github/stars/Rulakas/duben)

# Duben 读本 — 中文 LaTeX 读本与文集排版模板
**A LaTeX Template for Chinese Textbooks and Literary Collections**

Duben（读本）是一款基于 XeLaTeX 的开源中文排版模板，设计灵感源于人教版高中语文教材，并结合现代书籍排版理念，适用于中文读本、语文教材、文学选集、散文集、同人文集及人文社科类出版物。

模板提供文章分组、分卷、目录、圈码脚注、篇末附记、引用材料和田野笔记等排版功能，兼顾纸质印刷与电子阅读需求。

## 使用
### 1. 准备环境

安装 TeX Live，解压项目，使用 XeLaTeX 编译。也可以使用线上编译环境，如[Texpage](https://www.texpage.com/)。

### 2. 编辑正文

打开 `main.tex`，参考以下示例：

```latex
\documentclass[numbered]{duben}

\begin{document}

\BookContents[目录]

\Article{篇名}{作者}

正文内容。\footnote{脚注内容。}

\section{小标题}

继续撰写正文。

\end{document}
```

### 3. 常用命令

| 命令 | 用途 |
| --- | --- |
| `\Article{篇名}{作者}` | 新建文章 |
| `\BookDivision{卷名}` | 分卷 |
| `\BookGroup{组名}` | 文章分组 |
| `\BookContents[目录]` | 生成目录 |
| `\KaiText{文字}` | 楷体文字 |
| `\footnote{注释}` | 圈码脚注 |
| `\Tailnote{文字}` | 篇末附记 |

### 4. 编译

在项目目录运行：

```bash
make
```

生成文件为 `build/main.pdf`。

运行 `make clean` 可清理编译文件。

默认使用 TeX Live 自带字体，不显示页码；添加 `numbered` 选项即可开启页码。

## 协议和版权说明
MIT；模板中不包含字体文件，需要的话可自行寻找下载。主要包括方正书宋简体、更纱黑体。

## 其他
生成式人工智能使用披露：和人工智能工具合作完成圈码脚注系统中的字体缺失对应字符时自动绘制替代圈码功能、目录中的标题脚注过滤功能。