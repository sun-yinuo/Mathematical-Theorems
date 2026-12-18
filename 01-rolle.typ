#import "template/template.typ": theorem-notes, theorem, c-accent, c-alert, c-muted, font-sans

#show: theorem-notes.with(title: "数学定理手札")

// 主示意图：f(x) = 1 + 0.5 (x - 1)^2 (4 - x) 在 [1, 4] 上的几何验证（ξ = 3，非中点 2.5）
#let rolle-figure() = {
  let sx = 1.13cm
  let sy = 0.80cm
  let ox = 1.42cm
  let oy = 3.15cm
  let W  = 7.15cm
  let H  = 3.65cm

  let pt(x, y) = (ox + x * sx, oy - y * sy)
  let f(x) = 1.0 + 0.5 * (x - 1.0) * (x - 1.0) * (4.0 - x)
  let seg(x1, y1, x2, y2, st) = {
    place(top + left, line(start: pt(x1, y1), end: pt(x2, y2), stroke: st))
  }
  let dot(x, y, fill: c-accent, r: 2.3pt) = {
    let (px, py) = pt(x, y)
    place(top + left, dx: px - r, dy: py - r, circle(radius: r, fill: fill, stroke: 0.8pt + white))
  }
  let lbl(x, y, body, dx: 0pt, dy: 0pt, size: 7.2pt) = {
    let (px, py) = pt(x, y)
    place(top + left, dx: px + dx, dy: py + dy, text(size: size, fill: rgb("#3f3f46"), body))
  }

  let c-axis     = rgb("#52525b")
  let st-axis    = 0.65pt + c-axis
  let st-grid    = (paint: rgb("#a1a1aa"), thickness: 0.45pt, dash: "dotted")
  let st-curve   = (paint: c-accent, thickness: 1.45pt, cap: "round")
  let st-level   = (paint: rgb("#52525b"), thickness: 0.9pt, dash: "dashed")
  let st-tangent = (paint: c-alert, thickness: 1.05pt)

  let (xax, xay) = pt(4.52, 0)
  let (yax, yay) = pt(0, 3.60)

  let canvas = box(width: W, height: H, {
    // 坐标轴与箭头
    seg(-0.20, 0, 4.52, 0, st-axis)
    place(top + left, dx: xax - 4.4pt, dy: xay - 1.8pt,
      polygon(fill: c-axis, stroke: none, (4.4pt, 1.8pt), (0pt, 0pt), (0pt, 3.6pt)))

    seg(0, -0.20, 0, 3.60, st-axis)
    place(top + left, dx: yax - 1.8pt, dy: yay,
      polygon(fill: c-axis, stroke: none, (1.8pt, 0pt), (0pt, 4.4pt), (3.6pt, 4.4pt)))

    // 投影虚线
    seg(1, 0, 1, 1, st-grid)
    seg(3, 0, 3, 3, st-grid)
    seg(0, 3, 3, 3, st-grid)
    seg(4, 0, 4, 1, st-grid)

    // 端点等高线 y = f(a) = f(b) 与中值点水平切线
    seg(0.0, 1.0, 4.30, 1.0, st-level)
    seg(2.05, 3.0, 3.92, 3.0, st-tangent)

    // 函数曲线采样
    let n = 80
    let x0 = 0.55
    let h = (4.08 - x0) / n
    for i in range(n) {
      let xa = x0 + i * h
      let xb = xa + h
      seg(xa, f(xa), xb, f(xb), st-curve)
    }

    // 关键点
    dot(1, 1, fill: rgb("#3f3f46"))
    dot(4, 1, fill: rgb("#3f3f46"))
    dot(3, 3, fill: c-alert, r: 2.6pt)

    // 标注
    lbl(0, 0, [$O$], dx: -9pt, dy: 2pt)
    lbl(4.52, 0, [$x$], dx: 3pt, dy: -4pt)
    lbl(0, 3.60, [$y$], dx: -2.5pt, dy: -9pt)

    lbl(1, 0, [$a$], dx: -2.5pt, dy: 3pt)
    lbl(3, 0, [$xi$], dx: -2.5pt, dy: 3pt)
    lbl(4, 0, [$b$], dx: -2.5pt, dy: 3pt)

    lbl(0, 1, [$f(a)=f(b)$], dx: -39pt, dy: -3.5pt, size: 6.4pt)
    lbl(0, 3, [$f(xi)$], dx: -20pt, dy: -3.5pt, size: 6.6pt)

    lbl(1, 1, [*$A$*], dx: 3pt, dy: 3pt)
    lbl(4, 1, [*$B$*], dx: 4pt, dy: -2pt)
    lbl(3, 3, [*$C$*], dx: -3pt, dy: -11pt)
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
      #legend-item(c-accent, [$f(x)$])
      #h(9pt)
      #legend-item(rgb("#52525b"), [等高线 $y = f(a)$], dash: "dashed")
      #h(9pt)
      #legend-item(c-alert, [水平切线（$f'(xi) = 0$）])
    ])
  ]
}

