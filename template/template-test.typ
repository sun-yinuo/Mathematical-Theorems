#import "template.typ": theorem-notes, theorem, c-accent, c-alert, c-muted, font-sans

#show: theorem-notes.with(title: "数学定理手札")

// 原生矢量绘图：f(x) = 5 - 4/x 在 [1, 4] 上的几何验证
#let mvt-figure() = {
  let sx = 1.25cm
  let sy = 0.76cm
  let ox = 1.05cm
  let oy = 4.10cm
  let W  = 7.20cm
  let H  = 4.75cm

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
    place(top + left, dx: px + dx, dy: py + dy, text(size: 7.4pt, fill: rgb("#3f3f46"), body))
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
    // 坐标轴与实心箭头（局部坐标偏移避免 polygon 包围盒原点差异）
    seg(-0.22, 0, 4.55, 0, st-axis)
    place(top + left, dx: xax - 4.6pt, dy: xay - 1.9pt,
      polygon(fill: c-axis, stroke: none, (4.6pt, 1.9pt), (0pt, 0pt), (0pt, 3.8pt)))

    seg(0, -0.22, 0, 4.65, st-axis)
    place(top + left, dx: yax - 1.9pt, dy: yay,
      polygon(fill: c-axis, stroke: none, (1.9pt, 0pt), (0pt, 4.6pt), (3.8pt, 4.6pt)))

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
    lbl(0, 4.65, [$y$], dx: -2.5pt, dy: -10pt)

    lbl(1, 0, [$a=1$], dx: -10pt, dy: 4pt)
    lbl(2, 0, [$xi=2$], dx: -10pt, dy: 4pt)
    lbl(4, 0, [$b=4$], dx: -10pt, dy: 4pt)

    lbl(0, 1, [$f(a)$], dx: -21pt, dy: -4pt)
    lbl(0, 3, [$f(xi)$], dx: -21pt, dy: -4pt)
    lbl(0, 4, [$f(b)$], dx: -21pt, dy: -4pt)

    lbl(1, 1, [*$A$*], dx: 5pt, dy: 2pt)
    lbl(2, 3, [*$C$*], dx: -11pt, dy: -12pt)
    lbl(4, 4, [*$B$*], dx: 5pt, dy: 4pt)
  })

  let legend-item(color, body, dash: none) = {
    let st = if dash != none {
      (paint: color, thickness: 1.25pt, dash: dash)
    } else {
      (paint: color, thickness: 1.25pt)
    }
    box(inset: (bottom: 2.2pt), line(length: 11pt, stroke: st))
    h(3pt)
    text(font: font-sans, size: 7pt, fill: c-muted, body)
  }

  block(above: 0pt, below: 0pt)[
    #align(center, canvas)
    #block(above: 2pt, below: 0pt, align(center)[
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
  date: "2026-12-18",
  statement: [
    设函数 $f : [a, b] -> RR$（$a < b$）满足：
    1. *闭区间连续：* $f in C[a, b]$；
    2. *开区间可导：* $f$ 在 $(a, b)$ 内处处可导。

    则至少存在一点 $xi in (a, b)$，使得
    $ f'(xi) = (f(b) - f(a)) / (b - a), $
    即 $f(b) - f(a) = f'(xi)(b - a)$。
  ],
  figure-slot: mvt-figure(),
  figure-caption: [在 $[1, 4]$ 上，$f'(x) = 4 / x^2 = 1$ 解得 $xi = 2 = sqrt(a b)$，并非区间中点 $2.5$。],
  intuition: [
    一段连续光滑的行程中，必有某瞬间其瞬时速度等于全程平均速度；几何上将连接两端的割线 $A B$ 平行推移，它一定会在区间内部某一点与曲线相切。
  ],
  weapon-name: "减去割线，化归罗尔",
  weapon-summary: [构造辅助函数 $g(x) = f(x) - L(x)$ 度量曲线相对割线的竖直偏差，将两端点拉平至 $g(a) = g(b) = 0$，直接收割罗尔定理。],
  counterexamples: (
    (
      missing: "闭区间连续性",
      example: [$f(x) = cases(0 & x in [0, 1), 1 & x = 1)$（$[0, 1]$）],
      why: [在 $(0, 1)$ 上 $f'(x) equiv 0$，但平均斜率为 $1 != 0$，不存在满足等式的 $xi$。],
    ),
    (
      missing: "开区间可导性",
      example: [$f(x) = abs(x)$（$[-1, 1]$）],
      why: [满足连续且平均斜率为 $0$，但在 $x = 0$ 尖点不可导，其余位置导数恒为 $plus.minus 1$。],
    ),
    (
      missing: "值域为一维 R",
      example: [$f(t) = (cos t, sin t)$（$[0, 2 pi]$）],
      why: [无穷光滑且 $f(2 pi) = f(0)$，但 $norm(f'(t)) equiv 1 != 0$；向量情形只能退化为中值不等式。],
    ),
  ),
  proof: [
    写出连接端点 $A(a, f(a))$ 与 $B(b, f(b))$ 的割线方程：
    $ L(x) = f(a) + (f(b) - f(a)) / (b - a)(x - a). $

    构造辅助函数 $g(x) = f(x) - L(x)$，逐条核对罗尔定理的前提：
    - *闭区间连续：* $f in C[a, b]$ 且一次函数 $L$ 连续，故 $g in C[a, b]$；
    - *开区间可导：* 在 $(a, b)$ 内，$g$ 可导且 $g'(x) = f'(x) - (f(b) - f(a)) / (b - a)$；
    - *端点值相等：* 代入得 $g(a) = 0$ 且 $g(b) = f(b) - f(a) - (f(b) - f(a)) = 0$。

    由罗尔定理，至少存在一点 $xi in (a, b)$ 使 $g'(xi) = 0$，即
    $ f'(xi) = (f(b) - f(a)) / (b - a). $
  ],
  prerequisites: ("罗尔定理", "费马引理", "最值定理"),
  connections: [
    *端点无需可导：* 如 $f(x) = sqrt(x)$ 在 $[0, 1]$ 上于 $0$ 点导数发散，定理仍在 $xi = 1/4$ 处成立。
    *向上推广：* 行列式版辅助函数即得柯西中值定理；提高阶数改用多项式逼近即通向泰勒定理。
    *向下应用：* 导数符号判单调性、导数有界控利普希茨常数（$|f(x) - f(y)| <= M |x - y|$）的直接桥梁。
  ],
)