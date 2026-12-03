#import "../prelude.typ": *
#show: show-ref

= 内积空间

@sec:orthocomplement[]末尾说过, 标准内积是正定对称型的典型例子, 那两类特殊的对称型留到后面专门研究.@sec:quadratic[]把二次型按签名分了类, 正定即等价于签名为 $(n, 0)$. 正定性的重要性在于它可以给出度量向量长度的方式, 这一点我们会在本章中详细看到, 但是欧氏空间中的标准内积已经可以给我们一些感觉: 向量 $v$ 的长度可以定义为 $sqrt(v dot v)$. 这一章我们讨论在一般线性空间上的类似构造.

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

既然内积就是正定的对称型,@sec:bilinear[]与@sec:quadratic[]关于对称型的结论都可以直接用. 特别是极化恒等式说明, 对称型由它的二次型决定, 所以内积也由 $q(v)=cvs(v, v)$ 决定: 知道所有向量的长度, 就知道了任意两个向量的内积. 反过来, 一个二次型来自某个内积, 当且仅当它是正定的, 也就是签名等于 $(n, 0)$.

内积的三条性质缺一不可.@sec:orthocomplement[]的Lorentz型 $f(u, v)=u_1 v_1-u_2 v_2$ 是双线性且对称的, 但 $f(e_2, e_2)=-1$, 开平方没有意义; 而且 $f(e_1+e_2, e_1+e_2)=0$, 一个非零向量的长度成了零. 反对称型则是另一个极端: $f(v, v)=0$ 对每个 $v$ 成立, 所有向量的长度都是零, 长度不再区分任何东西. 正定排除的是前一种情形, 对称排除的是后一种.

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

这一不等式有其几何意义. 在欧氏空间中, 两个非零向量 $u$, $v$ 的夹角可以定义为

$ cos theta=cvs(u,v)/(norm(u) norm(v)). $

Cauchy-Schwarz不等式保证了在一般线性空间中, 上式的右侧一定在 $[-1,1]$ 中, 因此两个非零向量的夹角是良定义的. 一个特殊情况是向量垂直, 此时 $cvs(u,v)=0$; 对此我们有专门的名称:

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

这个不等式即为*三角不等式*. 一般来说, 如果可以在一个空间中定义某种满足三角不等式的 "距离", 我们就称其为度量空间; 取距离为 $norm(u-v)$, 内积空间就成了一个度量空间. 这一发现的重要性在于我们熟悉的数学分析语言可以自然地应用到一般的内积空间上; 在内积空间中, 我们可以用相同的方式定义极限等概念.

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
  im p_W=W, space ker p_W=W^bot.
$
它比一般的投影多一条性质: 核正好是像的正交补. 这样的投影有专门的名称.

#definition[
  设 $W$ 是内积空间 $V$ 的子空间. 由直和分解 $V=W plus.o W^bot$ 给出的投影 $p_W: V -> W$ 称为到 $W$ 的*正交投影*.
]

由定义, $p_W (v)$ 是 $W$ 中唯一使 $v-p_W (v) in W^bot$ 的向量. 换句话说, 它在 $W$ 中, 而 $v$ 与它的差落在 $W^bot$ 里. 下一小节会用这条判据来造正交基.

反过来,@sec:construction[]的一道习题证明了: 只要 $p compose p=p$, 就有 $V=im p plus.o ker p$, 而 $p$ 正是沿 $ker p$ 到 $im p$ 的投影. 正交投影就是其中 $ker p=(im p)^bot$ 的那一个. 但幂等本身不足以刻画它: 在 $RR^2$ 中, 把 $(x, y)$ 沿方向 $vec(1, 1)$ 投到 $x$ 轴上, 得到
$
  q(x, y)=(x-y, 0).
$
$q$ 是线性的, 且 $q compose q=q$; 它的像是 $x$ 轴, 核是 $span{vec(1, 1)}$, 而 $x$ 轴的正交补是 $y$ 轴. 所以 $q$ 是投影, 但不是正交投影.

有了正交投影, 一个向量就可以沿子空间拆开: $v=p_W (v)+(v-p_W (v))$, 第一项在 $W$ 中, 第二项与 $W$ 正交. 下一小节从这个拆法出发, 逐次造出两两正交的向量.

=== 正交基

拆开一次只得到一个方向与它的正交补. 对正交补重复同样的操作, 整个空间就被拆成一串互相垂直的方向, 这就是这一小节要找的基.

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
    V=span{e_1} plus.o span{e_1}^bot, space dim span{e_1}^bot=dim V-1.
  $
  对 $span{e_1}^bot$ 用归纳假设, 得到它的一组标准正交基 $e_2, ..., e_n$. 这些向量都与 $e_1$ 正交, 彼此也两两正交, 所以 $e_1, ..., e_n$ 是一组两两正交的单位向量; 由直和分解, 它们张成 $V$, 因此是基.
]

