#import "../prelude.typ": *
#show: show-ref

= 线性空间与线性映射

== 何谓线性空间?

不准确地说, *线性空间*是向量构成的空间.

这张纸所在的平面就是一个线性空间的例子. 在平面上, 向量通常用一个箭头来表示. 为了简单起见, 我们总是把箭头的起点画在同一个点. #footnote[因此, 有时为了叙述方便, 我们会用向量的终点来指代一个向量.]

我们通常用小写字母 $u$, $v$ 等来表示向量.

#canvas(
  {
    import cetz.draw: *
    arrowline((0, 0), (3, 1))
    arrowline((0, 0), (-1, 2))
    arrowline((0, 0), (2, -1))
    circle(
      (0, 0),
      radius: (0.06, 0.06),
      fill: black,
      stroke: none,
    )
  },
  caption: [一些平面上的向量],
)

有一个特殊的向量, 它的起点和终点是同一个点. 这样的向量称为零向量, 记作 $0$.

一个向量可以伸长或者缩短. 对于一个向量 $v$, 不改变向量的方向, 将它的长度变为原来的 $alpha$ 倍 (这里 $alpha$ 可以是任何实数), 这样的操作称为*数乘*, 记作 $alpha v$. 如果 $alpha$ 是0, $alpha v$ 的长度将会是0, 也就是说 $0v=0$.

如果 $alpha$ 是负数, 那么 $alpha v$ 的 "长度" 将会变成负数. 这种情况下, 我们规定它和 $v$ 指向相反的方向.

如果我们试图画出一些 $v$ 的数乘:

#canvas(
  {
    import cetz.draw: *
    arrowline(
      (0, 0),
      (4, 2),
      color: blue,
      label: $2v$,
      anchor: "south-east",
    )
    arrowline(
      (0, 0),
      (2, 1),
      label: $v$,
      anchor: "south-east",
    )
    arrowline(
      (0, 0),
      (1, 0.5),
      color: blue,
      label: $1/2 v$,
      anchor: "south-east",
    )
    arrowline(
      (0, 0),
      (-2, -1),
      color: blue,
      label: $-v$,
      anchor: "south-east",
    )
    circle(
      (0, 0),
      radius: (0.06, 0.06),
      fill: black,
      stroke: none,
    )
  },
  caption: [向量的数乘],
)

我们发现向量 $v$ 通过数乘得到的所有向量都在同一条直线上. 反过来, 这条直线上的每个向量都可以由向量 $v$ 数乘得到. 因此, 我们称 $v$ *张成*这条直线.

每个向量都可以张成一条直线吗? 如果 $v$ 是零向量, 那么 $v$ 的任何数乘当然都是零向量. 显然, 这样的向量是无法张成一条直线的. 因此, 正确的表述应该是: _每个非零向量都张成一条直线_.

假设我们引入了另一个向量 $u$. 使用平行四边形法则, 两个向量可以做加法.

#canvas(
  {
    import cetz.draw: *
    arrowline((1, 2), (4, 2), color: luma(80%), stroke: (
      dash: "dashed",
    ))
    arrowline((3, 0), (4, 2), color: luma(80%), stroke: (
      dash: "dashed",
    ))
    arrowline((0, 0), (3, 0), label: $v$, anchor: "west")
    arrowline(
      (0, 0),
      (1, 2),
      label: $u$,
      anchor: "south-east",
    )
    arrowline(
      (0, 0),
      (4, 2),
      label: $u+v$,
      anchor: "west",
      color: blue,
    )
  },
  caption: [使用平行四边形法则做向量加法],
  placement: auto,
)

如果现在我们还是画出 $u$ 和 $v$ 的一些数乘, 但是这一次我们还_额外允许向量加法_. 换句话说, 我们允许所有形如 $alpha u+beta v$ 的向量:

#canvas(
  {
    import cetz.draw: *
    arrowline((0, 0), (3, 0), label: $v$, anchor: "west")
    arrowline(
      (0, 0),
      (1, 2),
      label: $u$,
      anchor: "south-east",
    )
    arrowline(
      (0, 0),
      (4, 2),
      label: $u+v$,
      anchor: "west",
      color: blue,
    )
    arrowline(
      (0, 0),
      (-1, 1),
      label: $1/2 u-1/2 v$,
      anchor: "east",
      color: blue,
    )
    arrowline(
      (0, 0),
      (-1.75, -2),
      label: $-u-1/4v$,
      anchor: "north",
      color: blue,
    )
    arrowline(
      (0, 0),
      (3, -2),
      label: $-u+4/3v$,
      anchor: "west",
      color: blue,
    )
  },
  caption: [同时做数乘和向量加法],
)<plane-lin-comb>

我们会发现: 我们似乎可以画出平面上的所有向量!

像这样, 先数乘, 再将向量加在一起的操作, 叫做向量的*线性组合*. 我们刚刚发现了: 两个平面向量的线性组合可以表示出平面上所有的向量.

和单个向量的情况类似, 给定两个向量 $u$ 和 $v$, 它们所有可能的线性组合构成的空间叫做它们*张成*的空间. 所以, 刚刚的发现也可以表述为: 平面上的两个向量可以张成整个平面.

然而, 这里有一个小问题. 我们来看另一个例子:

#canvas(
  {
    import cetz.draw: *
    arrowline((0, 0), (3, 0), label: $v$, anchor: "south")
    arrowline((0, 0), (2, 0), label: $u$, anchor: "south")
  },
  caption: [反例!],
)<plane-lin-dep>

在这个例子中, $u$ 本身就在 $v$ 张成的空间中; 所以, 加入 $u$ 并没有让我们产生更多的向量. 这是因为, 如果 $u$ 本身就在 $v$ 张成的空间中, 那么 $u$ 可以写成 $v$ 的数乘: $u=k v$. 这样, $u$ 和 $v$ 的线性组合实际上都是 $v$ 的数乘: $alpha u+beta v=alpha k v+beta v=(alpha k+beta) v$. 因此, $u$ 和 $v$ 张成的空间实际上就是 $v$ 本身张成的空间.

如果 $u$ 和 $v$ 是平面上的两个向量, 而且每一个都不在另一个所张成的直线上, 我们称它们是*线性无关*的; 否则, 称它们是*线性相关*的. 因此, @fig:plane-lin-comb 中的两个向量 $u$ 和 $v$ 是线性无关的, 而@fig:plane-lin-dep 中的两个向量是线性相关的. 特别地, 任何一个向量张成的直线中都包含零向量, 所以零向量与任何向量都是线性相关的.

因此, 正确的表述应该是: _平面上的两个线性无关的向量可以张成整个平面_.

像这样一组线性无关而且张成整个平面的向量叫做平面的一组*基*. 在一组基下, 平面上的每一个向量都可以唯一地写成基向量的线性组合. 因此, 我们可以通过描述一组基来描述整个平面. 当然, 有很多组向量都可以张成整个平面; 由此, 平面上的同一个向量可以有很多种表示成线性组合的方式. 因此, 需要注意的是, 基只是_线性的一种表示方式_, 而不是线性空间的实质.

#canvas(
  {
    arrowline((0, 0), (3, 1), label: $u_1$, anchor: "west")
    arrowline((0, 0), (-1, 2), label: $v_1$, anchor: "east")
    arrowline(
      (0, 0),
      (0.5, 2.5),
      label: $1/2 u_1+v_1$,
      anchor: "south",
      color: blue,
    )

    arrowline(
      (5, 0),
      (7, -1),
      label: $u_2$,
      anchor: "north",
    )
    arrowline(
      (5, 0),
      (5.5, -1.5),
      label: $v_2$,
      anchor: "north",
    )
    arrowline(
      (5, 0),
      (5.5, 2.5),
      label: $4/5 u_2-11/5 v_2$,
      anchor: "south",
      color: blue,
    )

    arrowline(
      (10, 0),
      (8, -1),
      label: $u_3$,
      anchor: "north",
    )
    arrowline(
      (10, 0),
      (10.5, 2.5),
      label: $v_3=0u_3+1v_3$,
      anchor: "south",
      color: blue,
    )
  },
  caption: [如果我们选择不同的基向量来张成空间, 同一个向量可以有不同的表示形式],
)

现在我们离开平面, 进入立体空间中. 像往常一样, 我们选取两个向量 $u$ 和 $v$, 并画出它们所有可能的线性组合, 也就是它们张成的空间 (这可能需要一些想象力):

#canvas(
  {
    import cetz.draw: *
    ortho(
      {
        arrowline(
          (-3, 0, 0),
          (3, 0, 0),
          color: luma(85%),
          stroke: (dash: "dashed"),
        )
        arrowline(
          (0, -3, 0),
          (0, 3, 0),
          color: luma(85%),
          stroke: (dash: "dashed"),
        )
        arrowline(
          (0, 0, -3),
          (0, 0, 3),
          color: luma(85%),
          stroke: (dash: "dashed"),
        )
        arrowline(
          (0, 0, 0),
          (1, 0, -3),
          label: $u$,
          anchor: "west",
        )
        arrowline(
          (0, 0, 0),
          (0, -1, 1),
          label: $v$,
          anchor: "south",
        )
        arrowline(
          (0, 0, 0),
          (1, -1, -2),
          label: $u+v$,
          anchor: "west",
          color: blue,
        )
        arrowline(
          (0, 0, 0),
          (-1, 0.5, 3.5),
          label: $-u-1/2v$,
          anchor: "east",
          color: blue,
        )
        arrowline(
          (0, 0, 0),
          (-1 / 3, 1, 0),
          label: $-1/3u-v$,
          anchor: "north",
          color: blue,
        )
        set-style(
          mark: none,
          stroke: none,
          fill: luma(60%).transparentize(90%),
        )
        line(
          (1.5, -1.5, -3),
          (1.5, 1.5, -6),
          (-1.5, 1.5, 3),
          (-1.5, -1.5, 6),
          close: true,
        )
      },
      x: 30deg,
      y: 30deg,
    )
  },
  caption: [两个向量只能张成一个平面],
)

它们线性组合出的向量似乎都在同一个平面里. 事实上理应如此: 在前面平面上的例子中, 两个平面向量的线性组合也不会凭空产生 "跳出纸面" 的立体向量. 这说明, 在立体空间中, 两个向量已经不足以张成整个空间了. 事实上, 这两个向量张成的空间是立体空间中的一个*子空间*: 它本身是一个线性空间, 但不是整个立体空间; 它是整体空间的一部分.

为了张成整个立体空间, 我们需要第三个向量 $w$, 并考虑三个向量的线性组合: $alpha u+beta v+gamma w$. 此时, 和之前一样, 如果引入的第三个向量 $w$ 本身就在 $u$ 和 $v$ 张成的平面内, 那么它不会带给我们任何更多的向量: 如果 $w$ 本身就在 $u$ 和 $v$ 张成的空间中, 那么 $w$ 可以写成 $u$ 和 $v$ 的线性组合: $w=k u+l v$. 这样, $u$, $v$ 和 $w$ 的线性组合实际上都是 $u$ 和 $v$ 的线性组合: $alpha u+beta v+gamma w=alpha u+beta v+gamma (k u+l v)=(alpha+gamma k) u+(beta+gamma l) v$. 因此, $u$, $v$ 和 $w$ 张成的空间实际上就是 $u$ 和 $v$ 张成的空间.

所以, 类似于两个向量的情形: 如果三个向量 $u$, $v$, $w$ 满足任何一个都不在另外两个张成的空间中, 我们称它们*线性无关*, 否则称它们*线性相关*. 现在我们可以说, _任何三个线性无关的向量可以张成整个立体空间_.

同样地, 如果一组向量线性无关而且张成整个立体空间, 我们称它们是立体空间的一组*基*. 立体空间有很多组基; 但是无论选取哪一组, 空间本身都没有变化, 变化的只是空间中向量的表示方式.

我们发现直线, 平面和立体空间之间存在着一些本质的差别: 直线只需要一个向量就可以张成, 或者说, 用一个向量的数乘就可以描述一条直线; 平面至少需要两个向量的线性组合, 也就是需要两个向量来张成; 立体空间则至少需要三个向量才能张成. 不太严格地说: 如果一个空间至少需要 $n$ 个向量来张成, 我们就说这个空间是 *$n$ 维*的, 或者说, 这个空间的*维数*是 $n$. 这也是为什么我们通常说: _直线是1维的, 平面是2维的, 空间是3维的_.

很自然地, 如果一个空间需要至少4个向量来张成, 那么它就是4维的. 如果我们认为时间的流逝也是一个维度, 我们勉强可以想象4维空间是什么样子的: 3维空间是在一个固定的时间瞬间下4维空间的一个 "切片". 但是这样的空间的想象难度太大, 我们已经不能通过直觉来研究.