// 三个反例小图（对应手写笔记草图）
#let mini-axes(ox, oy, sx, sy, W, H, xmin, xmax, ymin, ymax) = {
  let pt(x, y) = (ox + x * sx, oy - y * sy)
  let c-axis = rgb("#71717a")
  let st-axis = 0.55pt + c-axis
  let (xax, xay) = pt(xmax, 0)
  let (yax, yay) = pt(0, ymax)
  place(top + left, line(start: pt(xmin, 0), end: pt(xmax, 0), stroke: st-axis))
  place(top + left, dx: xax - 3.6pt, dy: xay - 1.4pt,
    polygon(fill: c-axis, stroke: none, (3.6pt, 1.4pt), (0pt, 0pt), (0pt, 2.8pt)))
  place(top + left, line(start: pt(0, ymin), end: pt(0, ymax), stroke: st-axis))
  place(top + left, dx: yax - 1.4pt, dy: yay,
    polygon(fill: c-axis, stroke: none, (1.4pt, 0pt), (0pt, 3.6pt), (2.8pt, 3.6pt)))
}

#let ce-plot-i() = {
  let (ox, oy, sx, sy, W, H) = (0.55cm, 1.15cm, 1.50cm, 0.76cm, 2.95cm, 1.48cm)
  let pt(x, y) = (ox + x * sx, oy - y * sy)
  let st-grid = (paint: rgb("#a1a1aa"), thickness: 0.4pt, dash: "dotted")
  let st-func = (paint: c-alert, thickness: 1.25pt, cap: "round")
  block(above: 3pt, below: 0pt, box(width: W, height: H, {
    mini-axes(ox, oy, sx, sy, W, H, -0.18, 1.32, -0.18, 1.26)
    place(top + left, line(start: pt(1, 0), end: pt(1, 1), stroke: st-grid))
    place(top + left, line(start: pt(0, 1), end: pt(1, 1), stroke: st-grid))
    place(top + left, line(start: pt(0, 0), end: pt(1, 1), stroke: st-func))
    let (p0x, p0y) = pt(0, 0)
    let (p1x, p1y) = pt(1, 1)
    let (p2x, p2y) = pt(1, 0)
    place(top + left, dx: p0x - 2pt, dy: p0y - 2pt, circle(radius: 2pt, fill: c-alert))
    place(top + left, dx: p2x - 2pt, dy: p2y - 2pt, circle(radius: 2pt, fill: c-alert))
    place(top + left, dx: p1x - 2.1pt, dy: p1y - 2.1pt,
      circle(radius: 2.1pt, fill: white, stroke: 0.9pt + c-alert))
    place(top + left, dx: p0x - 7pt, dy: p0y + 2pt, text(size: 6pt, fill: c-muted)[$0$])
    place(top + left, dx: p2x - 1.5pt, dy: p2y + 2.5pt, text(size: 6pt, fill: c-muted)[$1$])
    let (yx, yy) = pt(0, 1)
    place(top + left, dx: yx - 6.5pt, dy: yy - 3pt, text(size: 6pt, fill: c-muted)[$1$])
    let (lx, ly) = pt(1.32, 0)
    place(top + left, dx: lx + 2pt, dy: ly - 3pt, text(size: 6pt, fill: c-muted)[$x$])
  }))
}