证明只说明存在性, 没有说这些向量从哪里取. 若手上已有任意一组基 $v_1, ..., v_n$, 想在每一步取到 $W_k=span{e_1, ..., e_k}$ 之外的新向量, 就从 $v_(k+1)$ 中减去它在 $W_k$ 上的投影:
$
  w_(k+1)=v_(k+1)-p_(W_k)(v_(k+1)), space e_(k+1)=w_(k+1)/norm(w_(k+1)).
$
由上一小节的刻画, $w_(k+1)$ 与 $W_k$ 中的每个向量正交; 而每一步只做了减去投影与归一化, 所以 $e_1, ..., e_k$ 与 $v_1, ..., v_k$ 张成同一个子空间, $v_(k+1)$ 不在其中, 于是 $w_(k+1)!=0$. 从 $k=1$ 做到 $k=n-1$, 就得到标准正交基. 这个做法称为*Gram-Schmidt 正交化*.

实际使用时很少有人手算这组向量; 它的意义在于把上面的存在性证明变成一步一步可以执行的过程.

#proposition[
  设 $e_1, ..., e_n$ 是 $V$ 的标准正交基. 对每个 $v in V$,
  $
    v=sum_(i=1)^n cvs(v, e_i) e_i, space norm(v)^2=sum_(i=1)^n cvs(v, e_i)^2.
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

@ssec:quadratic-classify[]的标准形定理也在这里得到解释: 正定二次型的标准形是 $x_1^2+...+x_n^2$, 而给出它的基就是标准正交基.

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
      L_0=1, space L_1=t, space L_2=(3 t^2-1)/2, space L_3=(5 t^3-3 t)/2
    $
    两两正交, 并算出 $cvs(L_i, L_i)$.
  + 设 $p=sum_(i=0)^3 c_i L_i$, $q=sum_(i=0)^3 d_i L_i$. 写出 $cvs(p, q)$ 关于 $c_i$, $d_i$ 的表达式, 并与第一问的结果比较. 这再一次说明, 选一组合适的基有时可以大大简化问题.
]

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
]<ex:dual-orthonormal>

== 与对偶空间的典范同构 <sec:inner-dual>

@sec:construction[]里证明过, 有限维空间 $V$ 与它的对偶 $V^*$ 同构; 但那个同构要先选定一组基, 换一组基就得到另一个同构, 所以我们说它不自然. 有了内积, 我们就可以造出一个不依赖基的同构.

给定 $u in V$, 我们把 $v$ 映到 $cvs(u, v)$ 的映射记作 $u^*$:

$
  u^* (v) = cvs(u, v).
$

固定 $u$ 之后, 内积对第二个变元是线性的, 所以 $u^*$ 是 $V$ 上的线性泛函, 也就是 $V^*$ 中的元素.#footnote[@sec:construction[]里的 $phi^*$ 是映射 $phi$ 的转置映射, 作用在泛函上; 这里的 $*$ 是内积给出的对偶, 在 $V$ 与 $V^*$ 之间往返. 两者记号相近, 对象不同.] 于是得到一个映射 $u |-> u^*$, 它把 $V$ 送到 $V^*$. 这个映射是线性的. 对 $u_1, u_2 in V$, 实数 $alpha$ 和任意 $v in V$,

$
  (u_1 + alpha u_2)^* (v) = cvs(u_1 + alpha u_2, v) = cvs(u_1, v) + alpha cvs(u_2, v) = (u_1^* + alpha u_2^*) (v),
$

两个线性泛函在每个 $v$ 上取值相同, 所以 $(u_1 + alpha u_2)^* = u_1^* + alpha u_2^*$.

这个映射还是单射. 若 $u^* = 0$, 则对每个 $v$ 都有 $cvs(u, v) = 0$; 取 $v = u$ 得 $cvs(u, u) = 0$, 由正定性 $u = 0$. 有限维时 $dim V = dim V^*$, 而定义域与值域维数相同的单射线性映射必然是同构.

#theorem[典范同构][
  设 $V$ 是有限维内积空间. 映射 $u |-> u^*$ 是 $V$ 到 $V^*$ 的同构.
]<thm:inner-dual-iso>

把定理换成泛函的语言: 每个 $f in V^*$ 都能唯一地写成 $f = u^*$, 也就是