另外, 有很多东西的性质和向量非常相似, 但是它们并不是某个几何空间中的箭头. 比如, 考虑所有的一次函数 $a x+b$, 我们也可以对它做数乘: $alpha(a x+b)=(alpha a) x+(alpha b)$ 和加法: $(a x+b)+(c x+d)=(a+c)x+(b+d)$. 因此, 我们也可以说, 所有一次函数可以构成一个线性空间; 但这个空间并不是一个由 "箭头" 构成的几何意义上的空间. 我们需要一个不借助于几何直观的抽象定义.

== 线性空间 <sec:lin-space>

我们来重新审视向量的概念. 到目前为止, 向量的两个性质是最为重要且突出的:

1. 向量可以做数乘: 用一个实数乘一个向量, 我们得到一个方向相同 (或者相反) 的向量.
2. 向量可以做加法, 或者, 向量可以线性组合.

我们在上一节中的分析都是围绕这两个性质展开的. 因此, 我们把这两个性质作为抽象线性空间的定义.

=== 抽象线性空间

#definition[
  一个*线性空间*#footnote[准确来说, *实线性空间*]是一个集合 $V$, 其中的元素称为空间中的*向量*, 满足如下条件:

  + 加法: $V$ 上定义了一个加法运算, 记作 $u+v$, 满足
    + (交换律) 对于任何向量 $u$, $v$, $u+v=v+u$;
    + (结合律) 对于任何向量 $u$, $v$, $w$, $u+(v+w)=(u+v)+w$;
    + (零元素) 存在一个零向量 $0$, 对于任何向量 $u$, $u+0=u$;
  + 数乘: $V$ 上定义了一个实数数乘运算, 记作 $alpha v$ (这里 $alpha$ 是实数而 $v$ 是向量), 满足
    + $1 dot v=v$;
    + $0 dot v=0$;
    + (结合律) 对于任何实数 $alpha$, $beta$ 和任何向量 $v$, $alpha (beta v)=(alpha beta) v$;
    + (分配律) 对于任何实数 $alpha$ 和任何向量 $u$, $v$, $alpha (u+v)=alpha u+alpha v$.
    + (分配律) 对于任何实数 $alpha$, $beta$ 和任何向量 $v$, $(alpha+beta)v=alpha v+beta v$.
]

当然, 这里面大多数的条件都只是在复述加法和乘法的运算法则. 这只是为了数学上的严谨性, 并没有提出本质上全新的概念. 更重要的是, 我们提取出了所有线性空间最本质的特征, 因此基于这些共同特征的讨论可以平等的作用于每一个空间上, 而不需要像上一节一样, 把同样的概念对于每一种空间都重复叙述一遍.

读者现在可以验证上一节中提到的直线, 平面和立体空间都是线性空间的例子. 事实上, 很多时候将一个线性空间想象为平面或是立体空间并没有什么大碍. #footnote[值得注意的是, 有一些线性空间, 例如_无限维线性空间_, 它们的表现和我们想象中非常不同; 在这种情况下, 我们的直觉会带领我们走向错误的结论. 我们在之后会再次提到这一点.]

现在, 我们可以将上一节十分不严谨的叙述用严格, 抽象的语言重新叙述一遍. #footnote[我们在这里做的只是将他们严格地说出来; 读者仍然可以用, 而且应该保持上一节的例子带给我们的直观想象. 读者可以将这些抽象的定义与上一节中的表述一一对应起来; 这些概念是完全平行的.]

#definition[
  假设 $V$ 是线性空间, $v_1,v_2,...,v_n$ 是 $V$ 中的向量. 它们的一个*线性组合*指的是形如 $alpha_1 v_1+alpha_2 v_2+...+alpha_n v_n$ 的向量, 这里 $alpha_1,alpha_2,...,alpha_n$ 都是实数. 它们的所有线性组合构成的集合叫做它们*张成*的空间. #footnote[如果有无穷多个向量 $v_1,v_2,...$, 那么它们的线性组合指的是其中有限个向量的线性组合.]
]

一般来说, 一组向量不一定可以张成整个空间, 就像上一节立体空间中两个向量不能张成整个空间一样. 然而, 它们可以张成一个*子空间*; 这个概念将在之后变得十分重要.

例如, 两个向量在立体空间中只能张成一个平面; 这个平面就是立体空间的一个子空间.

我们类似地定义线性无关与线性相关:

#definition[
  如果 $v_1,v_2,...,v_n$ 是线性空间 $V$ 中的一些向量, 其中任何一个向量都不在另外 $n-1$ 个向量张成的空间中, 那么称它们为*线性无关*的. 反之, 如果其中一个向量可以用另外 $n-1$ 个线性组合出来, 那么称它们为*线性相关*的.
]

这里的定义和上一节的定义完全相同, 只不过将两个或三个向量推广到了 $n$ 个向量.

这个线性相关性的定义和标准的定义 (见下) 略有区别, 但他们本质上是等价的:

#lemma[
  假设 $V$ 是线性空间, $v_1,v_2,...,v_n$ 是 $V$ 中的一些向量. 那么如下两条性质是等价的:

  + $v_1,v_2,...,v_n$ 是线性无关的;
  + 如果实数 $alpha_1,alpha_2,...,alpha_n$ 满足 $alpha_1 v_1+alpha_2 v_2+...+alpha_n v_n=0$, 那么 $alpha_1=alpha_2=...=alpha_n=0$.
]<lem:linear-indep-definition-equiv>

证明将会留作一道简单的习题. 这个等价定义的好处是, 它将线性无关性用代数的语言表述出来; 因此, 在代数推导中, 这一形式更加好用. 我们将在后面用到这个形式的定义.

读者可能会尝试仿照上一节, 定义一个空间的维数: 如果一个空间至少需要用 $d$ 个向量张成, 称它是 $d$ 维的. 但这里有一个细微的漏洞.

#example[
  所有一元多项式可以构成一个线性空间: 多项式加上多项式也是多项式; 多项式乘以一个实数也是多项式. 我们试着找出一些多项式来张成多项式线性空间.

  假设我们找出了一些多项式 $P_1,P_2,...,P_n$. 假设其中次数最大的多项式是 $d$ 次的. 我们发现, 两个至多 $d$ 次的多项式的线性组合仍然至多是 $d$ 次. 所以, 我们不可能用这组多项式来张成整个空间: 我们无法线性组合出任何大于 $d$ 次的多项式. 也就是说, 我们不能用任何有限个向量张成这个空间: 这个线性空间是_无限维_的!

  如果我们允许使用无穷多个向量, 这个线性空间是可以被张成的. 例如, $1,x,x^2,...$就可以张成这个空间: 任何一个多项式都可以写成 $c_d x^d+c_(d-1) x^(d-1)+...+c_1 x+c_0$ 的形式.
]

因此, 在定义维数的时候, 需要小心无限维空间的情况. 事实上, 无限维空间和有限维空间的差距是巨大的; 我们关于线性空间的许多直觉对无限维空间都是错误的.

_本书大部分时候都默认线性空间是有限维的; 不过, 如果一些叙述对无限维空间不成立, 我们会特别标注._

#definition[
  假设 $V$ 是线性空间. 如果存在一个非负整数 $d$, 使得 $V$ 可以被 $d$ 个向量张成, 那么_最小的_满足这个条件的 $d$ 被称作 $V$ 的*维数*, 并称 $V$ 是 *$d$ 维*的.

  如果不存在这样的 $d$, 这个空间是*无限维*的.

  $V$ 的维数也记作 $dim V$.

  当我们说 "$d$ 维空间" 的时候, 我们总是认为 $d$ 是有限的.
]

因此, 直线是1维空间, 平面是2维空间, 立体空间是3维空间. 事实上, 我们之后会证明, 对于固定的非负整数 $d$, 所有的 $d$ 维空间本质上都是 "一样" 的; 因此, 我们之后也使用1维空间指代直线, 使用2维空间指代平面, 使用3维空间指代立体空间.

如果 $V$ 是 $d$ 维线性空间 (这里 $d$ 是有限的非负整数), 而且 $V$ 由 $d$ 个向量 $v_1,v_2,...,v_d$ 张成, 那么 $v_1,v_2,...,v_d$ 是线性无关的. 否则, 如果它们线性相关, 那么其中一个向量 $v_i$ 就会落在余下 $d-1$ 个向量张成的空间内; 因此, $v_1,v_2,...,v_d$ 的线性组合都可以写成 $v_1,v_2,...,v_(i-1),v_(i+1),...,v_d$ (也就是把 $v_i$ 去掉) 的线性组合. 因此, $V$ 也可以由 $d-1$ 个向量张成. 但是, 根据维数的定义, $d$ 是_最小_的非负整数, 使得 $V$ 可以由 $d$ 个向量张成, 矛盾. 所以, $d$ 维线性空间中必然有 $d$ 个向量, 它们张成整个空间而且线性无关.

#definition[
  假设 $V$ 是线性空间. 如果一组向量 $v_1,v_2,...$ 是线性无关的, 而且可以张成整个空间 $V$, 那么这组向量成为 $V$ 的一组*基*.
]

因此, 以上的讨论可以总结为

#proposition[
  如果 $V$ 是 $d$ (有限) 维线性空间, 那么 $V$ 有一组 $d$ 个向量构成的基.
]<prop:dim-basis>

如果给出了 $V$ 的一组基, 那么 $V$ 中的每个向量都可以用_唯一的_方式写成基向量的线性组合. 就像我们在上一节中看到的, 一个空间中通常有无穷多个向量, 而一组基往往只由有限个向量构成#footnote[当然, 这只对有限维空间成立.]. 因此, 我们可以通过研究有限个向量的线性组合来研究整个 (无限的) 空间. 这给我们研究并描述空间带来了很大的便利. 当然, 仍然要强调的是, 一个空间通常有无穷多组基; 不管选取哪一组基, 不管空间在基下的表示形式如何, 空间本身都没有发生变化; 空间本身的性质和基的选取是无关的.

上一节关于2维与3维空间的直觉告诉我们, 一个 $d$ 维空间的基总是有 $d$ 个向量, 而 $d$ 个线性无关的向量总是构成一组基. 为了证明这件事情, 我们需要引入一些技术性的结果:

#proposition[
  假设 $V$ 是有限维线性空间, $v_1,v_2,...,v_k$ 是 $V$ 的一组向量. 那么如下三个描述是等价的:

  + $v_1,v_2,...,v_k$ 是 $V$ 的一组基.

  + $v_1,v_2,...,v_k$ 是 $V$ 的*极小张成组*; 也就是说, 它们可以张成 $V$ , 但是从中去掉任何一个后, 它们都不能张成 $V$.

  + $v_1,v_2,...,v_k$ 是 $V$ 中的*极大线性无关组*; 也就是说, 它们是线性无关的, 但是任意再加入一个向量, 它们都会变为线性相关的.
]<thm:basis-min-max>

#proof[
  我们将证明1)和2), 3)等价.

  1)推2): 假设 $v_1,v_2,...,v_k$ 是一组基. 根据定义, 它们张成整个空间 $V$, 且 $V$ 中每一个向量都可以唯一地写成它们的线性组合. 特别地, $v_i$ 可以如下唯一地写成基向量的线性组合: $v_i=0v_1+0v_2+...+1v_i+...+0v_k$. 如果在去掉 $v_i$ 后, 余下的向量仍然可以张成整个空间, 那么特别地 $v_i$ 就可以写成 $v_1,v_2,...,v_(i-1),v_(i+1),...,v_k$ 的线性组合. 但是这样我们就得到了 $v_i$ 写成 $v_1,v_2,...,v_n$ 的线性组合的_两种_不同的方式! 因此, 去掉 $v_i$ 后, 余下的向量不足以张成整个空间. 因此, $v_1,v_2,...,v_k$ 是极小张成组.

  2)推1): 一个极小张成组已经张成了整个空间; 我们只需要证明它们线性无关. 这是因为, 如果它们线性有关, 我们可以从中去掉一个, 而剩下的仍然张成整个空间 (参见@prop:dim-basis 的证明), 因此, 这个张成组就不是极小的了.

  1)推3): 假设 $v_1,v_2,...,v_k$ 是一组基. 根据定义, 它们线性无关, 且 $V$ 中每一个向量都可以写成它们的线性组合. 因此, 如果我们再加入一个向量 $w$, 那么 $w$ 就会落在 $v_1,v_2,...,v_k$ 张成的空间里, 因为它们本身就张成整个空间! 所以, $v_1,v_2,...,v_k$ 是极大线性无关组.

  3)推1): 假设 $v_1,v_2,...,v_k$ 是极大线性无关组. 则它们已经是线性无关的了; 我们只需要证明它们张成整个空间. 假设有一个向量 $w$ 不被它们张成. 我们证明 $v_1,v_2,...,v_k,w$ 线性无关. 反之, @lem:linear-indep-definition-equiv 告诉我们存在 $alpha_1,alpha_2,...,alpha_k,beta$ 不全为0, 使得 $alpha_1 v_1+alpha_2 v_2+...+alpha_k v_k+beta w=0$. 因为 $v_1,v_2,...,v_k$ 是线性无关的, $beta$ 不能等于0. 因此, $w=1/beta (alpha_1 v_1+alpha_2 v_2+...+alpha_k v_k)$, 也就是说, $w$ 可以被写成 $v_1,v_2,...,v_k$ 的线性组合. 矛盾!
]

