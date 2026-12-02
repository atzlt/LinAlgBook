#import "../prelude.typ": *
#show: show-ref

= 内积空间

@sec:orthocomplement[]末尾说过, 标准内积是正定对称型的典型例子, 那两类特殊的对称型留到后面专门研究. @sec:quadratic[]把二次型按签名分了类, 正定即等价于签名为 $(n, 0)$. 正定性的重要性在于它可以给出度量向量长度的方式, 这一点我们会在本章中详细看到, 但是欧氏空间中的标准内积已经可以给我们一些感觉: 向量 $v$ 的长度可以定义为 $sqrt(v dot v)$. 这一节我们讨论在一般线性空间上的类似构造.

== 内积与正交性

=== 内积与范数

在 $RR^n$ 上取标准内积 $cvs(u, v)=sum_(i=1)^n u_i v_i$, 得到的空间称为*欧氏空间*. 在欧氏平面里, 长度与角度都由这个内积算出来: $v$ 的长度是 $sqrt(cvs(v, v))$, 两个向量的内积是 $norm(u) norm(v) cos theta$. 一个运算同时装着长度与角度两种信息. 标准内积还是双线性的, 对称的, 并且 $cvs(v, v)>0$ 对非零的 $v$ 成立. 这三条正是@sec:bilinear[]的正定对称双线性型.

#definition[
  设 $V$ 是实线性空间. $V$ 上的一个*内积*是双线性型 $cvs(-, -): V times V -> RR$, 满足
  + *对称*: $cvs(u, v)=cvs(v, u)$ 对一切 $u$, $v in V$ 成立;
  + *正定*: $cvs(v, v)>0$ 对一切非零的 $v in V$ 成立.
  带有内积的线性空间称为*内积空间*.
]

有的书把内积的三条公理写成 "对第一个变元线性、对称、正定". 由对称性, 对第一个变元线性自动给出对第二个变元的线性, 所以这与上面的定义是同一件事.

既然内积就是正定的对称型, @sec:bilinear[]与@sec:quadratic[]关于对称型的结论都可以直接用. 特别是极化恒等式说明, 对称型由它的二次型决定, 所以内积也由 $q(v)=cvs(v, v)$ 决定: 知道所有向量的长度, 就知道了任意两个向量的内积. 反过来, 一个二次型来自某个内积, 当且仅当它是正定的, 也就是签名等于 $(n, 0)$.

内积的三条性质缺一不可. @sec:orthocomplement[]的Lorentz型 $f(u, v)=u_1 v_1-u_2 v_2$ 是双线性且对称的, 但 $f(e_2, e_2)=-1$, 开平方没有意义; 而且 $f(e_1+e_2, e_1+e_2)=0$, 一个非零向量的长度成了零. 反对称型则是另一个极端: $f(v, v)=0$ 对每个 $v$ 成立, 所有向量的长度都是零, 长度不再区分任何东西. 正定排除的是前一种情形, 对称排除的是后一种.

#definition[
  设 $V$ 是内积空间, $v in V$. 由
  $
    norm(v)=sqrt(cvs(v, v))
  $
  定义的实数称为 $v$ 的*范数* (或长度).
]

由内积的双线性与正定性,
+ $norm(v)=0$ 当且仅当 $v=0$;
+ $norm(k v)=abs(k) norm(v)$
对一切 $v in V$ 与 $k in RR$ 成立. 第二式来自 $cvs(k v, k v)=k^2 cvs(v, v)$. 非零向量的范数非零, 所以可以把它缩成范数为 $1$ 的向量 $v/norm(v)$; 这个操作称为*归一化*.

范数与内积之间有一个基本的不等式.

#proposition[Cauchy-Schwarz 不等式][
  设 $V$ 是内积空间, $u$, $v in V$. 则
  $
    abs(cvs(u, v))<=norm(u) norm(v).
  $
]<prop:cauchy-schwarz>