#let ce-plot-ii() = {
  let (ox, oy, sx, sy, W, H) = (1.42cm, 1.15cm, 0.88cm, 0.76cm, 2.95cm, 1.48cm)
  let pt(x, y) = (ox + x * sx, oy - y * sy)
  let st-grid = (paint: rgb("#a1a1aa"), thickness: 0.4pt, dash: "dotted")
  let st-func = (paint: c-alert, thickness: 1.25pt, cap: "round")
  block(above: 3pt, below: 0pt, box(width: W, height: H, {
    mini-axes(ox, oy, sx, sy, W, H, -1.35, 1.38, -0.18, 1.26)
    place(top + left, line(start: pt(-1, 0), end: pt(-1, 1), stroke: st-grid))
    place(top + left, line(start: pt(1, 0), end: pt(1, 1), stroke: st-grid))
    place(top + left, line(start: pt(-1, 1), end: pt(1, 1), stroke: st-grid))
    place(top + left, line(start: pt(-1, 1), end: pt(0, 0), stroke: st-func))
    place(top + left, line(start: pt(0, 0), end: pt(1, 1), stroke: st-func))
    let (ax, ay) = pt(-1, 1)
    let (bx, by) = pt(1, 1)
    let (cx, cy) = pt(0, 0)
    place(top + left, dx: ax - 1.8pt, dy: ay - 1.8pt, circle(radius: 1.8pt, fill: rgb("#3f3f46")))
    place(top + left, dx: bx - 1.8pt, dy: by - 1.8pt, circle(radius: 1.8pt, fill: rgb("#3f3f46")))
    place(top + left, dx: cx - 2.1pt, dy: cy - 2.1pt, circle(radius: 2.1pt, fill: c-alert))
    let (nx, ny) = pt(-1, 0)
    let (px, py) = pt(1, 0)
    place(top + left, dx: nx - 5pt, dy: ny + 2.5pt, text(size: 6pt, fill: c-muted)[$-1$])
    place(top + left, dx: px - 1.5pt, dy: py + 2.5pt, text(size: 6pt, fill: c-muted)[$1$])
    let (lx, ly) = pt(1.38, 0)
    place(top + left, dx: lx + 2pt, dy: ly - 3pt, text(size: 6pt, fill: c-muted)[$x$])
  }))
}

#let ce-plot-iii() = {
  let (ox, oy, sx, sy, W, H) = (0.55cm, 1.15cm, 1.50cm, 0.76cm, 2.95cm, 1.48cm)
  let pt(x, y) = (ox + x * sx, oy - y * sy)
  let st-grid = (paint: rgb("#a1a1aa"), thickness: 0.4pt, dash: "dotted")
  let st-func = (paint: c-alert, thickness: 1.25pt, cap: "round")
  block(above: 3pt, below: 0pt, box(width: W, height: H, {
    mini-axes(ox, oy, sx, sy, W, H, -0.18, 1.32, -0.18, 1.26)
    place(top + left, line(start: pt(1, 0), end: pt(1, 1), stroke: st-grid))
    place(top + left, line(start: pt(0, 1), end: pt(1, 1), stroke: st-grid))
    place(top + left, line(start: pt(0, 0), end: pt(1, 1), stroke: st-func))
    let (p0x, p0y) = pt(0, 0)
    let (p1x, p1y) = pt(1, 1)
    let (p2x, p2y) = pt(1, 0)
    place(top + left, dx: p0x - 2pt, dy: p0y - 2pt, circle(radius: 2pt, fill: c-alert))
    place(top + left, dx: p1x - 2pt, dy: p1y - 2pt, circle(radius: 2pt, fill: c-alert))
    place(top + left, dx: p0x - 7pt, dy: p0y + 2pt, text(size: 6pt, fill: c-muted)[$0$])
    place(top + left, dx: p2x - 1.5pt, dy: p2y + 2.5pt, text(size: 6pt, fill: c-muted)[$1$])
    let (yx, yy) = pt(0, 1)
    place(top + left, dx: yx - 6.5pt, dy: yy - 3pt, text(size: 6pt, fill: c-muted)[$1$])
    let (lx, ly) = pt(1.32, 0)
    place(top + left, dx: lx + 2pt, dy: ly - 3pt, text(size: 6pt, fill: c-muted)[$x$])
  }))
}