#corollary[
  假设 $V$ 是有限维线性空间.

  + 如果一组向量可以生成整个空间, 那么我们总可以从中删去一些向量, 余下的向量构成一组基.

  + 如果一组向量线性无关, 那么我们总可以加入一些向量, 让它成为一组基.
]<cor:basis-completion>

其实, 我们在上一节已经体会过这件事: 我们选取了3维空间中的两个线性无关的向量, 但它们不能张成整个3维空间. 因此, 我们可以选取第三个向量, 这三个向量在一起就可以张成整个空间.

我们终于可以准备证明

#theorem[
  如果 $V$ 是 $d$ 维线性空间, 那么 $V$ 的任意一组基恰有 $d$ 个向量.
]

#proof[
  因为 $V$ 至少需要 $d$ 个向量来张成, $V$ 的任意一组基都至少有 $d$ 个向量. 我们来证明 $V$ 中任意多于 $d$ 个向量都是线性相关的.

  很可惜, 在这里我们没有办法使用我们的几何直觉; 数学需要一个严谨的证明, 而几何直觉的抽象的定义面前失效了. 我们只能借助比较抽象的语言来证明这一点.

  假设 $v_1,v_2,...,v_k$ 是线性无关的向量, 但是 $k>d$. 由@prop:dim-basis, 假设 $b_1,b_2,...,b_d$ 是 $V$ 的一组基. 我们来证明: 我们每次可以用一个 $b_i$ 来替换一个 $v_j$, 让替换之后的 $v_1,v_2,...,v_k$ 仍然是线性无关的. 这被称为*交换引理*.

  如果交换引理成立, 那么我们可以用 $b_1,b_2,...,b_d$ 来替换 $v_1,v_2,...,v_k$ 中的 $d$ 个向量, 来得到 $k$ 个线性无关的向量. 但是 $b_1,b_2,...,b_d$ 是一组基, 从而由@thm:basis-min-max 是一个极大线性无关组; 通过交换引理我们却把它扩展成了 $k$ 个线性无关的向量, 这里 $k>d$, 矛盾!

  交换引理的证明比较技术性, 读者可以直接跳过; 为了完整性, 这里仍然给出一个证明.

  #lemma(title: "交换引理")[
    假设 $V$ 是有限维线性空间, $v_1,v_2,...,v_k$ 是线性无关的向量, $b_1,b_2,...,b_d$ 是一组基. 那么, 将 $v_1,v_2,...,v_k$ 适当地重新排列之后, 对于任意的$0<=i<=d$, 向量 $b_1,b_2,...,b_i,v_(i+1),v_(i+2),...,v_k$ 也是线性无关的.
  ]

  证明是对 $i$ 的数学归纳法. $i=0$ 时当然是成立的. 假设对 $i$ 成立. 现在我们要对 $v_(i+1),v_(i+2),...,v_k$ 进行重排, 使得 $b_1,b_2,...,b_(i+1),v_(i+2),...,v_k$ 是线性无关的.

  如果 $b_(i+1)$ 不在 $b_1,...,b_i,v_(i+1),...,v_k$ 张成的空间中, 那么将它加入一个线性无关组中, 这个组仍将是线性无关的. 因此 $b_1,...,b_(i+1),v_(i+1),...,v_k$ 是线性无关的, 因此它的子集 $b_1,...,b_(i+1),v_(i+2),...,v_k$ 是线性无关的.

  如果 $b_(i+1)$ 在 $b_1,...,b_i,v_(i+1),...,v_k$ 张成的空间中, 假设 $b_(i+1)=alpha_1 b_1+...+alpha_i b_i+beta_(i+1) v_(i+1)+...+beta_k v_k$. 因为 $b_1,...,b_d$ 是一组基, 由@lem:linear-indep-definition-equiv, $beta_j$ 不全为0. 不妨假设 $beta_(i+1)!=0$.

  如果 $gamma_1 b_1+...+gamma_i b_i+gamma b_(i+1)+delta_(i+2) v_(i+2)+...+delta_k v_k=0$, 那么代入展开可以得到

  $
    (gamma_1+gamma alpha_1) b_1+...+(gamma_i+gamma alpha_i) b_i+gamma beta_(i+1) v_(i+1)+(delta_(i+2)+gamma beta_(i+2)) v_(i+2)+...&+(delta_k+gamma beta_k) v_k\
    &=0.
  $

  但是, $b_1,...,b_i,v_(i+1),...,v_k$是线性无关的, 所以由@lem:linear-indep-definition-equiv 以上每个向量前的系数都是0; 特别地 $gamma beta_(i+1)=0$. 但是 $beta_(i+1)!=0$, 所以必须 $gamma=0$.

  因此, 我们得到了 $gamma_1 b_1+...+gamma_i b_i+delta_(i+2) v_(i+2)+...+delta_k v_k=0$. 因为 $b_1,...,b_i,v_(i+2),...,v_k$ 是线性无关的, 所以这些系数 $gamma_j$, $delta_k$ 都是0.

  因此由@lem:linear-indep-definition-equiv, $b_1,...,b_(i+1),v_(i+2),...,v_k$ 也是线性无关的.
]

#corollary[
  假设 $V$ 是 $d$ 维线性空间. 那么, $V$ 中任何一组线性无关的向量都至多有 $d$ 个向量. 换言之, $V$ 中任何大于 $d$ 个向量都是线性相关的.

  另外, $V$ 中任何 $d$ 个线性无关的向量都构成一组基.
]<cor:larger-dim-lin-dep>

#proof[
  由@cor:basis-completion, $V$ 中任何一组线性无关的向量都可以被扩充成一组基, 而任意一组基包含 $d$ 个向量. 因此, $V$ 中任何一组线性无关的向量都至多有 $d$ 个向量.
  
  如果恰有 $d$ 个向量, 我们可以将它扩充成一组基, 但是一组基本身就只有 $d$ 个向量, 所以没有什么好扩充的; 也就是说, 它们本身就是一组基.
]

我们现在对于线性空间有了一个基本的认识. 虽然语言很抽象, 但它们都代表了我们对于平面或是立体空间的一些直观. 回顾一下本节的内容:

+ 线性空间的*维数*是最小张成组中向量的个数, 也等于最大线性无关组中向量的个数.

+ 线性空间的一组*基*是张成这个空间且线性无关的一组向量. 有限维空间中, 一组基的向量个数等于空间的维数.

+ 给定一组基, 空间中的任何一个向量都可以_唯一地_写成基向量的线性组合. 在不同的基下, 同一个向量可以写成不同的线性组合.

=== 坐标表示

假设 $V$ 是有限维线性空间. 那么我们可以给 $V$ 选取一组基 $v_1,v_2,...,v_d$. 我们知道, $V$ 中每一个向量 $w$ 都可以唯一地写成基向量的线性组合: $w=alpha_1 v_1+alpha_2 v_2+...+alpha_d v_d$. 因此, 我们现在可以用 $alpha_1 v_1+alpha_2 v_2+...+alpha_d v_d$ 这样的线性组合, 不重复不遗漏地表示出 $V$ 中的所有向量. $alpha_i$ 被称为 $w$ *沿 $v_i$ 方向的分量*.

如果我们固定一组基不动, 那么我们可以将每一个向量都用它沿各个基向量的分量来表示. 通常将这 $d$ 个分量写成 *$d$ 维列向量* 的形式: $vec(alpha_1, alpha_2, dots.v, alpha_d)$. 也就是说, $V$ 中的每一个向量都可以唯一地写成这样的 $d$ 个数字构成的列向量. 这被称为 $V$ 中向量在基 $v_1,v_2,...,v_d$ 下的*坐标表示*, 因为它很像我们中学学过的坐标: 用一组数 (一个坐标) 来表示空间中的一个向量.

用坐标表示, 我们可以很方便地描述空间中的向量. 例如, 如果我们在平面上选取互相垂直的两个向量 $e_1,e_2$ 作为基, 我们就得到了我们最熟悉的平面坐标:

#canvas(
  {
    for i in range(-3, 4) {
      cetz.draw.line(
        (i, -3.5),
        (i, 3.5),
        stroke: 0.2pt + gray,
      )
      cetz.draw.line(
        (-3.5, i),
        (3.5, i),
        stroke: 0.2pt + gray,
      )
    }
    arrowline(
      (-3.5, 0),
      (3.5, 0),
      label: $x$,
      anchor: "west",
      color: gray,
      stroke: 0.5pt,
    )
    arrowline(
      (0, -3.5),
      (0, 3.5),
      label: $y$,
      anchor: "south",
      color: gray,
      stroke: 0.5pt,
    )

    arrowline(
      (0, 0),
      (1, 0),
      label: $e_1$,
      anchor: "north-west",
    )
    arrowline(
      (0, 0),
      (0, 1),
      label: $e_2$,
      anchor: "south-east",
    )

    arrowline(
      (0, 0),
      (2, 3),
      label: $vec(2, 3)$,
      anchor: "south-west",
      color: blue,
    )
    arrowline(
      (0, 0),
      (1.5, -2),
      label: $vec(3/2, -2)$,
      anchor: "north-west",
      color: blue,
    )
    arrowline(
      (0, 0),
      (-2, -1),
      label: $vec(-2, -1)$,
      anchor: "north-east",
      color: blue,
    )
  },
  caption: [平面上的坐标表示],
)

类似地, 如果我们选取空间中两两垂直的三个向量, 我们就可以得到熟悉的空间坐标.

所有 $d$ 维列向量 (也就是形如 $vec(alpha_1, alpha_2, dots.v, alpha_d)$) 构成的集合被记为 $RR^d$. 我们已经看到, 如果选定了一组基 $e_1,e_2$, 那么根据坐标表示, 平面上的每一个向量都可以用两个数 $(alpha_1,alpha_2)$ 来表示. 因此, 我们也用 $RR^2$ 来表示 (选定了一组基 $e_1,e_2$ 的) 平面. 类似的, 我们也可以用 $RR^3$ 来表示3维空间, 用 $RR^d$ 来表示 $d$ 维空间.

$RR^d$ 中的加法与数乘运算非常简单:

+ 向量加法就是每一个分量分别相加: $vec(alpha_1, dots.v, alpha_d)+vec(beta_1, dots.v, beta_d)=vec(alpha_1+beta_1, dots.v, alpha_d+beta_d)$.

+ 向量数乘就是每一个分量分别作乘法: $k vec(alpha_1, dots.v, alpha_d)=vec(k alpha_1, dots.v, k alpha_d)$.

那么, 我们为什么不直接使用坐标来研究线性空间呢? 这背后有很多原因.

+ 很多时候, 一个线性空间没有很好的选定一组基的方式. 比如, 如果我们考虑3维空间中经过原点的一个平面, 这个平面本身就是一个线性空间, 它是这个3维空间的子空间. 但是, 具体地用空间坐标写出这个平面的一组基并不是很容易的事.

+ 另外, 我们想要研究的是空间_本身_的性质. 我们说过, 空间本身的性质和基的选取是无关的. 如果使用坐标表示, 我们的论证被迫会依赖于一组特定的基, 从而掩盖了空间本身的性质. 因此需要格外小心的是, _坐标表示仅仅是用于方便描述向量的一种手段, 而不是向量的实质._

+ 假如我们一概用 $RR^2$ 来代替平面, 用 $RR^3$ 来代替3维空间, 等等, 我们就会忽略掉一个重要的事实: 3维空间中有非常多的过原点的平面, 它们每一个都是一个_不同的_子空间; 如果我们一概用 $RR^2$ 表示, 我们就忽略了它们_在3维空间中是不同的平面_这件事.