#proof[
  若 $v=0$, 两边都是 $0$. 设 $v!=0$, 则 $norm(v)^2>0$. 对每个实数 $t$, 由正定性,
  $
    0<=norm(u+t v)^2=norm(v)^2 t^2+2 cvs(u, v) t+norm(u)^2,
  $
  右边由双线性与对称性展开得到. 记 $A=norm(v)^2$, $B=cvs(u, v)$, $C=norm(u)^2$, 则 $A>0$, 而
  $
    A t^2+2 B t+C=A(t+B/A)^2+C-B^2/A.
  $
  取 $t=-B/A$, 得 $C-B^2/A>=0$, 即 $cvs(u, v)^2<=norm(u)^2 norm(v)^2$. 两边开方即得.
]

这一不等式有其几何意义. 在欧氏空间中, 向量间的夹角可以定义为

$ cos theta=cvs(u,v)/(norm(u) norm(v)). $

Cauchy-Schwarz不等式保证了在一般线性空间中, 上式的右侧一定在 $[-1,1]$ 中, 因此向量的夹角是良定义的. 一个特殊情况是向量垂直, 此时 $cvs(u,v)=0$; 对此我们有专门的名称:

#definition[
  设 $V$ 是内积空间, $u$, $v in V$. 若 $cvs(u, v)=0$, 称 $u$ 与 $v$ *正交*, 记作 $u perp v$.
]

#corollary[
  设 $V$ 是内积空间, $u$, $v in V$. 则
  $
    norm(u+v)<=norm(u)+norm(v).
  $
]<cor:triangle-inequality>

#proof[
  由双线性展开与@prop:cauchy-schwarz,
  $
    norm(u+v)^2=norm(u)^2+2 cvs(u, v)+norm(v)^2<=norm(u)^2+2 norm(u) norm(v)+norm(v)^2,
  $
  右边等于 $(norm(u)+norm(v))^2$. 两边开方即得.
]

这个不等式即为*三角不等式*. 一般来说, 如果可以在一个空间中定义某种满足三角不等式的 "距离", 我们就称其为度量空间; 因此, 内积空间自然是一个度量空间. 这一发现的重要性在于我们熟悉的数学分析语言可以自然地应用到一般的内积空间上; 在内积空间中, 我们可以用相同的方式定义极限等概念.

#example[
  在 $RR^2$ 上, 对固定的 $a>0$, $b>0$, 令
  $
    cvs(u, v)=a u_1 v_1+b u_2 v_2.
  $
  它双线性且对称, 而 $cvs(v, v)=a v_1^2+b v_2^2>0$ 对非零的 $v$ 成立, 所以是内积. 同一对向量在不同的内积下可以正交, 也可以不正交: $vec(1, 1)$ 与 $vec(1, -1)$ 在标准内积下正交, 而
  $
    cvs(vec(1, 1), vec(1, -1))=a-b,
  $
  只要 $a!=b$ 就不正交.

  因此, 同一个 $RR^2$, 配上标准内积与配上加权内积, 正交的向量就不一样. 长度与正交都不是向量本身的性质, 而是内积带来的.
]

#example[
  在多项式空间 $P_n$ 上令
  $
    cvs(p, q)=integral_(-1)^1 p(t) q(t) dif t.
  $
  由积分的线性与对称性, 它双线性且对称; 而 $cvs(p, p)=integral_(-1)^1 p(t)^2 dif t>0$ 对非零的 $p$ 成立, 因为非负连续函数若积分为零, 就只能处处为零. 所以 $P_n$ 上有一个与坐标无关的内积. 在这个内积下, $1$ 与 $t$ 正交, 因为 $integral_(-1)^1 t dif t=0$.
]

=== 正交补与投影

@sec:orthocomplement[]对一般的非退化双线性型定义了正交补 $W^bot$, 并证明了只要 $W inter W^bot={0}$, 就有 $V=W plus.o W^bot$. 内积是正定的, 这个条件因此自动成立: 若 $x in W inter W^bot$, 取 $w=x$ 得 $cvs(x, x)=0$, 由正定性 $x=0$. 于是由@cor:form-orthogonal-complement, 每个子空间都给出直和分解
$
  V=W plus.o W^bot.
$

@sec:construction[]讲过, 直和分解给出投影映射. 对 $V=W plus.o W^bot$, 把 $w+w'$ 送到 $w$ 的映射记作 $p_W$. 由其中的一般结论, $p_W$ 是线性的, $p_W compose p_W=p_W$, 并且
$
  im p_W=W, quad ker p_W=W^bot.
