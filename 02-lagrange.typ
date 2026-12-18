#import "template/template.typ": theorem-notes, theorem, c-accent, c-alert, c-muted, font-sans

#show: theorem-notes.with(title: "数学定理手札")

// 原生矢量绘图：f(x) = 5 - 4/x 在 [1, 4] 上的几何验证（ξ = 2，非中点 2.5）
#let mvt-figure() = {
  let sx = 1.25cm
  let sy = 0.66cm
  let ox = 1.05cm
  let oy = 3.55cm
  let W  = 7.20cm
  let H  = 4.10cm

  let pt(x, y) = (ox + x * sx, oy - y * sy)
  let f(x) = 5.0 - 4.0 / x
  let seg(x1, y1, x2, y2, st) = {
    place(top + left, line(start: pt(x1, y1), end: pt(x2, y2), stroke: st))
  }
  let dot(x, y, fill: c-accent, r: 2.3pt) = {
    let (px, py) = pt(x, y)
    place(top + left, dx: px - r, dy: py - r, circle(radius: r, fill: fill, stroke: 0.8pt + white))
  }
  let lbl(x, y, body, dx: 0pt, dy: 0pt) = {
    let (px, py) = pt(x, y)
    place(top + left, dx: px + dx, dy: py + dy, text(size: 7.2pt, fill: rgb("#3f3f46"), body))
  }

  let c-axis     = rgb("#52525b")
  let st-axis    = 0.65pt + c-axis
  let st-grid    = (paint: rgb("#a1a1aa"), thickness: 0.45pt, dash: "dotted")
  let st-curve   = (paint: c-accent, thickness: 1.45pt, cap: "round")
  let st-secant  = (paint: rgb("#52525b"), thickness: 0.95pt, dash: "dashed")
  let st-tangent = (paint: c-alert, thickness: 1.05pt)

  let (xax, xay) = pt(4.55, 0)
  let (yax, yay) = pt(0, 4.65)

  let canvas = box(width: W, height: H, {
    // 坐标轴与箭头
    seg(-0.22, 0, 4.55, 0, st-axis)
    place(top + left, dx: xax - 4.4pt, dy: xay - 1.8pt,
      polygon(fill: c-axis, stroke: none, (4.4pt, 1.8pt), (0pt, 0pt), (0pt, 3.6pt)))

    seg(0, -0.22, 0, 4.65, st-axis)
    place(top + left, dx: yax - 1.8pt, dy: yay,
      polygon(fill: c-axis, stroke: none, (1.8pt, 0pt), (0pt, 4.4pt), (3.6pt, 4.4pt)))

    // 投影虚线
    seg(1, 0, 1, 1, st-grid)
    seg(0, 1, 1, 1, st-grid)
    seg(2, 0, 2, 3, st-grid)
    seg(0, 3, 2, 3, st-grid)
    seg(4, 0, 4, 4, st-grid)
    seg(0, 4, 4, 4, st-grid)

    // 割线 AB（y = x）与切线（于 ξ = 2，y = x + 1）
    seg(0.60, 0.60, 4.35, 4.35, st-secant)
    seg(0.95, 1.95, 3.35, 4.35, st-tangent)

    // 函数曲线采样
    let n = 80
    let x0 = 0.85
    let h = (4.35 - x0) / n
    for i in range(n) {
      let xa = x0 + i * h
      let xb = xa + h
      seg(xa, f(xa), xb, f(xb), st-curve)
    }

    // 关键点
    dot(1, 1, fill: rgb("#3f3f46"))
    dot(4, 4, fill: rgb("#3f3f46"))
    dot(2, 3, fill: c-alert, r: 2.6pt)

    // 标注
    lbl(0, 0, [$O$], dx: -9pt, dy: 2pt)
    lbl(4.55, 0, [$x$], dx: 3pt, dy: -4pt)
    lbl(0, 4.65, [$y$], dx: -2.5pt, dy: -9pt)

    lbl(1, 0, [$a=1$], dx: -10pt, dy: 3pt)
    lbl(2, 0, [$xi=2$], dx: -10pt, dy: 3pt)
    lbl(4, 0, [$b=4$], dx: -10pt, dy: 3pt)

    lbl(0, 1, [$f(a)$], dx: -20pt, dy: -3.5pt)
    lbl(0, 3, [$f(xi)$], dx: -20pt, dy: -3.5pt)
    lbl(0, 4, [$f(b)$], dx: -20pt, dy: -3.5pt)

    lbl(1, 1, [*$A$*], dx: 5pt, dy: 2pt)
    lbl(2, 3, [*$C$*], dx: -11pt, dy: -11pt)
    lbl(4, 4, [*$B$*], dx: 5pt, dy: 3pt)
  })

  let legend-item(color, body, dash: none) = {
    let st = if dash != none {
      (paint: color, thickness: 1.2pt, dash: dash)
    } else {
      (paint: color, thickness: 1.2pt)
    }
    box(inset: (bottom: 2.2pt), line(length: 11pt, stroke: st))
    h(3pt)
    text(font: font-sans, size: 6.8pt, fill: c-muted, body)
  }

  block(above: 0pt, below: 0pt)[
    #align(center, canvas)
    #block(above: 1pt, below: 0pt, align(center)[
      #legend-item(c-accent, [$y = 5 - 4 / x$])
      #h(10pt)
      #legend-item(rgb("#52525b"), [割线 $A B$], dash: "dashed")
      #h(10pt)
      #legend-item(c-alert, [切线（$xi = 2$）])
    ])
  ]
}