不过, 我们在以后会看到, 如果确实_有_一组很好的基的选取, 可以大大简化理论, 我们仍然会使用坐标表示. 有时, 为了举例方便, 我们也会用坐标表示. 无论如何, 坐标表示都只是描述性的工具.

#exercise-section

#exercise[
  虽然线性空间的定义是为了符合我们对 "向量" 的认识, 但在数学中我们仍然需要严谨地证明一切. 以下是一些关于线性空间的基本结果; 它们看起来很显然, 而证明它们确实也只需要用到线性空间的基本定义.

  + 证明零向量是唯一的. 也就是说, 如果一个向量 $u$ 满足 $v+u=v$ 对任何向量 $v$ 都成立, 那么 $u=0$.

  + 证明存在唯一的加法逆元. 也就是说, 对于任何向量 $v$, 存在唯一的向量 $u$ 满足 $v+u=0$. 这个 $u$ 一般记作 $-v$.
]

#exercise[
  证明@lem:linear-indep-definition-equiv.

  + 假设 $v_1,v_2,...,v_n$ 是线性无关的, 而且 $alpha_1 v_1+alpha_2 v_2+...+alpha_n v_n=0$. 使用反证法, 说明如果有一个 $alpha_i$ 不等于0会得到矛盾.

  + 假设 $v_1,v_2,...,v_n$ 线性相关, 利用这一信息构造 $alpha_1,alpha_2,...,alpha_n$ 不全为0, 但是 $alpha_1 v_1+alpha_2 v_2+...+alpha_n v_n=0$.
]

#exercise[
  假设 $V$ 是线性空间, $v_1,v_2,...,v_n$ 是 $V$ 的一组基. 证明 $V$ 中的任何一个向量都可以用唯一的方式写成基向量的线性组合.

  也就是说, 如果 $u=alpha_1 v_1+alpha_2 v_2+...+alpha_n v_n=alpha'_1 v_1+alpha'_2 v_2+...+alpha'_n v_n$, 那么 $alpha_1=alpha'_1,alpha_2=alpha'_2,...,alpha_n=alpha'_n$.
]

#exercise[
  对一任何正整数 $d$, 验证所有次数不超过 $d$ 的一元多项式在通常的加法和乘法下构成一个 $d+1$ 维线性空间. (提示: $1,x,x^2,...,x^d$可以构成一组基.)
]<ex:fin-deg-poly>

#exercise[
  证明, 对于有限维空间 $V$, $V$ 的维数还可以这样定义 (也就是说, 下面定义出的维数等于我们在文中定义的维数): $V$ 的维数是 $V$ 中能选取出的线性无关向量的最大个数.
]

#exercise[
  证明, 对于有限维空间 $V$, $V$ 的维数还可以这样定义: $V$ 的维数是 $V$ 中任意一组基中的向量个数.
]<ex:dim-eq-basis-card>

== 线性映射

=== 线性映射的定义

很大一部分数学研究的是具有特定结构的对象以及它们之间的映射. 在线性代数中, "具有特定结构的对象" 指的当然是线性空间; 它们之间的映射就是_线性映射_.

这里的映射指的当然不是随意选取的映射; 这样的映射太过随机, 没有研究的价值. 我们研究的是_保持对象结构_的映射. 一个线性映射是保持 "线性结构" 的映射. 换句话说, 我们希望一个空间在一个线性映射的作用下, "看起来仍然像一个线性空间".

举个例子. 我们知道直线和平面都是线性空间. 我们来构造一些从直线到平面的映射.

#canvas(
  {
    import cetz.draw: *
    rect((7, 3), (13, -2.5), stroke: gray + 0.5pt)
    set-style(
      stroke: gradient.linear(..color.map.crest) + 1.5pt,
    )
    line((0, 0), (5, 0))
    hobby(
      (7, -1.5),
      (10, 0),
      (10.5, 0.9),
      (13, 2),
      omega: .6,
    )
    arrowline((5.5, 0), (6.5, 0), stroke: 1pt)
  },
  scale: 70%,
  caption: [这不是一个线性映射],
)<not-lin-map>

@fig:not-lin-map 展示了一个直线到平面的映射. 在这个映射下, 直线变成了曲线, 因此看起来不再是一个线性空间了.

#canvas(
  {
    import cetz.draw: *
    rect((7, 3), (13, -2.5), stroke: gray + 0.5pt)
    set-style(
      stroke: gradient.linear(..color.map.crest) + 1.5pt,
    )
    line((0, 0), (5, 0))
    line((7, 1.5), (13, -1))
    arrowline((5.5, 0), (6.5, 0), stroke: 1pt)
  },
  scale: 70%,
  caption: [这是一个线性映射],
)<lin-map>

@fig:lin-map 展示了一个直线到平面的线性映射; 在这个映射下, 直线被映射到了平面里的一条直线, 所以看起来仍然是一个线性空间. #footnote[当然, 严格地说, 还需要这条直线经过平面上的0向量.]

再来看一些从平面到平面的例子. 方便起见, 我们选定平面的一组基.

#canvas(
  {
    import cetz.draw: *
    for i in range(-3, 4) {
      line((-3.5, i), (3.5, i), stroke: 0.5pt + gray)
      line((i, 3.5), (i, -3.5), stroke: 0.5pt + gray)
    }
    for i in range(-3, 4) {
      hobby(
        (5.5, i),
        (6.5, i + 0.2),
        (11.5, i - 0.2),
        (12.5, i),
        stroke: 0.5pt + gray,
      )
      hobby(
        (i + 9, 3.5),
        (i + 9.3, 1.5),
        (i + 8.7, -1.5),
        (i + 9, -3.5),
        stroke: 0.5pt + gray,
      )
    }
    arrowline(
      (0, 0),
      (0, 1),
      color: blue,
      label: $e_2$,
      anchor: "west",
    )
    arrowline(
      (0, 0),
      (1, 0),
      color: blue,
      label: $e_1$,
      anchor: "west",
    )

    arrowline((4, 0), (5, 0))
  },
  scale: 80%,
  caption: [一个平面到平面的映射],
  placement: auto,
)<plane-map-non-lin>

在@fig:plane-map-non-lin 所示的映射下, 平面确实 "看起来还是一个平面"; 但是它的线性结构被破坏了, 这一点从它网格变形可以看出来; 映射后的平面不再有向量加法等线性结构. 一个线性映射不能让网格弯曲变形.

#canvas(
  {
    import cetz.draw: *
    for i in range(-3, 4) {
      line((-3.5, i), (3.5, i), stroke: 0.5pt + gray)
      line((i, 3.5), (i, -3.5), stroke: 0.5pt + gray)
    }
    for i in range(-3, 4) {
      line(
        (5.5, 0.9 * (i - 0.2)),
        (12.5, 0.9 * (i + 0.2)),
        stroke: 0.5pt + gray,
      )
      line(
        (i + 9.4, 3.5),
        (i + 8.6, -3.5),
        stroke: 0.5pt + gray,
      )
    }
    arrowline(
      (0, 0),
      (0, 1),
      color: blue,
      label: $e_2$,
      anchor: "west",
    )
    arrowline(
      (0, 0),
      (1, 0),
      color: blue,
      label: $e_1$,
      anchor: "west",
    )

    arrowline((4, 0), (5, 0))

    arrowline(
      (9, 0),
      (10.015, 0.05),
      color: blue,
      label: $e_1$,
      anchor: "west",
    )
    arrowline(
      (9, 0),
      (9.105, 0.915),
      color: blue,
      label: $e_2$,
      anchor: "west",
    )
  },
  scale: 80%,
  placement: auto,
  caption: [一个平面到平面的线性映射],
)<plane-map-lin>

@fig:plane-map-lin 中所示的映射就是一个线性映射的例子; 在这个映射下, 尽管网格被压缩, 旋转, 但它基本的 "网格" 结构被保持了, 我们仍然可以在其上谈论向量加法, 向量数乘等等.

如何用数学的语言来描述 "保持线性结构" 这件事呢? 我们已经看到, 一个线性空间最为重要的结构是向量加法和数乘. 因此, 我们希望一个线性映射可以保持这两个结构. 这就引出了下面的定义.

#definition[
  假设 $U$ 和 $V$ 是两个线性空间. 一个从 $U$ 到 $V$ 的*线性映射* $phi$ 是一个映射 $phi:U->V$, 满足如下的条件:

  + (保持加法) 对于任意的向量 $u_1,u_2 in U$, $phi(u_1+u_2)=phi(u_1)+phi(u_2)$.

  + (保持数乘) 对于任意的向量 $u in U$ 和实数 $alpha$, $phi(alpha u)=alpha phi(u)$.

  (注意这里 $phi(u_1)$, $phi(u_2)$ 和 $phi(u)$ 都是 $V$ 中的向量.)
]

有时, 从线性空间映射到自身的线性映射 $V->V$ 也被叫做 $V$ 上的*线性变换*.

让我们先举一些线性映射的简单例子. 最简单的线性映射就是不改变任何元素的*恒等映射* $id_V:V->V$. 它是从 $V$ 到 $V$ 自身的线性映射, 并保持每一个向量都不动: $id_V (v)=v$ 对任何 $v in V$ 都成立.

如果让每一个向量都扩大相同的倍数, 最后的结果就是整个空间都同等地扩大了一个倍数 (如同用放大镜来看这个空间); 这样的操作也不影响空间的线性结构. 因此, 对于任何实数 $alpha$, 映射 $mu_alpha:V->V$, $mu_alpha (v)=alpha v$ 也是线性映射; 这种映射被称为*数量映射*, 因为它的作用和 $alpha$ 的数乘是一样的.

另一个简单的例子是*零映射* $0:U->V$; 顾名思义, 它把每个 $U$ 中的向量都映射到 $0 in V$. 虽然听起来有点奇怪, 但是零映射也是线性映射. 如果要验证定义, 会发现定义中的两条性质是这样的: $0=0+0$, $0=alpha dot 0$.

我们熟悉的许多平面上的变换都是线性变换. 例如: 关于一条过原点的直线对称; 关于原点对称; 关于原点旋转, 等等. 注意到这些变换都保持原点不动; 我们将在习题中看到, 一个线性映射必然将一个空间的零向量映到另一个空间的零向量, 因此, 一个到自身的线性变换一定保持零向量不动.

=== 线性映射的矩阵表示

我们知道, 如果给线性空间选定了一组基, 那么空间中的每一个向量可以唯一地写成基向量的线性组合.

对于一个线性映射 $phi:U->V$, 这里 $U$ 是 $m$ 维空间而 $V$ 是 $n$ 维空间, 如果我们在 $U$ 中选定了一组基 $u_1,u_2,...,u_m$, 那么因为 $phi$ 保持线性结构, 我们只需要知道 $phi(u_1),phi(u_2),...,phi(u_m)$ 的值, 就可以线性组合出 $U$ 中每一个向量的映射值. 如果将 $phi(u_i)$ 记作 $w_i$, 我们就可以用一组 $V$ 中的向量 $mat(w_1, w_2, ..., w_m)$ 来表示 $phi$ 这个映射.

现在, 如果给 $V$ 也选定一组基 $v_1,v_2,...,v_n$, 那么每一个 $w_i$ 都可以写成 $n$ 维列向量的形式: $w_i=vec(a_(1 i), a_(2 i), dots.v, a_(n i))$. 因此, 一组向量 $mat(w_1, w_2, ..., w_m)$ 就可以写成一个由实数构成的 *$n$ 行 $m$ 列矩阵*, 或者 *$n times m$ 矩阵*:

$
  mat(
    a_(1 1), a_(1 2), dots.c, a_(1 m);
    a_(2 1), a_(2 2), dots.c, a_(2 m);
    dots.v, dots.v, dots.down, dots.v;
    a_(n 1), a_(n 2), dots.c, a_(n m)
  )
$

我们可以用这个矩阵来代表 $phi$ 这个映射; 因此, 它也被称为 $phi$ 在基 $u_1,...,u_m$ 和 $v_1,...,v_n$ 的*矩阵表示*, 记为 $[phi]$.

矩阵通常用大写字母 (例如 $M$, $A$, 等等) 表示, 其中的元素用下标 (例如 $m_(i j)$) 表示, 下标的顺序和我们在上文写的相同. 由元素 $m_(i j)$ 构成的 $n times m$ 矩阵记作 $(m_(i j))_(n times m)$.

特别地, 如果 $phi:V->V$ 是从 $V$ 到自身的线性变换, 这里 $V$ 是 $n$ 维空间, 那么 我们通常取 $u_1,u_2,...,u_m$ 和 $v_1,v_2,...,v_n$ 为同一组 $V$ 中的基. 这样得到的矩阵一定是一个 $n$ 行 $n$ 列的矩阵. 这样的矩阵也被叫做*方阵*.