$
在这个分解里, 第二块 $W^bot$ 恰好是像 $W$ 的正交补. 这样的投影有专门的名称.

#definition[
  设 $W$ 是内积空间 $V$ 的子空间. 由直和分解 $V=W plus.o W^bot$ 给出的投影 $p_W: V -> W$ 称为到 $W$ 的*正交投影*.
]

由定义, $p_W (v)$ 是 $W$ 中唯一使 $v-p_W (v) in W^bot$ 的向量. 换句话说, 它在 $W$ 中, 而 $v$ 与它的差落在 $W^bot$ 里. 下一小节会用这条判据来造正交基.

有了正交投影, 一个向量就可以沿子空间拆开: $v=p_W (v)+(v-p_W (v))$, 第一项在 $W$ 中, 第二项与 $W$ 正交. 下一小节从这个拆法出发, 逐次造出两两正交的向量.

=== 正交基

拆开一次只得到一个方向与它的正交补. 对正交补重复同样的操作, 整个空间就被拆成一串互相垂直的方向, 这就是本节要找的基.

#definition[
  设 $e_1, ..., e_n$ 是内积空间 $V$ 的一组基. 若
  $
    cvs(e_i, e_j)=delta_(i j)
  $
  对一切 $i$, $j$ 成立, 则称它们是 $V$ 的一组*标准正交基*.
]

换句话说, 标准正交基是两两正交、且每个向量范数为 $1$ 的基.

#proposition[标准正交基的存在性][
  设 $V$ 是有限维内积空间. 则 $V$ 有一组标准正交基.
]<prop:orthonormal-basis>

#proof[
  对 $dim V$ 归纳. $dim V=0$ 时, 空集就是标准正交基.

  设 $dim V>0$. 取非零向量 $v_1$, 令 $e_1=v_1/norm(v_1)$, 则 $norm(e_1)=1$. 由上一小节,
  $
    V=span{e_1} plus.o span{e_1}^bot, quad dim span{e_1}^bot=dim V-1.
  $
  对 $span{e_1}^bot$ 用归纳假设, 得到它的一组标准正交基 $e_2, ..., e_n$. 这些向量都与 $e_1$ 正交, 彼此也两两正交, 所以 $e_1, ..., e_n$ 是一组两两正交的单位向量; 由直和分解, 它们张成 $V$, 因此是基.
]

证明只说明存在性, 没有说这些向量从哪里取. 若手上已有任意一组基 $v_1, ..., v_n$, 想在每一步取到 $W_k=span{e_1, ..., e_k}$ 之外的新向量, 就从 $v_(k+1)$ 中减去它在 $W_k$ 上的投影:
$
  w_(k+1)=v_(k+1)-p_(W_k)(v_(k+1)), quad e_(k+1)=w_(k+1)/norm(w_(k+1)).
$
由上一小节的刻画, $w_(k+1)$ 与 $W_k$ 中的每个向量正交; 而每一步只做了减去投影与归一化, 所以 $e_1, ..., e_k$ 与 $v_1, ..., v_k$ 张成同一个子空间, $v_(k+1)$ 不在其中, 于是 $w_(k+1)!=0$. 从 $k=1$ 做到 $k=n-1$, 就得到标准正交基. 这个做法称为*Gram-Schmidt 正交化*.

实际使用时很少有人手算这组向量; 它的意义在于把上面的存在性证明变成一步一步可以执行的过程.

#proposition[
  设 $e_1, ..., e_n$ 是 $V$ 的标准正交基. 对每个 $v in V$,
  $
    v=sum_(i=1)^n cvs(v, e_i) e_i, quad norm(v)^2=sum_(i=1)^n cvs(v, e_i)^2.
  $
]<prop:orthonormal-expansion>

#proof[
  设 $v=sum_i c_i e_i$. 两边与 $e_j$ 作内积, 由 $cvs(e_i, e_j)=delta_(i j)$ 得 $cvs(v, e_j)=c_j$. 这就给出了第一个等式. 把第一个等式代入 $norm(v)^2=cvs(v, v)$, 再用双线性与 $cvs(e_i, e_j)=delta_(i j)$ 展开, 就得到第二个等式.
]

