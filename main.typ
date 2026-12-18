#import "@preview/theorion:0.6.0": *
#import cosmos.fancy: *
#import "utils/utils.typ": note-cover
#show: show-theorion

// 配置
//// 标题标号

#show link: set text(fill: blue)

#set heading(numbering: (..nums) => {
    let values = nums.pos()
    values.at(0) -= 1
    numbering("1.1", ..values)
})
//// 中文字体
#show regex("\\p{Han}+"): it => text(font: "LXGW WenKai Mono", it)
#set text(lang: "zh")

// #set par(first-line-indent: 1em, justify: true) // 自然段空格
//// 数学公式居中
#show math.equation.where(block: true): eq => block(
    width: 100%,
    align(center, eq),
)

// 使用QED符号
#set-qed-symbol[#math.qed]

// 笔记内容
//// 封面
#note-cover(
    title: "抽象代数笔记",
    subtitle: "Note to 《A First Course in Abstract Algebra》by John B. Fraleigh",
    author: "zdWang04",
    date: [2026年12月18日],
)

//// 目录
#outline(title: "目录")
#pagebreak()

//// 正文
#include "contents/chapters/chapter00.typ"
#include "contents/chapters/chapter01.typ"


//// 附录
#include "contents/appendix/appendixA.typ"
#include "contents/appendix/appendixB.typ"