以上的逻辑过程有点长, 我们可以用一些例子来熟悉用矩阵来表示线性映射的含义.

#example[
  在下图左侧, 我们在平面上选定了一组基 $e_1,e_2$. 我们使用这组基下的坐标表示, 那么 $e_1=vec(1, 0)$, $e_2=vec(0, 1)$. 我们考虑一个旋转 $45 degree$ 的线性变换 $rho$.

  #canvas(
    {
      import cetz.draw: *
      for i in range(-3, 4) {
        line((-3.5, i), (3.5, i), stroke: 0.5pt + gray)
        line((i, -3.5), (i, 3.5), stroke: 0.5pt + gray)
      }
      group({
        translate(x: 10)
        for i in range(-3, 4) {
          line((-3.5, i), (3.5, i), stroke: 0.2pt + gray)
          line(
            (i, -3.5),
            (i, 3.5),
            stroke: 0.2pt + gray,
          )
        }
        group({
          rotate(origin: (0, 0), z: 45deg)
          for i in range(-3, 4) {
            line(
              (-3.5, i),
              (3.5, i),
              stroke: 0.7pt + blue.lighten(40%),
            )
            line(
              (i, -3.5),
              (i, 3.5),
              stroke: 0.7pt + blue.lighten(40%),
            )
          }
          arrowline(
            (0, 0),
            (1, 0),
            label: $phi(e_1)$,
            anchor: "west",
            color: blue,
          )
          arrowline(
            (0, 0),
            (0, 1),
            label: $phi(e_2)$,
            anchor: "east",
            color: blue,
          )
        })
      })
      arrowline(
        (0, 0),
        (1, 0),
        label: $e_1$,
        anchor: "north-west",
      )
      arrowline(
        (0, 0),
        (0, 1),
        label: $e_2$,
        anchor: "south-east",
      )

      arrowline((4, 0), (5, 0))
    },
    scale: 80%,
    placement: auto,
    caption: [旋转 $45 degree$],
  )

  在这个变换下, $e_1$ 变成了 $vec(sqrt(2)/2, sqrt(2)/2)$, $e_2$ 变成了 $vec(-sqrt(2)/2, sqrt(2)/2)$. 因此, 在 $e_1,e_2$ 这组基下, $rho$ 的矩阵表示是

  $
    mat(sqrt(2)/2, -sqrt(2)/2; sqrt(2)/2, sqrt(2)/2).
  $
]<eg:plane-rotation>

#example[
  我们再来看一个例子. 和上一个例子一样, 我们在平面上选定了一组基 $e_1,e_2$. 我们使用这组基下的坐标表示, 那么 $e_1=vec(1, 0)$, $e_2=vec(0, 1)$. 我们考虑把所有向量全部垂直地投影到 $e_1$ 所在直线上的线性映射 $pi$. 因此, $pi(vec(x, y))=vec(x, 0)$.

  #canvas(
    {
      import cetz.draw: *
      for i in range(-3, 4) {
        line((-3.5, i), (3.5, i), stroke: 0.5pt + gray)
        line((i, -3.5), (i, 3.5), stroke: 0.5pt + gray)
      }
      line((-3.5, 0), (3.5, 0), stroke: 0.7pt)
      group({
        for i in range(-3, 4) {
          arrowline(
            (i, 3.5),
            (i, 0.2),
            stroke: (dash: "dashed"),
            color: blue.lighten(30%),
          )
          arrowline(
            (i, -3.5),
            (i, -0.2),
            stroke: (dash: "dashed"),
            color: blue.lighten(30%),
          )
        }
      })
      group({
        translate(x: 9)
        for i in range(-3, 4) {
          line((-3.5, i), (3.5, i), stroke: 0.2pt + gray)
          line(
            (i, -3.5),
            (i, 3.5),
            stroke: 0.2pt + gray,
          )
        }
        line(
          (-3.5, 0),
          (3.5, 0),
          stroke: 0.7pt + blue.lighten(30%),
        )
        arrowline(
          (0, 0),
          (1, 0),
          label: $phi(e_1)$,
          anchor: "north-west",
          color: blue,
        )
        content((0, 0), $phi(e_2)=0$, anchor: "south-east")
        circle((0, 0), radius: (0.07, 0.07), fill: blue)
      })
      arrowline(
        (0, 0),
        (1, 0),
        label: $e_1$,
        anchor: "north-west",
      )
      arrowline(
        (0, 0),
        (0, 1),
        label: $e_2$,
        anchor: "south-east",
      )

      arrowline((4, 0), (5, 0))
    },
    scale: 80%,
    caption: [垂直投影到 $x$ 轴],
    placement: auto,
  )

  读者可能会很奇怪: 在这个映射下, 平面被压缩成了一条直线, 那它的线性结构还能被保持吗? 答案是可以的; 这可以通过直接验证定义来说明, 当然我们仍然试图给出一个几何上的直观解释. 我们可以认为我们将网格 "压缩" 到了一条直线上; 原先每一条纵向的网格线都被压缩成了直线上的一个点. 因此, 网格的结构还在, 只不过我们已经看不见纵向的网格线了; 换句话说, 我们忽略了纵向的分量. 这种 "忽略一个方向" 的思想在以后会很有用.

  在这个变换下, $e_1$ 保持不动, 即 $pi(vec(1, 0))=vec(1, 0)$; 而 $e_2$ 变成了 $0$. 因此, 在 $e_1,e_2$ 这组基下, $phi$ 的矩阵表示是

  $
    mat(1, 0; 0, 0).
  $

  当然, 我们一再强调, 平面上有很多组不同的基的选取; 比如, 我们选取另外一组基, $e'_1,e'_2$. 它们与原来的基 $e_1,e_2$ 的关系是 $e'_1=e_1$, $e'_2=e_2-e_1$.

  #canvas(
    {
      import cetz.draw: *
      for i in range(-3, 4) {
        line((-3.5, i), (3.5, i), stroke: 0.5pt + gray)
      }
      for i in range(0, 7) {
        line(
          (-3.5, -2.5 + i),
          (-2.5 + i, -3.5),
          stroke: 0.5pt + gray,
        )
      }
      for i in range(0, 6) {
        line(
          (3.5, 2.5 - i),
          (2.5 - i, 3.5),
          stroke: 0.5pt + gray,
        )
      }
      line((-3.5, 0), (3.5, 0), stroke: 0.7pt)
      group({
        for i in range(-3, 4) {
          arrowline(
            (i, 3.5),
            (i, 0.2),
            stroke: (dash: "dashed"),
            color: blue.lighten(30%),
          )
          arrowline(
            (i, -3.5),
            (i, -0.2),
            stroke: (dash: "dashed"),
            color: blue.lighten(30%),
          )
        }
      })
      group({
        translate(x: 9)
        for i in range(-3, 4) {
          line((-3.5, i), (3.5, i), stroke: 0.5pt + gray)
        }
        for i in range(0, 7) {
          line(
            (-3.5, -2.5 + i),
            (-2.5 + i, -3.5),
            stroke: 0.5pt + gray,
          )
        }
        for i in range(0, 6) {
          line(
            (3.5, 2.5 - i),
            (2.5 - i, 3.5),
            stroke: 0.5pt + gray,
          )
        }
        line(
          (-3.5, 0),
          (3.5, 0),
          stroke: 0.7pt + blue.lighten(30%),
        )
        arrowline(
          (0, 0),
          (1, 0),
          label: $phi(e'_1)$,
          anchor: "north-west",
          color: blue,
        )
        arrowline(
          (0, 0),
          (-1, 0),
          label: $phi(e'_2)$,
          anchor: "south-east",
          color: blue,
        )
        circle((0, 0), radius: (0.05, 0.05), fill: blue)
      })
      arrowline(
        (0, 0),
        (1, 0),
        label: $e'_1$,
        anchor: "north-west",
      )
      arrowline(
        (0, 0),
        (-1, 1),
        label: $e'_2$,
        anchor: "south-east",
      )

      arrowline((4, 0), (5, 0))
    },
    scale: 80%,
    placement: auto,
    caption: [另一组基下的视角],
  )

  在这一组新的基下, $pi(e'_1)=vec(1, 0)$, $pi(e'_2)=vec(-1, 0)$. #footnote[注意这里的坐标表示也是在新的基 $e'_1,e'_2$ 下的.] 因此, $phi$ 在 $e'_1,e'_2$ 这一组基下的矩阵表示是

  $
    mat(1, -1; 0, 0).
  $

  注意到, 在不同的基下, _同一个线性映射也会有不同的矩阵表示_. 像这样, 由同一个线性变换 $pi:V->V$ 出发, 选用 $V$ 中两组不同的基, 可以得到同一个线性映射在两组基下的两个不同的矩阵表示; 那么, 这两个矩阵被称为是*相似*的. 例如, $mat(1, 0; 0, 0)$ 和 $mat(1, -1; 0, 0)$ 就是相似的.

  相似矩阵用 $~$ 来表示: 例如, $M$ 和 $N$ 相似, 记为 $M~N$.
]<eg:plane-ortho-proj>

#example[
  我们来看一个更加抽象一些的例子. 我们在@ex:fin-deg-poly 中证明了, 所有次数不超过 $d$ 的一元多项式构成一个 $d+1$ 维线性空间. 我们把这个空间记为 $P_d$. 我们考虑一个 $P_3->P_2$ 的线性映射 $dif/(dif x)$, 它把多项式 $f(x)=a_3 x^3+a_2 x^2+a_1 x+a_0$ 映射到 $dif/(dif x) f=3a_3 x^2+2a_2 x+a_1$ (也就是通常的求导操作).

  根据求导法则, 我们可以验证 $dif/(dif x)$ 确实是一个线性映射. 我们现在给 $P_3$ 选定一组基 $1,x,x^2,x^3$, 给 $P_2$ 选定一组基 $1,x,x^2$, 那么 $dif/(dif x)$ 会把 $a_3 x^3+a_2 x^2+a_1 x+a_0=vec(a_0, a_1, a_2, a_3)$ 映射到 $3a_3 x^2+2a_2 x+a_1=vec(a_1, 2a_2, 3a_3)$. 因此可以计算得出

  $
    dif/(dif x) vec(1, 0, 0, 0)=vec(0, 0, 0); quad
    dif/(dif x) vec(0, 1, 0, 0)=vec(1, 0, 0); quad
    dif/(dif x) vec(0, 0, 1, 0)=vec(0, 2, 0); quad
    dif/(dif x) vec(0, 0, 0, 1)=vec(0, 0, 3).
  $

  因此, 在这一组特定的基的选取下, 求导运算符 $dif/(dif x)$ 的矩阵表示是

  $
    mat(0, 1, 0, 0; 0, 0, 2, 0; 0, 0, 0, 3).
  $
]<eg:poly-lin-map>

一个特殊的矩阵是*恒等矩阵*, 它是恒等变换 $id_V$ 的矩阵表示. 在任何一组基下, $id_V$ 都把 $vec(1,0,dots.v,0)$ 映射到它自己, 等等; 因此, $id_V$ 的矩阵表示为

$
  mat(1,0,0,dots.c,0;0,1,0,dots.c,0;0,0,1,dots.c,0;dots.v,dots.v,dots.v,dots.down,dots.v;0,0,0,dots.v,1).
$

如果 $dim V=n$, 那么这是一个 $n times n$ 方阵, 通常记为 $I_n$ 或简记为 $I$.

更一般地, 考虑 "放大变换" $mu_alpha (v)=alpha v$ 的矩阵表示. 在任何一组基下, $mu_alpha$ 都把 $vec(1,0,dots.v,0)$ 映射到 $vec(alpha,0,dots.v,0)$, 等等; 因此, $mu_alpha$ 的矩阵表示为

$
  mat(alpha,0,0,dots.c,0;0,alpha,0,dots.c,0;0,0,alpha,dots.c,0;dots.v,dots.v,dots.v,dots.down,dots.v;0,0,0,dots.v,alpha).
$

像这样, 只有对角线上的数字非零且对角线上的数字全部相等的矩阵叫做*数量矩阵*, 因为它们对应的线性变换和数乘的作用是一样的.

当然, 零映射的矩阵表示就是每一个数都是0的矩阵:

$
  mat(0,0,dots.c,0;0,0,dots.c,0;dots.v,dots.v,dots.down,dots.v;0,0,dots.c,0).
$

这样的矩阵也被叫做*零矩阵*, 记作 $0$.