由此可以看出标准正交基的作用: 在这组基下, 内积就是 $RR^n$ 的标准内积. 若 $u$, $v$ 的展开系数分别是 $x_i=cvs(u, e_i)$ 与 $y_i=cvs(v, e_i)$, 则
$
  cvs(u, v)=sum_(i=1)^n x_i y_i.
$
也就是说, 映射 $v |-> (cvs(v, e_1), ..., cvs(v, e_n))$ 与 $(x_1, ..., x_n) |-> sum_i x_i e_i$ 互为逆映射, 从而是 $V$ 到 $RR^n$ 的同构; 而上面的公式说明它保持内积. 标准正交基的意义正在于此: 有了它, 抽象的内积空间与欧氏空间在结构上没有区别.

#example[
  在 $RR^2$ 上取加权内积 $cvs(u, v)=a u_1 v_1+b u_2 v_2$, 其中 $a>0$, $b>0$. 标准基 $e_1$, $e_2$ 已经正交, 只需归一化: $e_1/sqrt(a)$ 与 $e_2/sqrt(b)$ 就是一组标准正交基. 向量本身没有变, 变的是内积, 归一化的倍数也随之改变.
]

@sec:quadratic[]的标准形定理也在这里得到解释: 正定二次型的标准形是 $x_1^2+...+x_n^2$, 而给出它的基就是标准正交基.

#exercise-section

#exercise[
  验证下列各式给出内积.
  + $RR^2$ 上 $cvs(u, v)=a u_1 v_1+b u_2 v_2$, 其中 $a>0$, $b>0$;
  + $P_n$ 上 $cvs(p, q)=integral_(-1)^1 p(t) q(t) dif t$;
  + $P_1$ 上 $cvs(p, q)=p(0) q(0)+p(1) q(1)$.
]

#exercise[
  在 $RR^2$ 上取内积 $cvs(u, v)=2 u_1 v_1+u_2 v_2$. 计算 $norm(e_1)$, $norm(e_2)$ 与 $cvs(e_1, e_2)$, 并求所有与 $vec(1, 1)$ 正交的向量.
]

#exercise[
  证明@prop:cauchy-schwarz 中的等号成立当且仅当 $u$ 与 $v$ 线性相关; 并说明@cor:triangle-inequality 取等号当且仅当其中一个向量是另一个的非负倍数.
]

#exercise[
  设 $cvs(-,-)$ 是 $RR^2$ 上的内积. 证明存在实数 $a$, $b$, $c$, 使
  $
    cvs(u, v)=a u_1 v_1+c(u_1 v_2+u_2 v_1)+b u_2 v_2,
  $
  并且 $a>0$, $b-c^2/a>0$. 反过来, 满足这两条的式子都给出内积.
]

#exercise[
  在 $P_3$ 上取内积 $cvs(p, q)=integral_(-1)^1 p(t) q(t) dif t$.
  + 写出基 $1$, $t$, $t^2$, $t^3$ 两两的内积.
  + 设 $p=sum_(i=0)^3 a_i t^i$, $q=sum_(j=0)^3 b_j t^j$. 计算 $cvs(t^i, t^j)$, 写出 $cvs(p, q)$ 关于 $a_i$, $b_j$ 的展开式.
  + 验证下面这组 *Legendre 多项式*
    $
      L_0=1, quad L_1=t, quad L_2=(3 t^2-1)/2, quad L_3=(5 t^3-3 t)/2
    $
    两两正交, 并算出 $cvs(L_i, L_i)$.
  + 设 $p=sum_(i=0)^3 c_i L_i$, $q=sum_(i=0)^3 d_i L_i$. 写出 $cvs(p, q)$ 关于 $c_i$, $d_i$ 的表达式, 并与第一问的结果比较. 这再一次说明, 选一组合适的基有时可以大大简化问题.
]

== 正交补与投影

@sec:orthocomplement[]对一般的非退化双线性型定义了正交补 $W^bot$, 并证明了只要 $W inter W^bot={0}$, 就有 $V=W plus.o W^bot$. 内积是正定的, 这个条件因此自动成立: 若 $x in W inter W^bot$, 取 $w=x$ 得 $cvs(x, x)=0$, 由正定性 $x=0$. 于是由@cor:form-orthogonal-complement, 每个子空间都给出直和分解
$
  V=W plus.o W^bot.