$
  f(v) = cvs(u, v), space forall v in V.
$

这个 $u$ 记作 $f^*$, 称为 $f$ 的*对偶*. 它之所以存在, 是因为上面的映射是满射; 之所以唯一, 是因为那个映射是单射. 于是 $*$ 在 $V$ 与 $V^*$ 之间来回穿梭: 对 $u in V$ 得到 $u^* in V^*$, 对 $f in V^*$ 得到 $f^* in V$; 这两个映射互为逆, 也就是 $(u^*)^* = u$, $(f^*)^* = f$.@ex:dual-orthonormal 在标准正交基下已经构造过 $f^*$, 这里补上了构造背后的原因.

依赖基的那个同构之所以不自然, 是因为它得先选定一组基; 换一组基就得到另一个同构, 彼此之间没有天然的先后. 而 $u |-> u^*$ 从头到尾只用到内积. 换基之后, $u^*$ 作为 $V^*$ 中的元素没有变, 变的只是它在对偶基下的坐标. 所以这个同构由内积直接给出, 与基的选取无关.

用标准正交基来看, 这个同构做的事情就是把坐标原样搬到对偶基下. 设 $e_1, ..., e_n$ 是标准正交基, $u = sum_i cvs(u, e_i) e_i$. 那么

$
  u^* (e_i) = cvs(u, e_i),
$

而对偶基 $alpha_1, ..., alpha_n$ 满足 $alpha_i (e_j) = delta_(i j)$. 设 $u^* = sum_j c_j alpha_j$, 两边作用在 $e_i$ 上得 $c_i = u^* (e_i) = cvs(u, e_i)$. 所以 $u^*$ 在对偶基下的坐标正是 $u$ 在标准正交基下的坐标. 换句话说, 在标准正交基与对偶基这一对基下, $u |-> u^*$ 的矩阵是单位矩阵 $I_n$.

如果基不是标准正交的, 那 $u^*$ 的坐标还要经过 Gram 矩阵换算, 具体关系留作习题.

#example[
  在 $RR^n$ 的标准内积下, $u^*$ 是 $x |-> sum_i u_i x_i$, 也就是 "与 $u$ 作点积" 这个泛函. 特别地, $e_i^*$ 是第 $i$ 个坐标函数 $x |-> x_i$.
]

#example[
  在 $P_n$ 上取积分内积 $cvs(p, q) = integral_(-1)^1 p(t) q(t) dif t$. 常数函数 $1$ 对应的泛函是
  $
    1^* (p) = integral_(-1)^1 p(t) dif t,
  $
  也就是积分本身. 由这个定理, 每个线性泛函都可以写成与某个多项式的积分内积.
]

#exercise-section

#exercise[
  在 $P_1$ 上取积分内积. 求线性泛函 $f(p) = p(1)$ 的对偶 $f^*$. (提示: 设 $f^*(t) = a + b t$, 令 $cvs(f^*, p) = p(1)$ 对 $p = 1$ 与 $p = t$ 成立, 解出 $a$, $b$.)
]

#exercise[
  设 $v_1, ..., v_n$ 是内积空间 $V$ 的一组基, $alpha_1, ..., alpha_n$ 是对偶基. 对 $u = sum_i x_i v_i$, 记 $x = vec(x_1, ..., x_n)$. 本题算出 $u |-> u^*$ 在基 $v_1, ..., v_n$ 与对偶基下的矩阵.

  + 令 $G = (g_(i j))_(n times n)$, 其中 $g_(i j) = cvs(v_i, v_j)$. 证明 $G^top = G$.
  + 证明: 若 $x != 0$, 则 $x^top G x = norm(u)^2 > 0$.
  + 由此证明 $G$ 可逆. (提示: 若 $G x = 0$, 用上一问.)
  + 计算 $u^* (v_j)$, 用 $x$ 与 $G$ 表示.
  + 设 $u^* = sum_j c_j alpha_j$. 利用 $alpha_j (v_k) = delta_(j k)$ 证明 $c_j = u^* (v_j)$.
  + 写出 $u^*$ 在对偶基下的坐标, 以及 $u |-> u^*$ 的矩阵.
]

== 正交变换与正交矩阵 <sec:orthogonal>

数学研究的是结构以及结构之间的映射. 线性映射保持加法和数乘, 也就是线性结构之间的映射. 而内积空间上还有由内积给出的长度与夹角, 保持这两者的线性映射也值得专门研究.

#definition[
  设 $V$ 是内积空间, $phi: V -> V$ 是线性映射. 若
  $
    cvs(phi (u), phi (v)) = cvs(u, v), space forall u, v in V,
  $
  则称 $phi$ 是 $V$ 上的*正交变换*.
]