使用坐标表示和矩阵表示可以很方便地计算一个线性映射作用在一个向量上的结果. 假设 $U$ 和 $V$ 上选定一组基 (从而我们可以使用向量的坐标表示和线性映射的矩阵表示), $phi:U->V$ 是线性映射, 矩阵表示为

$
  mat(
    a_(1 1), a_(1 2), dots.c, a_(1 m);
    a_(2 1), a_(2 2), dots.c, a_(2 m);
    dots.v, dots.v, dots.down, dots.v;
    a_(n 1), a_(n 2), dots.c, a_(n m)
  ).
$

我们想要计算一个向量在 $phi$ 下的值, $phi(vec(x_1, x_2, dots.v, x_m))$. 第一步是将 $vec(x_1, x_2, dots.v, x_m)$ 写成基向量的线性组合:

$
  vec(x_1, x_2, dots.v, x_m)=x_1 vec(1, 0, dots.v, 0)+x_2 vec(0, 1, dots.v, 0)+...+x_m vec(0, 0, dots.v, 1).
$

接下来, 我们用线性映射的性质, 分别计算其中的每一项然后相加:

$
  phi(vec(x_1, x_2, dots.v, x_m))=&phi(x_1 vec(1, 0, dots.v, 0)+x_2 vec(0, 1, dots.v, 0)+...+x_m vec(0, 0, dots.v, 1))\
  =&phi(x_1 vec(1, 0, dots.v, 0))+phi(x_2 vec(0, 1, dots.v, 0))+...+phi(x_m vec(0, 0, dots.v, 1))\
  =&x_1 phi(vec(1, 0, dots.v, 0))+x_2 phi(vec(0, 1, dots.v, 0))+...+x_m phi(vec(0, 0, dots.v, 1)).
$

根据矩阵表示的定义, 我们已经知道 $phi(vec(1,0,dots.v,0))=vec(a_(1 1),a_(2 1),dots.v,a_(n 1))$, 等等. 带入就可以得到

$
  phi(vec(x_1, x_2, dots.v, x_m))=&x_1 phi(vec(1, 0, dots.v, 0))+x_2 phi(vec(0, 1, dots.v, 0))+...+x_m phi(vec(0, 0, dots.v, 1))\
  =&x_1 vec(a_(1 1),a_(2 1),dots.v,a_(n 1))+x_2 vec(a_(1 2),a_(2 2),dots.v,a_(n 2))+...+x_m vec(a_(1 m),a_(2 m),dots.v,a_(n m))\
  =&vec(
    x_1 a_(1 1)+x_2 a_(1 2)+...+x_m a_(1 m),
    x_1 a_(2 1)+x_2 a_(2 2)+...+x_m a_(2 m),
    dots.v,
    x_1 a_(n 1)+x_2 a_(n 2)+...+x_m a_(n m)
  ).
$

当使用矩阵表示和坐标表示时, 我们经常将 $phi(v)$ 写成矩阵和向量相乘的形式#footnote[虽然这里不是乘法运算, 我们只是使用乘法的记号.]. 因此, 上面的推导可以总结为:

$
  mat(
    a_(1 1), a_(1 2), dots.c, a_(1 m);
    a_(2 1), a_(2 2), dots.c, a_(2 m);
    dots.v, dots.v, dots.down, dots.v;
    a_(n 1), a_(n 2), dots.c, a_(n m)
  ) dot vec(x_1,x_2,dots.v,x_m)=vec(x_1 a_(1 1)+x_2 a_(1 2)+...+x_m a_(1 m),x_1 a_(2 1)+x_2 a_(2 2)+...+x_m a_(2 m),dots.v,x_1 a_(m 1)+x_2 a_(m 2)+...+x_m a_(n m)).
$

也就是说, 为了得到结果的第 $i$ 个数, 我们将矩阵的第 $i$ 行取出来, 将其中的 $m$ 个数字和 $x_1,x_2,...,x_m$ 分别相乘并求和.

=== 线性映射的复合, 数乘与加法

通常映射或者变换都不是单独出现的. 我们需要一个接一个地应用许多变换, 例如先旋转再缩放, 先平移再对称, 等等. 因此, 很自然地, 我们会考虑许多线性映射的复合.

假设 $phi:U->V$ 和 $psi:V->W$ 是两个线性映射. 我们知道, 线性映射是保持线性结构的映射; 因此, 自然地, 如果我们先用 $phi$ 从 $U$ 映射到 $V$, 再用 $psi$ 从 $V$ 映射到 $W$, 那么每一步都应该保持了线性结构, 所以它们的*复合*, 也就是先 $phi$ 再 $psi$, 也应该是线性映射. $phi$ 和 $psi$ 的复合记为 $psi compose phi$, 定义为 $psi compose phi:U->W$, $(psi compose phi)(u)=psi(phi(u))$. #footnote[注意这里书写的顺序和映射的顺序是反过来的.]

#example[
  我们考虑两个平面上的线性变换: $phi$ 是旋转 $90 degree$; $psi$ 是关于 $x$ 轴对称.

  #canvas(
    {
      import cetz.draw: *
      group({
        content((-1, 0.5), $phi:$)
        arrowline((0, 0), (1, 0), label: $e_1$, anchor: "north-west", color: orange)
        arrowline((0, 0), (0, 1), label: $e_2$, anchor: "south-east", color: blue)
        arrowline((2, 0.5), (3, 0.5))
        arrowline((5, 0), (5, 1), label: $e_1$, anchor: "south-west", color: orange)
        arrowline((5, 0), (4, 0), label: $e_2$, anchor: "north-east", color: blue)
      })
      group({
        translate(y: -2)
        content((-1, 0.5), $psi:$)
        arrowline((0, 0), (1, 0), label: $e_1$, anchor: "north-west", color: orange)
        arrowline((0, 0), (0, 1), label: $e_2$, anchor: "south-east", color: blue)
        arrowline((2, 0.5), (3, 0.5))
        arrowline((4, 1), (5, 1), label: $e_1$, anchor: "south-west", color: orange)
        arrowline((4, 1), (4, 0), label: $e_2$, anchor: "north-east", color: blue)
      })
    },
    caption: [两个线性变换的图示],
    placement: auto,
  )<plane-lin-map-comp-fig>
  如果选定如@fig:plane-lin-map-comp-fig 所示的 $e_1,e_2$ 作为基, 用矩阵写出来, 那么 $[phi]=mat(0,-1;1,0)$, $[psi]=mat(1,0;0,-1)$.

  如果我们先做 $phi$, 再做 $psi$, 也就是 $psi compose phi$, 那么就会得到下面@fig:plane-lin-map-comp-fig-2 的线性映射.

  #canvas(
    {
      arrowline((0, 0), (1, 0), label: $e_1$, anchor: "north-west", color: orange)
      arrowline((0, 0), (0, 1), label: $e_2$, anchor: "south-east", color: blue)
      arrowline((2, 0.5), (3, 0.5))
      arrowline((5, 0), (5, 1), label: $e_1$, anchor: "south-west", color: orange)
      arrowline((5, 0), (4, 0), label: $e_2$, anchor: "north-east", color: blue)
      arrowline((6, 0.5), (7, 0.5))
      arrowline((9, 1), (9, 0), label: $e_1$, anchor: "north-west", color: orange)
      arrowline((9, 1), (8, 1), label: $e_2$, anchor: "south-east", color: blue)
      cetz.draw.content((2.5, 1), $phi$)
      cetz.draw.content((6.5, 1), $psi$)
    },
    caption: [$psi compose phi$ 的图示],
    placement: auto
  )<plane-lin-map-comp-fig-2>

  因此, $psi compose phi$ 是关于倾斜 $135 degree$ 直线的反射. 用矩阵写出来, $[psi compose phi]=mat(0,-1;-1,0)$.
  
  如果我们先做 $psi$, 再做 $phi$, 也就是 $phi compose psi$, 那么就会得到下面@fig:plane-lin-map-comp-fig-3 的线性映射.
  
  #canvas(
    {
      arrowline((0, 0), (1, 0), label: $e_1$, anchor: "north-west", color: orange)
      arrowline((0, 0), (0, 1), label: $e_2$, anchor: "south-east", color: blue)
      arrowline((2, 0.5), (3, 0.5))
      arrowline((4, 1), (5, 1), label: $e_1$, anchor: "south-west", color: orange)
      arrowline((4, 1), (4, 0), label: $e_2$, anchor: "north-east", color: blue)
      arrowline((6, 0.5), (7, 0.5))
      arrowline((8, 0), (9, 0), label: $e_2$, anchor: "north-west", color: blue)
      arrowline((8, 0), (8, 1), label: $e_1$, anchor: "south-east", color: orange)
      cetz.draw.content((2.5, 1), $psi$)
      cetz.draw.content((6.5, 1), $phi$)
    },
    caption: [$psi compose phi$ 的图示]
  )<plane-lin-map-comp-fig-3>

  因此, $phi compose psi$ 是关于倾斜 $45 degree$ 直线的反射. 用矩阵写出来, $[phi compose psi]=mat(0,1;1,0)$.
]<eg:plane-lin-map-comp>

上面这个例子说明, _复合的顺序是重要的_; 调换复合的顺序会产生截然不同的结果.

在复合操作里, 恒等变换占有特殊的地位. 如果 $phi:U->V$ 是任何一个线性映射, 那么 $phi$ 与 $V$ 上的恒等变换 $id_V:V->V$ 的复合还是 $phi$, 因为 $id_V$ 没有改变任何东西. 写成符号, 也就是: $id_V compose phi=phi$. 类似地, 如果 $id_U:U->U$ 是 $U$ 上的恒等变换, 那么 $phi compose id_U=phi$.

我们知道矩阵表示是一个简化描述与计算的方式. 那么, 如何用矩阵表示计算线性映射的复合呢?

假设 $U$, $V$, $W$ 上分别选定了一组基, $phi:U->V$, $psi:V->W$ 的矩阵表示分别为 $[phi]=(a_(i j))_(n times m)$ 和 $[psi]=(b_(i j))_(k times n)$, 这里 $m$, $n$, $k$ 分别是 $U$, $V$, $W$ 的维数. 我们来研究如何计算 $[psi compose phi]$ 的第1列.

我们知道, 矩阵的第1列就是 在它对应的线性变换下, $vec(1,0,dots.v,0)$ 的值是多少. 为了知道这一点, 我们分两步来分析: 第一步, 在 $phi$ 的作用下, $vec(1,0,dots.v,0)$ 变为 $[phi]$ 的第1列. 第二步, 对第一步的结果应用映射 $psi$. 我们知道, 为了得到一个向量 $v in V$ 在映射 $psi$ 下的结果的第 $i$ 个数 (也就是坐标表示中第 $i$ 行的数), 我们将 $[psi]$ 的第 $i$ 行取出来, 将其中的 $n$ 个数与 $v$ 的坐标表示中的 $n$ 个数分别相乘并求和. 在这里, $v$ 正是 $[phi]$ 的第1列. 因此, 我们可以这样得到 $[psi compose phi]$ 位于第1列第 $i$ 行的数: 将 $[phi]$ 的第1列和 $[psi]$ 的第 $i$ 行取出, 它们各含有 $n$ 个数; 将它们对应相乘并求和即可.

我们可以类似地给出 $[psi compose phi]$ 第 $y$ 行 $x$ 列的元素的计算方法:

$
  [psi compose phi]_(y x)=b_(y 1) a_(1 x)+b_(y 2) a_(2 x)+...+b_(y n) a_(n 1),
$

也就是说, 将 $[phi]$ 的第 $x$ 列取出来, 将 $[psi]$ 的第 $y$ 行取出来, 然后将它们各含的 $n$ 个数对应乘起来并相加.

像这样使用两个矩阵, 经过运算得到的新矩阵, 称为*矩阵乘法*#footnote[同样的, 我们只是使用乘法的记号, 但是这并不是乘法; 本质上这还是线性映射的复合]. 因此, 我们也可以写 $[psi compose phi]=[psi] dot [phi]$.

#example[
  我们用矩阵表示来计算@eg:plane-lin-map-comp 中两个映射的复合. 回忆 $[phi]=mat(0,-1;1,0)$, $[psi]=mat(1,0;0,-1)$. 我们计算 $[psi compose phi]$ 的第一行第一列的元素. 取出 $[phi]$ 的第一列: $mat(0;1)$ 和 $[psi]$ 的第一行: $mat(1,0)$, 将它们的数对应相乘并求和: $0 dot 1+1 dot 0=0$. 因此, $[psi compose phi]$ 的第一行第一列是 $0$. 类似计算剩下的数, 我们得到

  $
    [psi compose phi]=mat(0,-1;-1,0),
  $

  和我们在@eg:plane-lin-map-comp 中得到的吻合.
]