$

@sec:construction[]讲过, 直和分解给出投影映射. 对 $V=W plus.o W^bot$, 把 $w+w'$ 送到 $w$ 的映射记作 $p_W$. 由其中的一般结论, $p_W$ 是线性的, $p_W compose p_W=p_W$, 并且
$
  im p_W=W, quad ker p_W=W^bot.
$
它比一般的投影多一条性质: 核正好是像的正交补. 这样的投影有专门的名称.

#definition[
  设 $W$ 是内积空间 $V$ 的子空间. 由直和分解 $V=W plus.o W^bot$ 给出的投影 $p_W: V -> W$ 称为到 $W$ 的*正交投影*.
]

由定义, $p_W (v)$ 是 $W$ 中唯一使 $v-p_W (v) in W^bot$ 的向量. 换句话说, 它在 $W$ 中, 而 $v$ 与它的差落在 $W^bot$ 里. 6.3 会用这条判据来造正交基.

反过来, @sec:construction[]的一道习题证明了: 只要 $p compose p=p$, 就有 $V=im p plus.o ker p$, 而 $p$ 正是沿 $ker p$ 到 $im p$ 的投影. 正交投影就是其中 $ker p=(im p)^bot$ 的那一个. 但幂等本身不足以刻画它: 在 $RR^2$ 中, 把 $(x, y)$ 沿方向 $vec(1, 1)$ 投到 $x$ 轴上, 得到
$
  q(x, y)=(x-y, 0).
$
$q$ 是线性的, 且 $q compose q=q$; 它的像是 $x$ 轴, 核是 $span{vec(1, 1)}$, 而 $x$ 轴的正交补是 $y$ 轴. 所以 $q$ 是投影, 但不是正交投影.

#canvas(
  {
    import cetz.draw: *
    line((-0.5, 0), (3.2, 0), stroke: 0.7pt)
    line((0, -0.3), (0, 1.9), stroke: 0.7pt)
    arrowline((0, 0), (1.6, 1.4), label: [$v$], anchor: "north-west")
    arrowline((0, 0), (1.6, 0), label: [$p_W (v)$], anchor: "south-east")
    arrowline((0, 0), (0.2, 0), label: [$q(v)$], anchor: "south-west")
    line(
      (1.6, 1.4),
      (1.6, 0),
      stroke: (dash: "dashed"),
      color: luma(60%),
    )
    line(
      (1.6, 1.4),
      (0.2, 0),
      stroke: (dash: "dashed"),
      color: luma(60%),
    )
  },
  caption: [垂直投影与沿方向 $vec(1, 1)$ 的斜投影],
)

有了正交投影, 一个向量就可以沿子空间拆开: $v=p_W (v)+(v-p_W (v))$, 第一项在 $W$ 中, 第二项与 $W$ 正交. 下一节从这个拆法出发, 逐次造出两两正交的向量.

#exercise-section

#exercise[
  在 $RR^3$ 的标准内积下, 取 $W=span{vec(1, 1, 0), vec(0, 1, 1)}$. 求 $W^bot$, 并计算 $p_W (vec(1, 2, 3))$.
]

#exercise[
  设 $n$ 是 $V$ 中的非零向量, $W={v in V:cvs(v, n)=0}$. 证明 $W$ 是子空间, 并且对每个 $v$ 都有
  $
    p_W (v)=v-(cvs(v, n))/(cvs(n, n)) n.
  $
]

#exercise[
  证明对每个 $v in V$ 都有
  $
    norm(v)^2=norm(p_W (v))^2+norm(v-p_W (v))^2.
  $
  这个等式说明, 正交投影把向量拆成两个互相垂直的部分, 而范数的平方相加.
]

#exercise[
  设 $e_1, ..., e_n$ 是标准正交基, $f$ 是 $V$ 上的线性泛函. 证明
  $
    f(v)=sum_(i=1)^n f(e_i) cvs(v, e_i),
  $
  并说明每个线性泛函都可以写成 $v |-> cvs(u, v)$ 的形式, 其中 $u=sum_i f(e_i) e_i$.
]
