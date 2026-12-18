// ---------------------------------------------------------
// 数学定理活页手札模板（无索引 · 纯原生 Typst · 零依赖）
// ---------------------------------------------------------

#let c-ink    = rgb("#18181b")   // 主墨色
#let c-body   = rgb("#27272a")   // 正文灰黑
#let c-muted  = rgb("#71717a")   // 辅助信息
#let c-rule   = rgb("#d4d4d8")   // 细分隔线
#let c-paper  = rgb("#f6f7f9")   // 表述区微底色
#let c-accent = rgb("#1b365d")   // 主强调色：普鲁士蓝
#let c-alert  = rgb("#9b2226")   // 反例标记色：暗绯红

#let font-serif = ("New Computer Modern", "Noto Serif CJK SC", "Source Han Serif SC", "Songti SC", "SimSun")
#let font-sans  = ("Inter", "Helvetica Neue", "Noto Sans CJK SC", "PingFang SC", "Microsoft YaHei")

#let thm-counter = counter("theorem")

// 两位补零（避免 Typst 中 display("01") 将 0 视为字面字符）
#let pad2(n) = if n < 10 { "0" + str(n) } else { str(n) }

// 无衬线眉题
#let eyebrow(label, color: c-accent, below: 4pt) = block(
  above: 0pt,
  below: below,
  sticky: true,
  text(
    font: font-sans,
    size: 7.3pt,
    weight: "semibold",
    fill: color,
    tracking: 0.08em,
    upper(label),
  ),
)