本质上, 对两个矩阵算乘法就是对它们所代表的线性映射做复合. 因此,

+ 显然我们只能对 $U->V$ 和 $V->W$ 的两个映射做复合, 所以我们只能对大小为 $k times n$ 和大小为 $n times m$ 的两个矩阵做乘法.

+ 函数复合是满足结合律的; 如果有三个函数 $f$, $g$, $h$, 那么计算 $f(g(h(x)))$ 时, 先算哪个函数并不重要. 因此, 相应地, 矩阵乘法也满足结合律.

+ 函数复合是_不满足交换律的_, 正如我们在@eg:plane-lin-map-comp 中看到的一样. 因此, 矩阵乘法_不满足交换律_.

+ 恒等矩阵 $I$ 是一个特殊的矩阵; 它代表的是线性空间上的恒等变换. 因此, 对于任何矩阵 $A$, $I dot A=A$, 且 $A dot I=A$. #footnote[这里需要选取一个合适大小的 $I$, 来保证我们确实可以做乘法.]\

线性映射的复合讨论的是线性映射一个接一个地作用在空间上的结果. 现在假设 $phi_1,phi_2:U->V$ 是两个线性映射, 我们想要考虑它们同时作用在 $U$ 上的结果. 因此, 它们的效果应该是叠加的, 也就是说, 把 $u$ 映射到 $phi_1 (u)+phi_2 (u)$. 像这样叠加两个线性映射, 得到的线性映射称为两个线性映射的*和* $phi_1+phi_2$. 用符号将定义写出来, 也就是 $(phi_1+phi_2)(u)=phi_1 (u)+phi_2 (u)$. 容易验证, 像这样定义出来的映射也是线性映射.

自然地, 我们可以将一个线性映射 $phi:U->V$ 和自己叠加, 例如 $phi+phi$, 得到的线性映射就是将 $phi$ 的效果翻倍: $(phi+phi)(u)=2 dot phi(u)$. 因此, 我们也可以很自然地考虑线性映射的数乘. 假设 $alpha$ 是一个实数, 那么 $alpha phi:U->V$ 是一个 "将 $phi$ 的效果变为 $alpha$ 倍" 的线性映射: $(alpha phi)(u)=alpha dot phi(u)$.

读者可能会觉得很熟悉: 我们可以对线性映射做加法和数乘 -- 这不就是向量的两个基本性质吗? 答案: 是的! 所有从 $U$ 到 $V$ 的线性映射在上面所述的加法和数乘下, 可以构成一个线性空间, 一般记为 $Hom(U,V)$. 这个定义可能现在看来比较抽象, 读者可以花一些时间体会一下背后的想法; 不过我们暂时用不到它, 它的重要性会在之后展现出来.

我们简要地介绍线性映射的加法和数乘对应的矩阵上的操作. 假设 $phi_1,phi_2:U->V$ 是线性映射, $alpha$ 是实数. 那么 $phi_1$, $phi_2$, $phi_1+phi_2$ 和 $alpha phi_1$ 的矩阵表示的大小都是一样的 (因为它们都是 $U->V$ 的映射). $phi_1+phi_2$ 的矩阵表示就是将 $[phi_1]$ 和 $[phi_2]$ 对应位置的数相加: $[phi_1+phi_2]_(i j)=[phi_1]_(i j)+[phi_2]_(i j)$. $alpha phi_1$ 的矩阵表示则就是将 $[phi_1]$ 中的每个数都乘以 $alpha$: $[alpha phi_1]_(i j)=alpha [phi_1]_(i j)$.

=== 逆映射与同构

我们已经见过了许多线性映射的例子. 读者可能注意到一些映射和另一些映射不太一样. 我们来看两个例子: 一个是@eg:plane-rotation, 平面上旋转 $45 degree$ 的映射, 我们记作 $rho$; 另一个是@eg:plane-ortho-proj 中的投影映射, 将每个点都垂直投影到 $x$ 轴上, 我们记作 $pi$. 前者将平面映射到了平面, 而后者将整个平面压缩成了一条线.

它们最直观的区别是: 前者是一个双射, 而后者不是. 我们可以通过反向旋转 $45 degree$ 来抵消 $rho$ 的作用, 但是我们没有办法从一条直线 "变回" 一个平面来抵消 $pi$ 的作用. 因此, _可逆性_是线性映射的一个重要性质.

假设 $phi:U->V$ 是一个线性映射. 直观上来说, 如果 $psi:V->U$ 可以在复合 $phi$ 之后 "抵消 $phi$ 的作用", 我们就称 $psi$ 是 $phi$ 的逆映射. 但是我们知道, 映射的顺序很重要; 先作用 $phi$ 还是先作用 $psi$ 是有本质区别的. 因此, 我们要求无论以什么顺序复合, $psi$ 都要抵消 $phi$. 也就是说, 下面的两个映射

$
  psi compose phi: U->U, quad phi compose psi: V->V
$

都是恒等映射, 即

$
  psi compose phi=id_U, quad phi compose psi=id_V.
$

如果 $phi$ 和 $psi$ 满足上面这两条要求, 我们就称 $psi$ 是 $phi$ 的*逆映射*, 同时 $phi$ 也是 $psi$ 的逆映射.

如果我们使用矩阵表示, 那么 $[psi]$ 被称为 $[phi]$ 的*逆矩阵*; 同时 $[phi]$ 是 $[psi]$ 的逆矩阵. 也就是说, 逆矩阵是逆映射的矩阵表示. 如果一个矩阵有逆矩阵, 称它为*可逆矩阵*.

逆映射不总是存在的. 例如, 旋转 $45 degree$ 的映射 $rho$ 就有一个逆映射, 也就是反方向旋转 $45 degree$. 但是投影映射 $pi$ 就没有逆映射. 那么, 什么样的映射存在逆映射呢?

假设 $phi:U->V$ 是线性映射, 而且有逆映射 $psi$. 首先, $phi$ 应该是单射. 否则, 如果 $phi(u)=phi(v)$ 对于 $u!=v$ 成立, 那么 $psi(phi(u))=psi(phi(v))$. 但是 $psi(phi(u))=u$, $psi(phi(v))=v$, 矛盾! 其次, $phi$ 还应该是满射, 因为对 $V$ 中的每一个向量 $w$, $phi$ 都能取到 $w$: $phi(psi(w))=w$. 所以, $phi$ 应该是一个双射, 也就是说, $phi$ 是 $U$ 到 $V$ 的一一对应.

反过来, 如果 $phi:U->V$ 是双射, 我们就可以取它的反函数 $phi^(-1)$. 也就是说, 对每一个 $v in V$, 因为 $phi$ 是满射, 都存在一个 $u in U$ 满足 $phi(u)=v$; 又因为 $phi$ 是单射, 这样的 $u$ 是唯一的, 所以我们可以定义反函数 $phi^(-1)$. 很容易验证 $phi^(-1)$ 就是 $phi$ 的一个逆映射. (注意, 这里要验证 $phi^(-1)$ 确实是一个线性映射; 我们将在习题中验证这一点.) 因此, 一个线性映射存在逆映射, 当且仅当它是双射. 也因此, 我们通常将 $phi$ 的逆映射记为 $phi^(-1)$.

如果一个线性映射 $phi:U->V$ 是双射, 我们称 $phi$ 是从 $U$ 到 $V$ 的*同构*, 而空间 $U$ 和 $V$ 是*同构的*. 因此,

#proposition[
  一个线性映射存在逆映射, 当且仅当它是一个同构.
]

顾名思义, 同构的意思就是 "结构相同"; 同构的空间拥有相同的结构. 这也很好理解: $phi$ 是一个双射, 也就是说, $phi$ 是一一对应; 而且 $phi$ 是线性映射, 所以 $phi$ 保持了线性结构. 所以, $U$ 中的向量可以以一种保持线性结构的方式与 $V$ 中的向量一一对应起来, 它们自然拥有相同的结构. 某种程度上来说, 同构的空间看起来就是一样的; 从代数结构的角度来看, 我们无法 "分辨" 同构的空间.

事实上, 对于给定的非负整数 $d$, 所有 $d$ 维空间 "看起来都是一样的":

#theorem[
  所有 $d$ 维线性空间两两同构.
]<thm:same-dim-iso>

#proof[
  假设 $U$ 和 $V$ 是 $d$ 维空间, 因此, $U$ 有一组 $d$ 个向量构成的基 $u_1,u_2,...,u_d$, $V$ 有一组 $d$ 个向量构成的基 $v_1,v_2,...,v_d$.
  
  我们现在构造线性映射 $phi:U->V$ 和 $psi:V->U$ 如下:
  
  $
    phi(u_1)=v_1,phi(u_2)=v_2,...,phi(u_d)=v_d;\
    psi(v_1)=u_1,psi(v_2)=u_2,...,psi(v_d)=u_d.
  $
  
  对于其它的向量, 因为它们都可以唯一地写成基向量的线性组合, 我们可以如下进行*线性延拓*:

  $
    phi(alpha_1 u_1+alpha_2 u_2+...+alpha_d u_d)=&alpha_1 phi(u_1)+alpha_2 phi(u_2)+...+alpha_d phi(u_d)\
    =&alpha_1 v_1+alpha_2 v_2+...+alpha_d v_d,\
    psi(beta_1 v_1+beta_2 v_2+...+beta_d v_d)=&beta_1 psi(v_1)+beta_2 psi(v_2)+...+beta_d psi(v_d)\
    =&beta_1 u_1+beta_2 u_2+...+beta_d u_d.
  $

  因此, 我们就定义出了这两个线性映射, 而且很容易验证 $psi compose phi=id_U$, $phi compose psi=id_V$; 因此, $phi$ 是 $U$ 到 $V$ 的同构.
]

这也是为什么我们可以说 "1维空间是一条直线", 或者 "2维空间是一个平面"; 并不是因为所有的2维空间都是几何上所说的平面, 而是因为所有2维空间的线性结构都和平面的线性结构相同.

#example[
  一类比较特殊的同构是由*换基*的操作产生的. 假设我们原来为空间 $V$ 选定了一组基 $e_1,e_2,...,e_d$. 现在我们想要换一组基, 例如, 换成 $v_1,v_2,...,v_d$. 问题是: 原来坐标表示为列向量 $vec(a_1,a_2,dots.v,a_d)$ 的向量, 在换了一组基之后, 列向量应该是什么样的?

  我们来定义一个映射 $phi:V->V$, 它将 $e_i$ 映射到 $v_i$, 并线性延拓到整个空间上去; 于是, 我们得到了一个线性映射 $phi:V->V$. 类似@thm:same-dim-iso, $phi$ 是 $V$ 到自身的一个同构. 因此, $phi$ 有逆映射, 记作 $phi^(-1)$; $phi^(-1)$ 将 $v_i$ 映射到 $e_i$.
  
  如果用基 $e_1,e_2,...,e_d$ 下的矩阵表示, 那么 $phi$ 的矩阵表示应该是将 $v_1,v_2,...,v_d$ 在基 $e_1,e_2,...,e_d$ 下的坐标表示写成一排: $[phi]=mat(v_1,v_2,...,v_d)$. 我们把这个矩阵记为 $A$. 那么, $A$ 有逆矩阵, 记为 $A^(-1)$; $A^(-1)$ 满足 $A^(-1) dot v_i=e_i$.

  但是, 注意到, 原来坐标表示为列向量 $v_i$ 的向量, 在换成基 $v_1,v_2,...,v_d$ 后, 坐标表示变成了原来那一组基下 $e_i$ 的坐标表示, 也就是第 $i$ 个位置是 $1$, 其他位置都是 $0$. 这正是矩阵 $A^(-1)$ 所做的事情!

  因此, $A^(-1)$ 做了一个 "换基" 的操作: 原来坐标表示为列向量 $vec(a_1,a_2,dots.v,a_d)$ 的向量, 在换了一组基之后, 坐标表示变成了 $A^(-1) dot vec(a_1,a_2,dots.v,a_d)$.

  这个观点在_相似矩阵_中有所运用. 回忆: 一个线性变换 $psi:V->V$ 在 $V$ 中不同的基下有不同的矩阵表示, 这些矩阵表示被称为是相似的. 假设 $psi$ 在 $e_1,e_2,...,e_d$ 下的矩阵表示是 $M$, 而在 $v_1,v_2,...,v_d$ 下的矩阵表示是 $N$. 如何用 $A$ 把 $M$ 和 $N$ 联系起来呢?

  我们知道, $A^(-1)$ 可以让我们从 $e_i$ 的视角换到 $v_i$ 的视角, 而 $A$ 可以从 $v_i$ 的视角换到 $e_i$ 的视角. 我们先用 $A$ 从 $v_i$ 换到 $e_i$; 这时候再作用 $M$, 可以让线性空间 "误以为" 我们在使用 $e_1,e_2,...,e_d$ 作为基. 最后, 我们再用 $A^(-1)$ 切换回 $v_i$ 的视角. 这套操作结束后, 虽然我们使用了以 $v_1,v_2,...,v_d$ 为基, 但我们 "欺骗了" 线性空间误以为我们在使用 $e_1,e_2,...,e_d$ 作为基, 所以得到的线性映射还是 $psi$, 也就是说, 最后的结果的矩阵表示就是 $N$. 因此,

  $
    N=A^(-1) dot M dot A.
  $

  这就是如何用一个换基矩阵来获得相似的矩阵之间的联系; 因此有的教科书会将上面的式子作为相似矩阵的定义 (即, $M$ 与 $N$ 相似当且仅当存在可逆矩阵 $A$, 满足 $N=A^(-1) dot M dot A$). 因此, 需要记住的一点是, _相似矩阵的本质是换了一组基的同一个线性映射_.
]