我们先说明, 保持内积与保持长度其实是同一件事.

#proposition[
  设 $phi: V -> V$ 是线性映射. 则 $phi$ 是正交变换, 当且仅当 $norm(phi (v)) = norm(v)$ 对每个 $v in V$ 成立.
]<prop:orthogonal-norm>

#proof[
  若 $phi$ 保持内积, 取 $u = v$ 得 $norm(phi (v))^2 = cvs(phi (v), phi (v)) = cvs(v, v) = norm(v)^2$, 两边开方即得.

  反过来, 若 $phi$ 保持长度, 由极化恒等式@prop:polarization 可得
  $
    cvs(phi (u), phi (v)) = 1/2 (norm(phi (u + v))^2 - norm(phi (u))^2 - norm(phi (v))^2).
  $
  $phi$ 是线性的, $phi (u + v) = phi (u) + phi (v)$, 所以右边等于
  $
    1/2 (norm(u + v)^2 - norm(u)^2 - norm(v)^2) = cvs(u, v),
  $
  因此 $phi$ 保持内积.
]

正交变换保持内积空间的结构, 因此作用在标准正交基上应该保持它们的正交性:

#proposition[
  设 $e_1, ..., e_n$ 是 $V$ 的标准正交基. 线性映射 $phi$ 是正交变换, 当且仅当 $phi (e_1), ..., phi (e_n)$ 也是标准正交基.
]<prop:orthogonal-basis>

#proof[
  若 $phi$ 是正交变换, 则 $cvs(phi (e_i), phi (e_j)) = cvs(e_i, e_j) = delta_(i j)$, 像仍然两两正交且范数为 $1$. 又若 $phi (v) = 0$, 则 $norm(v) = norm(phi (v)) = 0$, 所以 $v = 0$; 于是 $phi$ 是单射, 这 $n$ 个像线性无关, 构成基.

  反过来, 设 $phi (e_1), ..., phi (e_n)$ 是标准正交基. 对 $u = sum_i x_i e_i$ 与 $v = sum_j y_j e_j$, 有 $phi (u) = sum_i x_i phi (e_i)$ 与 $phi (v) = sum_j y_j phi (e_j)$, 于是
  $
    cvs(phi (u), phi (v)) = sum_i x_i y_i = cvs(u, v),
  $
  所以 $phi$ 保持内积.
]

在标准正交基下, 我们可以把这个条件写成矩阵的形式. 设 $phi$ 在 $e_1, ..., e_n$ 下的矩阵是 $A$. 矩阵的第 $i$ 列就是 $phi (e_i)$ 的坐标, 所以 "$phi (e_1), ..., phi (e_n)$ 是标准正交基" 等价于 $A^top A = I_n$.

#definition[
  方阵 $A$ 若满足 $A^top A = I_n$, 称为*正交矩阵*.
]

由定义, 正交矩阵一定可逆, 并且它的逆就是 $A^top$.

#proposition[
  设 $e_1, ..., e_n$ 是标准正交基. 线性映射 $phi$ 是正交变换, 当且仅当它在 $e_1, ..., e_n$ 下的矩阵是正交矩阵.
]<prop:orthogonal-matrix>

#proof[
  由上一条命题, $phi$ 是正交变换当且仅当 $phi (e_1), ..., phi (e_n)$ 是标准正交基. 而 $phi (e_i)$ 的坐标正是 $A$ 的第 $i$ 列, 它们构成标准正交基当且仅当 $A^top A = I_n$.
]

二维的情形我们可以完全写清楚:

#proposition[
  设 $A$ 是 $2 times 2$ 正交矩阵. 则存在实数 $theta$, 使 $A$ 等于
  
  $ mat(cos theta, -sin theta; sin theta, cos theta) $
  
  或
  
  $ mat(cos theta, sin theta; sin theta, -cos theta). $
]<prop:orthogonal-2d>

#proof[
  记 $A$ 的两列为 $u$ 与 $v$. 由 $A^top A = I_2$ 可知 $u$ 是单位向量, 于是可以写成 $vec(cos theta, sin theta)$. 与 $u$ 正交的单位向量只有两个, 分别是 $vec(-sin theta, cos theta)$ 与 $vec(sin theta, -cos theta)$, 它们给出上面两种形状.
]

第一种形状把 $e_1$ 送到 $(cos theta, sin theta)$, 把 $e_2$ 送到 $(-sin theta, cos theta)$, 也就是绕原点旋转 $theta$. 第二种形状满足 $A^2 = I_2$; 它固定一条过原点的直线, 把垂直于这条直线的方向反向, 因此是关于这条直线的反射. 也就是说, 平面上保持长度的线性变换要么是旋转, 要么是反射.