// 全局页面规则（无目录、无封面页）
#let theorem-notes(
  title: "数学定理手札",
  author: none,
  body,
) = {
  set document(
    title: title,
    author: if author != none { author } else { () },
  )
  set page(
    paper: "a4",
    margin: (x: 1.9cm, top: 1.6cm, bottom: 1.8cm),
    header: none,
    footer: context {
      let cur = counter(page).get().first()
      let total = counter(page).final().first()
      line(length: 100%, stroke: 0.4pt + c-rule)
      block(above: 5pt, grid(
        columns: (1fr, auto),
        text(font: font-sans, size: 7.2pt, fill: c-muted, tracking: 0.04em, title),
        text(font: font-sans, size: 7.2pt, fill: c-muted, [#pad2(cur) / #pad2(total)]),
      ))
    },
  )

  set text(font: font-serif, size: 9.6pt, fill: c-body, lang: "zh")
  set par(leading: 0.68em, justify: true)
  set list(indent: 0.4em, body-indent: 0.55em, spacing: 0.5em)
  set enum(indent: 0.4em, body-indent: 0.55em, spacing: 0.5em)
  show math.equation.where(block: true): set block(above: 0.65em, below: 0.65em)

  body
}

// 核心单元：定理活页
#let theorem(
  title,
  en: none,
  topic: none,             // 顶栏左：所属专题
  date: none,              // 顶栏右：整理日期
  number: auto,            // auto 自动递增；也可传 "3.2" 或 none 隐藏
  one-per-page: true,      // true: 一页一理；false: 连续排印
  statement: [],
  figure-slot: none,       // 传入图形后自动与「严格表述」并置
  figure-caption: none,
  figure-ratio: 0.94fr,    // 图示列相对宽度
  intuition: none,
  weapon-name: none,
  weapon-summary: none,
  counterexamples: (),     // 元素：(missing: "...", example: [...], why: [...])
  proof: none,
  prerequisites: (),
  connections: none,
) = {
  if one-per-page {
    pagebreak(weak: true)
  } else {
    v(18pt, weak: true)
  }

  let auto-num = number == auto
  if auto-num { thm-counter.step() }

  // 1. 版头（Masthead）
  block(breakable: false, above: 0pt, below: 10pt)[
    #grid(
      columns: (1fr, auto),
      align: left + horizon,
      text(font: font-sans, size: 7.3pt, fill: c-muted, tracking: 0.06em)[
        #if topic != none { topic } else { "THEOREM NOTE" }
      ],
      text(font: font-sans, size: 7.3pt, fill: c-muted, tracking: 0.03em)[
        #if date != none { date }
      ],
    )
    #block(above: 4pt, below: 8pt, line(length: 100%, stroke: 0.45pt + c-rule))

    #grid(
      columns: if number != none { (auto, 1fr) } else { (1fr,) },
      column-gutter: 11pt,
      align: left + horizon,
      ..(if number != none {
        (box(
          inset: (right: 11pt, y: 1pt),
          stroke: (right: 0.6pt + c-rule),
          text(
            font: font-sans,
            size: 20pt,
            weight: "medium",
            fill: c-accent,
            tracking: -0.02em,
            if auto-num { context pad2(thm-counter.get().first()) } else { str(number) },
          ),
        ),)
      } else { () }),
      stack(
        dir: ttb,
        spacing: 5.5pt,
        text(
          font: font-sans,
          size: 16.5pt,
          weight: "semibold",
          fill: c-ink,
          top-edge: "bounds",
          bottom-edge: "bounds",
          title,
        ),
        ..(if en != none {
          (text(
            font: font-serif,
            size: 9pt,
            style: "italic",
            fill: rgb("#52525b"),
            top-edge: "bounds",
            bottom-edge: "bounds",
            en,
          ),)
        } else { () }),
      ),
    )
    #block(above: 9pt, below: 0pt, line(length: 100%, stroke: 1.2pt + c-ink))
  ]

  // 2. 严格表述（有图时自动左右分栏）
  let stmt-block = block(
    width: 100%,
    breakable: false,
    fill: c-paper,
    stroke: (left: 2.5pt + c-accent),
    inset: (x: 11pt, y: 9pt),
  )[
    #eyebrow("严格表述 · Statement", color: c-accent, below: 5pt)
    #statement
  ]

  if figure-slot != none {
    block(breakable: false, above: 0pt, below: 10pt, grid(
      columns: (1.06fr, figure-ratio),
      column-gutter: 14pt,
      align: (top, top),
      stmt-block,
      block(width: 100%, inset: (top: 1pt))[
        #align(center, figure-slot)
        #if figure-caption != none {
          block(above: 4pt, below: 0pt)[
            #set par(leading: 0.55em, justify: false)
            #text(font: font-sans, size: 7.2pt, fill: c-muted, figure-caption)
          ]
        }
      ],
    ))
  } else {
    block(above: 0pt, below: 10pt, stmt-block)
  }

  // 3. 直觉 × 核心证明武器（无背景框，仅细竖线分栏）
  let has-intuition = intuition != none
  let has-weapon = weapon-name != none or weapon-summary != none

  if has-intuition or has-weapon {
    let left-col = if has-intuition [
      #eyebrow("几何 / 物理", color: c-accent, below: 4pt)
      #text(size: 9.1pt, intuition)
    ] else { none }

    let right-col = if has-weapon [
      #eyebrow("核心证明方法", color: c-accent, below: 4pt)
      #if weapon-name != none {
        text(size: 9.1pt, weight: "bold", fill: c-ink, weapon-name)
        if weapon-summary != none { [ — ] }
      }
      #if weapon-summary != none {
        text(size: 9.1pt, weapon-summary)
      }
    ] else { none }

    block(breakable: false, above: 0pt, below: 10pt)[
      #line(length: 100%, stroke: 0.4pt + c-rule)
      #block(above: 7pt, below: 7pt)[
        #if has-intuition and has-weapon {
          grid(
            columns: (1fr, 1fr),
            stroke: (x, _) => if x == 1 { (left: 0.45pt + c-rule) },
            inset: (x, _) => (
              left: if x == 0 { 0pt } else { 12pt },
              right: if x == 0 { 12pt } else { 0pt },
              y: 1pt,
            ),
            left-col,
            right-col,
          )
        } else if has-intuition { left-col } else { right-col }
      ]
      #line(length: 100%, stroke: 0.4pt + c-rule)
    ]
  }

  // 4. 边界条件与反例（标准三线表，无竖线）
  if counterexamples.len() > 0 {
    let total = counterexamples.len()
    block(breakable: false, above: 0pt, below: 10pt)[
      #eyebrow("边界条件与反例 · Counterexamples", color: c-alert, below: 4pt)
      #table(
        columns: (19%, 34%, 1fr),
        inset: (x: 6pt, y: 5.5pt),
        align: left + top,
        stroke: (_, y) => if y == 0 {
          (top: 0.9pt + c-ink, bottom: 0.5pt + c-ink)
        } else if y == total {
          (bottom: 0.9pt + c-ink)
        } else {
          (bottom: 0.35pt + c-rule)
        },
        table.header(
          text(font: font-sans, size: 7.7pt, weight: "semibold", fill: c-ink)[缺失条件],
          text(font: font-sans, size: 7.7pt, weight: "semibold", fill: c-ink)[典型反例],
          text(font: font-sans, size: 7.7pt, weight: "semibold", fill: c-ink)[失效机理],
        ),
        ..counterexamples.map(ce => (
          text(font: font-sans, size: 8.1pt, weight: "medium", fill: c-alert, ce.missing),
          text(size: 8.8pt, ce.example),
          text(size: 8.6pt, fill: c-body, if "why" in ce and ce.why != none { ce.why } else { [] }),
        )).flatten(),
      )
    ]
  }

  // 5. 证明主线（可自然跨页）
  if proof != none {
    block(breakable: true, width: 100%, above: 1pt, below: 10pt)[
      #eyebrow("证明主线 · Proof", color: c-ink, below: 5pt)
      #block(
        width: 100%,
        breakable: true,
        inset: (left: 11pt, right: 2pt, y: 1pt),
        stroke: (left: 1pt + c-rule),
      )[
        #proof
        #block(
          width: 100%,
          above: 6pt,
          below: 0pt,
          align(right, rect(width: 5.5pt, height: 5.5pt, stroke: 0.65pt + c-muted)),
        )
      ]
    ]
  }

  // 6. 底部注记：前置依赖与关联延伸
  if prerequisites.len() > 0 or connections != none {
    block(breakable: false, above: 6pt, below: 0pt)[
      #line(length: 100%, stroke: 0.4pt + c-rule)
      #block(above: 6pt, [
        #set par(leading: 0.58em)
        #if prerequisites.len() > 0 {
          text(font: font-sans, size: 7.5pt, weight: "semibold", fill: c-muted)[前置依赖 ]
          text(size: 8.3pt, fill: c-muted, prerequisites.join("  ·  "))
          if connections != none { v(3pt) }
        }
        #if connections != none {
          text(font: font-sans, size: 7.5pt, weight: "semibold", fill: c-muted)[关联延伸 ]
          text(size: 8.3pt, fill: c-muted, connections)
        }
      ])
    ]
  }
}