#theorem(
  "罗尔中值定理",
  en: "Rolle's Mean Value Theorem",
  topic: "微分中值定理 · 实分析",
  number: "01", // 合并进 main.typ 时可改为 auto
  statement: [
    设函数 $f : [a, b] -> RR$（$a < b$）满足：
    1. *(i) 闭区间连续：* $f in C[a, b]$；
    2. *(ii) 开区间可导：* $f$ 在 $(a, b)$ 上可导；
    3. *(iii) 端点等值：* $f(a) = f(b)$。

    则至少存在一点 $xi in (a, b)$，使得
    $ f'(xi) = 0. $
  ],
  figure-slot: rolle-figure(),
  figure-caption: [示例：$f(x) = 1 + 0.5(x - 1)^2(4 - x)$ 在 $[1, 4]$ 上满足 $f(1) = f(4) = 1$，于 $xi = 3$ 处取得水平切线（非中点 $2.5$）。],
  intuition: [
    起点与终点等高的连续光滑曲线，要么全程保持水平，要么必定在区间内部某处“折返”出波峰或波谷，该处的切线斜率必为 $0$。
  ],
  weapon-name: "极值定理 + 费马引理",
  weapon-summary: [由 Weierstrass 极值定理抓出全局最值 $M, m$；分 $m = M$ 与 $m < M$ 讨论，利用 $f(a) = f(b)$ 把至少一个最值逼入开区间 $(a, b)$，再由可导性与 Fermat 定理收口 $f'(xi) = 0$。],
  counterexamples: (
    (
      missing: [缺条件 (i)\ 闭区间连续],
      example: [
        $f(x) = cases(x &#h(1em) 0 <= x < 1, 0 & #h(1em)x = 1) = x - x floor(x)$\ ($x in [0, 1]$)
        #ce-plot-i()
      ],
      why: [
        在 $x = 1$ 处有第一类（可去）间断点：$lim_(x -> 1, x in [0, 1)) f(x) = lim_(x -> 1^-) f(x) = 1 != f(1) = 0$。满足 (ii)（在 $(0, 1)$ 上 $f(x) = x, f'(x) equiv 1$）与 (iii)（$f(0) = f(1) = 0$），但对任意 $xi in (0, 1)$ 均有 $f'(xi) = 1 != 0$，定理不成立。
      ],
    ),
    (
      missing: [缺条件 (ii)\ 开区间可导],
      example: [
        $f(x) = abs(x)$\ ($x in [-1, 1]$)
        #ce-plot-ii()
      ],
      why: [
        满足 (i) 在 $[-1, 1]$ 上连续及 (iii) $f(-1) = f(1) = 1$，但在 $x = 0$ 处左右导数 $f'_minus (0) = -1 != 1 = f'_plus (0)$，不可导；不存在 $xi in (-1, 1)$ 使 $f'(xi) = 0$。
      ],
    ),
    (
      missing: [缺条件 (iii)\ 端点值相等],
      example: [
        $f(x) = x$\ ($x in [0, 1]$)
        #ce-plot-iii()
      ],
      why: [
        初等函数满足 (i) 连续，且 (ii) $f'(x) equiv 1$，但 $f(0) != f(1)$；缺少保证最值（当 $m < M$ 时）不都在端点取得的条件，不存在 $xi in (0, 1)$ 使得 $f'(xi) = 0$。
      ],
    ),
  ),
  proof: [
    因为 $f$ 在 $[a, b]$ 上连续，由 *Weierstrass 极值定理（EVT）*（P71，定理 4.6）可知，$f$ 在 $[a, b]$ 上必有最大值与最小值，记为 $M, m$：
    - *$1 degree$ 若 $m = M$：* 则 $f$ 在 $[a, b]$ 上为常函数，故对任意 $xi in (a, b)$ 都有 $f'(xi) = 0$。
    - *$2 degree$ 若 $m < M$：* 条件 (iii) $f(a) = f(b)$ 保证了 $f$ 的最值不都在端点 $a, b$ 处取得，因此 $M, m$ 至少有一个在开区间 $(a, b)$ 内的某点 $xi$ 处取得，故 $xi$ 是 $f$ 的极值点。又由条件 (ii)，$f$ 在 $xi$ 处可导，由 *Fermat 定理*可知 $f'(xi) = 0$。
  ],
  prerequisites: ("Weierstrass 极值定理 / EVT（P71，定理 4.6）", "Fermat 定理（费马定理）"),
  connections: [
    *Fermat 定理表述：* 若 $f$ 在 $x_0$ 的邻域 $U(x_0)$ 有定义且在 $x_0$ 可导，若对任意 $x in U(x_0)$ 恒有 $f(x) <= f(x_0)$ 或恒有 $f(x) >= f(x_0)$，则 $f'(x_0) = 0$。
    *向下延伸：* Rolle 定理是 Lagrange 中值定理当 $f(a) = f(b)$ 时的特殊形式，也是构造辅助函数证明一般中值定理的统一收口工具。
  ],
)