#exercise-section

#exercise[
  证明两个正交变换的复合仍是正交变换, 正交变换的逆也是正交变换; 并把这两条翻译成关于正交矩阵的命题.
]

#exercise[
  设 $phi$ 是正交变换, $u$, $v$ 是非零向量. 证明 $phi (u)$ 与 $phi (v)$ 的夹角等于 $u$ 与 $v$ 的夹角.
]

#exercise[
  本题分类 $RR^3$ 中的正交矩阵. 设 $A$ 是 $3 times 3$ 正交矩阵, 三列依次为 $u$, $v$, $w$.

  + 证明 $u$, $v$, $w$ 是 $RR^3$ 的标准正交基.
  + 证明 $u times v$ 是单位向量, 且与 $u$, $v$ 都正交. 因此 $u times v = w$ 或 $u times v = -w$.
  + 验证: 恒等矩阵满足 $u times v = w$; 矩阵 $mat(1, 0, 0; 0, 1, 0; 0, 0, -1)$ 满足 $u times v = -w$.
  + 设 $A$ 满足 $u times v = w$. 证明对任意 $x, y in RR^3$ 都有
    $
      (A x) times (A y) = A (x times y).
    $
    (提示: 两边对 $x$, $y$ 都是双线性的, 且在 $x = y$ 时都为零; 只需在 $(e_1, e_2)$, $(e_1, e_3)$, $(e_2, e_3)$ 上验证.)
  + 设 $A$, $B$ 都满足各自的第三列等于前两列的叉积. 证明 $A B$ 也满足. 若只有 $A$ 满足而 $B$ 不满足, $A B$ 会怎样?
  + 由此说明: 不满足 $u times v = w$ 的正交矩阵都可以写成某个满足 $u times v = w$ 的正交矩阵与 $mat(1, 0, 0; 0, 1, 0; 0, 0, -1)$ 的乘积.
]

== \* 零化子与正交补 <sec:annihilator>

@sec:construction[]的末尾定义了子空间 $W$ 的零化子 $"Ann"(W)$, 它是 $V^*$ 中那些在 $W$ 上处处为零的泛函. 上一节又给出了 $V$ 与 $V^*$ 之间的典范同构 $u |-> u^*$. 把两者放在一起, 就会看到一个简单的对应.

#proposition[
  设 $V$ 是有限维内积空间, $W subset.eq V$ 是子空间. 则 $u in W^bot$ 当且仅当 $u^* in "Ann"(W)$.
]<prop:ann-orthogonal>

#proof[
  $u^*$ 属于 $"Ann"(W)$, 意思是它在 $W$ 的每个向量上取零. 由 $u^* (w) = cvs(u, w)$, 这等价于 $cvs(u, w) = 0$ 对每个 $w in W$ 成立, 也就是 $u in W^bot$.
]

于是 $u |-> u^*$ 把 $W^bot$ 一一映到 $"Ann"(W)$ 上. 它原本是 $V$ 到 $V^*$ 的同构, 限制在 $W^bot$ 上仍然是同构, 给出
$
  W^bot tilde.equiv "Ann"(W).
$
特别地, 两者的维数相等.

@prop:ann-quotient 说 $"Ann"(W) tilde.equiv (V quo W)^*$, 所以
$
  dim W^bot = dim "Ann"(W) = dim (V quo W)^* = dim (V quo W) = dim V - dim W.
$
这正是@prop:form-orthogonal-dim 的结论. 现在它多了一层解释: 正交补削掉的维数, 与零化子削掉的维数相同.

换个方向看, 每个 $f in "Ann"(W)$ 在典范同构下对应 $f^* in W^bot$. 于是 $"Ann"(W)$ 也由 $W^bot$ 完全决定. 两个子空间只是同一件事在 $V$ 与 $V^*$ 中的两种写法: 一个说 "与 $W$ 中所有向量正交", 另一个说 "在 $W$ 上取零".

#exercise-section

#exercise[
  设 $W_1$, $W_2 subset.eq V$ 是子空间. 证明
  $
    "Ann"(W_1 + W_2) = "Ann"(W_1) inter "Ann"(W_2).
  $
  这个等式不依赖内积.
]

#exercise[
  用@prop:ann-quotient 与商空间的维数公式, 证明
  $
    dim "Ann"(W) = dim V - dim W,
  $
  其中 $W subset.eq V$ 是有限维空间 $V$ 的子空间.
]