#exercise-section

#exercise[
  证明: 一个线性映射必然将一个空间的零向量映到另一个空间的零向量.
]

#exercise[
  + 假设 $phi:U->V$ 是线性映射. 证明: 对于任意的 $u_1,u_2 in U$ 和实数 $alpha_1,alpha_2$, $phi(alpha_1 u_1+alpha_2 u_2)=alpha_1 phi(u_1)+alpha_2 phi(u_2)$.

  + 反过来, 假设 $phi:U->V$ 是一个映射, 满足对于任意的 $u_1,u_2 in U$ 和实数 $alpha_1,alpha_2$ 都成立 $phi(alpha_1 u_1+alpha_2 u_2)=alpha_1 phi(u_1)+alpha_2 phi(u_2)$, 那么 $phi$ 是线性映射.
]<ex:lin-map-alt-def>

#exercise[
  证明 $mu_alpha:V->V$, $mu_alpha (v)=alpha v$ 是线性映射.
]

#exercise[
  证明如下的*线性延拓*性质: 假设 $U$ 和 $V$ 是线性空间, $u_1,u_2,...,u_m$ 是 $U$ 的一组基, $v_1,v_2,...,v_m$ 是 $V$ 中任意的一些向量. 那么存在唯一的线性映射 $phi:U->V$, 满足 $phi(u_1)=v_1,phi(u_2)=v_2,...,phi(u_m)=v_m$. (提示: $U$ 中每一个向量都可以唯一地写成基向量的线性组合; 我们已经知道 $phi$ 在基向量上的值, 根据线性映射的定义来对其他的向量定义 $phi$.)
]

#exercise[
  仿照@eg:plane-rotation, 在同样的一组基下, 写出平面上旋转角度 $alpha$ 的线性变换的矩阵表示. 你需要使用三角函数.
]<ex:plane-rotation-mat>

#exercise[
  + 假设 $phi:U->V$ 和 $psi:V->W$ 都是线性映射. 通过验证线性映射的定义, 或者使用@ex:lin-map-alt-def, 证明 $psi compose phi:U->W$ 是线性映射.

  + 假设 $phi_1,phi_2:U->V$ 是两个线性映射. 证明 $phi_1+phi_2:U->V$ 是线性映射.
  
  + 假设 $phi:U->V$ 是线性映射, $alpha$ 是实数. 证明 $alpha phi:U->V$ 是线性映射.
]

#exercise[
  一类特殊的矩阵叫做*对角矩阵*. 一个对角矩阵是一个方阵, 其中除了对角线上的元素 (也就是 $a_(11)$, $a_(22)$ 等) 外, 其余元素都是0. 对角矩阵的一般形式是

  $
    mat(d_1,0,dots.c,0;0,d_2,dots.c,0;dots.v,dots.v,dots.down,dots.v;0,0,dots.c,d_n).
  $

  上面的对角矩阵一般简记为 $"diag"{d_1,d_2,...,d_n}$.

  假设 $V$ 是 $n$ 维线性空间, 其上选定一组基 $v_1,v_2,...,v_n$. 证明: 对角矩阵 $"diag"{d_1,d_2,...,d_n}$ 对应的线性映射都是这样的线性映射, 它们将 $v_i$ 映射到 $d_i v_i$.

  假设有两个对角矩阵 $D="diag"{d_1,d_2,...,d_n}$, $D'="diag"{d'_1,d'_2,...,d'_n}$, 他们对应的线性映射分别是 $phi$, $phi'$. 描述 $phi' compose phi$ 是一个怎么样的映射. 由此, 不使用代数计算, 直接写出矩阵乘法 $D' dot D$ 的结果.

  因此, 对角矩阵 (以及它们对应的线性映射) 在复合下表现得非常简单. 恒等矩阵和数量矩阵都是对角矩阵.
]

#exercise[
  假设 $mu_alpha:V->V$, $mu_alpha (v)=alpha v$ 是数量映射, $id_V:V->V$ 是恒等映射. 证明 $mu_alpha = alpha id_V$.
]

#exercise[
  验证 $U->V$ 的所有线性映射确实构成一个线性空间.
]

#exercise[
  验证 $pi:RR^2->RR$, $pi(vec(x,y))=vec(x)$ 是线性映射, $i:RR->RR^2$, $i(vec(x))=vec(x,0)$ 也是线性映射. 验证: $pi compose i$ 是恒等映射 $id_RR$, 但 $i compose pi$ 不是恒等映射.
  
  这说明, 我们在定义逆映射时, 确实需要两个顺序的复合都是恒等映射.
]

#exercise[
  假设 $phi:U->V$ 是一个线性映射, 而且 $phi$ 是双射. 证明: $phi$ 的反函数, $phi^(-1)$, 也是线性映射. (提示: 可以使用 $phi$ 是单射的性质, 来证明, 例如, $phi^(-1) (v_1+v_2)$ 必须等于 $phi^(-1) (v_1)+phi^(-1) (v_2)$.)
]

#exercise[
  以下哪些不依赖于基的选取?

  + 空间的维数;
  + 向量的坐标表示;
  + 线性映射的矩阵表示;
  + 线性映射的可逆性.
]

#exercise[
  假设 $U$, $V$ 是线性空间. 以下哪些在用同构的空间替换 $U$ 和 $V$ 后仍然不变?

  + $U$ 的维数;
  + $U$ 和 $V$ 是否同构.
]

#exercise[
  证明, 如果矩阵 $A$ 有逆矩阵 (也就是 $A$ 对应的线性映射有逆映射), 那么 $A$ 一定是方阵 (也就是 $A$ 的行数和列数相等). 如果 $A$ 的逆矩阵记为 $A^(-1)$, 那么 $A dot A^(-1)=A^(-1) dot A=I$.
]

#exercise[
  + 在@ex:plane-rotation-mat 中, 我们计算了平面上旋转角度 $alpha$ 对应的矩阵表示. 不借助代数计算, 直接写出它的逆矩阵.

  + 在@eg:plane-lin-map-comp 中, 我们考虑了平面上关于 $x$ 轴的对称变换. 如果将它记作 $psi$, 不借助代数计算, 直接写出 $psi$ 的逆映射是什么.
]

#supp-exercise-section

#exercise[
  令 $S$ 为所有 $RR->RR$ 的函数 (或者连续函数, 或者可微函数) 的集合. 证明 $S$ 在通常的加法和数乘下构成线性空间.
]

#hard-exercise[
  我们对于线性空间的定义其实没有本质上用到实数的概念. 读者可以验证, 如果在定义中把实数改成, 例如, 复数或者有理数, 我们以上所有的论证仍然是成立的. 如果将实数改为复数, 得到的就是*复线性空间*. 如果改为有理数, 得到的被叫做 *$QQ$-线性空间*. 证明:

  + 复数集有一个自然的2维实线性空间结构.
  
  + 任何一个 $n$ 维的复线性空间都有一个自然的 $2n$ 维实线性空间结构.
]

#hard-exercise(level: 3)[
  + 证明 $RR$ 是 $QQ$-线性空间.

  + 证明 $RR$ 是_无限维_ $QQ$-线性空间.

  + 一个事实是, 任何一个线性空间都有一组基 (可能包含无穷多个向量) #footnote[如果承认选择公理的话.]. 因此, $RR$ 作为 $QQ$-线性空间, 也有一组基. 虽然我们不知道这组基里的数字具体是多少, 但我们知道它存在.

    利用这一点, 构造一个函数 $f:RR->RR$, 满足 $f(x+y)=f(x)+f(y)$ 对任意 $x,y in RR$ 成立, 但是 $f$ _不_形如 $f(x)=c x$ ($c in RR$).
]


#exercise[
  在@eg:poly-lin-map 中, 我们选取了基 $1,x,x^2,x^3$ 和 $1,x,x^2$. 在这个特定的情况下, 这实际上不是最好的一组基.

  如果我们注意Taylor展开的形式:

  $
    f(x)=sum_(n=0)^(+oo) x^n/n! dot f^((n)) (0)
  $

  应该可以注意到, Taylor展开使用的是形如这样的一组基: $1,x,x^2/2!,x^3/3!,...,x^n/n!$.

  仿照@eg:poly-lin-map, 但是对 $P_3$ 使用基 $1,x,x^2/2!,x^3/3!$, 对 $P_2$ 使用基 $1,x,x^2/2!$, 写出求导算符 $dif/(dif x)$ 在这组基下的矩阵表示. 你应该能注意到它的形式变简单了.

  类似地, 我们可以对更高次的多项式类似地定义 $dif/(dif x):P_(n+1)->P_n$. 对两个空间利用形如 $1,x,x^2,...,x^n$ 的一组基, 写出 $dif/(dif x)$ 的矩阵表示. 类似地, 对两个空间使用形如 $1,x,x^2/2!,x^3/3!,...,x^n/n!$ 的基, 写出 $dif/(dif x)$ 的矩阵表示; 这个矩阵比上一个的形式简单很多.

  因此, 有时选择一组合适的基可以大大简化问题.
]<ex:polynomial-taylor-basis>

#exercise[
  仿照@ex:polynomial-taylor-basis, 选择一组合适的基, 并写出积分算符 $integral:P_n->P_(n+1)$ 在这组基下的矩阵表示.
]

#exercise[
  + 选平面上的一组基 $e_1,e_2$, 尝试画出并想象下面的矩阵代表的线性映射: $mat(2,1;0,1)$. 现在在新的一组基 $e_1,e_2-e_1$ 下, 验证这个线性映射的矩阵表示变成了 $mat(2,0;0,1)$. 因此, $mat(2,1;0,1)$ 和 $mat(2,0;0,1)$ 是相似的.

  + 矩阵 $mat(0,1,0;0,0,1;0,0,0)$ 和 $mat(1,0,0;0,1,0;0,0,1)$ 相似吗? (提示: 如果它们相似, 他们应该是同一个线性映射在不同的基下的矩阵表示. 既然是同一个线性映射, 那么线性映射的可逆性应该是一样的...)
]

#hard-exercise[
  + 换一组合适的基, 证明对于任何非零实数 $a_1,a_2,...,a_n$, 以下两个 $(n+1) times (n+1)$ 矩阵相似:

    $
      mat(
        0,a_1;
        ,0,a_2;
        ,,0,a_3;
        ,,,dots.down,dots.down;
        ,,,,dots.down,a_n;
        ,,,,,0
      )~mat(
        0,1;
        ,0,1;
        ,,0,1;
        ,,,dots.down,dots.down;
        ,,,,dots.down,1;
        ,,,,,0
      ).
    $

    (通常把矩阵里的所有 $0$ 写出来会让人看不清, 因此人们通常将一些大块的 $0$ 直接省去不写. 以上两个矩阵没有写数字的地方都是 $0$. 有一些 $0$ 还是被写出来了, 因为没有它们将不知道剩下的数字是写在第几行第几列的.)

    (提示: 首先需要弄明白右边的矩阵对应的是怎样的线性映射. @ex:polynomial-taylor-basis 可能对你有所启发.)

  + 证明如下两个 $n times n$ 矩阵互为逆矩阵:

    $
      mat(
        0,1;
        ,0,1;
        ,,0,1;
        ,,,dots.down,dots.down;
        ,,,,dots.down,1;
        1,,,,,0
      ), mat(
        0,,,,,1;
        1,0;
        ,1,0;
        ,,1,dots.down;
        ,,,dots.down,dots.down;
        ,,,,1,0
      ).
    $

    换一组合适的基, 来证明它们是相似的.
]