#theorem(
  "拉格朗日中值定理",
  en: "Lagrange's Mean Value Theorem",
  topic: "微分中值定理 · 实分析",
  number: "02", // 合并进 main.typ 时可改为 auto
  statement: [
    设函数 $f : [a, b] -> RR$（$a < b$）满足：
    1. *(i) 闭区间连续：* $f in C[a, b]$；
    2. *(ii) 开区间可导：* $f$ 在 $(a, b)$ 上可导。

    则至少存在一点 $xi in (a, b)$，使得
    $ f'(xi) = (f(b) - f(a)) / (b - a). $
  ],
  figure-slot: mvt-figure(),
  figure-caption: [在 $[1, 4]$ 上，$f'(x) = 4 / x^2 = 1$ 解得 $xi = 2 = sqrt(a b)$，并非区间中点 $2.5$。],
  intuition: [
    当 $f(a) = f(b)$ 时，结论退化为 $f'(xi) = 0$（即 Rolle 中值定理是 Lagrange 的特殊形式）。两者只差“端点等高”这一条件，几何上减去割线高度即可将倾斜端点拉平。
  ],
  weapon-name: "化归罗尔（两种构造）",
  weapon-summary: [方法 $F_1$ 直接减去两端割线高度；方法 $F_2$ 由目标式 $f'(x) - k$ 作不定积分逆推辅助函数，两条路径得到同一个 $F(x)$。],
  proof: [
    *方法 1（$F_1$：割线几何构造与证明 A）*

    过点 $A(a, f(a))$ 且斜率为 $k = (f(b) - f(a)) / (b - a)$ 的割线方程为
    $ L(x) = k(x - a) + f(a) = (f(b) - f(a)) / (b - a) dot.c (x - a) + f(a). $
    直接减去割线高度，构造辅助函数 $F(x) = f(x) - L(x) = f(x) - (f(b) - f(a)) / (b - a) dot.c (x - a) - f(a)$。验证端点值：
    $ F(a) &= f(a) - k dot.c (a - a) - f(a) = 0, \
      F(b) &= f(b) - ((f(b) - f(a))(b - a)) / (b - a) - f(a) = f(b) - f(b) + f(a) - f(a) = 0. $
    因此 $F(x)$ 满足：① 在 $[a, b]$ 上连续；② 在 $(a, b)$ 上可导；③ $F(a) = F(b) = 0$。由罗尔定理，至少存在 $xi in (a, b)$ 使 $F'(xi) = 0$。逐项求导得
    $ F'(x) &= [f(x) - f(a) - (f(b) - f(a)) / (b - a) dot.c (x - a)]' \
            &= [f(x)]' - [f(a)]' - [(f(b) - f(a)) / (b - a) dot.c (x - a)]' \
            &= f'(x) - 0 - (f(b) - f(a)) / (b - a) dot.c (x - a)' = f'(x) - (f(b) - f(a)) / (b - a). $
    代入 $x = xi$，由 $F'(xi) = 0$ 即得 $f'(xi) - (f(b) - f(a)) / (b - a) = 0$，故
    $ f'(xi) = (f(b) - f(a)) / (b - a). $

    #block(above: 7pt, below: 0pt)[
      *方法 2（$F_2$：微积分 / 微分方程逆推构造）*

      目标是证明存在 $xi in (a, b)$ 使 $f'(xi) - (f(b) - f(a)) / (b - a) = 0$。启发式地对左端作不定积分：
      $ integral [f'(x) - (f(b) - f(a)) / (b - a)] dif x
        &= integral f'(x) dif x - integral (f(b) - f(a)) / (b - a) dif x \
        &= f(x) + C_1 - ((f(b) - f(a)) / (b - a) integral 1 dif x) \
        &= f(x) + C_1 - ((f(b) - f(a)) / (b - a) dot.c x + C_2) \
        &= f(x) - (f(b) - f(a)) / (b - a) dot.c x + C, $
      其中 $C = C_1 - C_2$。设 $F(x) = f(x) - (f(b) - f(a)) / (b - a) dot.c x + C$，则端点满足
      $ F(b) - F(a) &= [f(b) - (f(b) - f(a)) / (b - a) dot.c b + C] - [f(a) - (f(b) - f(a)) / (b - a) dot.c a + C] \
                    &= f(b) - (f(b) - f(a)) / (b - a) dot.c b + C - f(a) + (f(b) - f(a)) / (b - a) dot.c a - C \
                    &= [f(b) - f(a)] - [(f(b) - f(a)) / (b - a) dot.c (b - a)] = 0. $
      可见对*任意*常数 $C$ 都有 $F(b) = F(a)$，直接验证即知 $F$ 满足罗尔定理条件。若进一步取 $C$ 使 $F(a) = 0$，即
      $ f(a) - (f(b) - f(a)) / (b - a) dot.c a + C = 0 quad ==> quad C = a dot.c (f(b) - f(a)) / (b - a) - f(a), $
      代回得 $F(x) = f(x) - (f(b) - f(a)) / (b - a) dot.c x - f(a) + (f(b) - f(a)) / (b - a) dot.c a = f(x) - f(a) - (f(b) - f(a)) / (b - a) (x - a)$，同样还原出方法 1 的辅助函数。
    ]
  ],
  prerequisites: ("Rolle 中值定理", "Weierstrass 极值定理", "Fermat 定理"),
  connections: [
    *与 Rolle 定理的关系：* Rolle 中值定理是 Lagrange 中值定理当 $f(a) = f(b)$ 时的特例，而证明 Lagrange 定理又反过来依靠构造辅助函数化归至 Rolle 定理。
    *关于方法 2 的严谨性：* 不定积分仅作“逆推寻找辅助函数”的启发式工具；正式论证时只需直接对 $F(x)$ 求导验证 $F'(x) = f'(x) - k$，从而避免隐含“$f'$ 可积”的额外假设。
  ],
)