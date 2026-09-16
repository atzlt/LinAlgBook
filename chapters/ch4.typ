#import "../prelude.typ": *
#show: show-ref

= 双线性映射

到目前为止, 我们对线性映射有了初步了解. 不过, 线性映射只接受一个向量作为输入, 而很多时候我们需要同时处理多个输入. 一个典型的例子是欧氏平面上的内积: $f(u,v)=u dot v=u_1 v_1+u_2 v_2$, 它有两个输入 $u$ 和 $v$. 如果我们固定 $v$, 那么这是一个关于 $u$ 的线性映射; 如果固定 $u$, 它是关于 $v$ 的线性映射. 但它_不是_关于 $(u,v)$ 的线性映射: $f(u+a,v+b)!=f(u,v)+f(a,b)$. 对于这种函数, 我们需要一种新的研究方法.

== 双线性映射的定义

像 $u dot v$ 这样, 如果一个映射在固定其中一个输入不变时为关于另一个输入的线性映射, 就称它为*双线性映射*. 用数学语言说就是:

#definition[
  假设 $U$, $V$, $W$ 为线性空间, $f:U times V->W$ 为满足如下条件的映射:
  + 对于任何 $u in U$, $f(u,-):V->W$, $v|->f(u,v)$ 是线性映射;
  + 对于任何 $v in V$, $f(-,v):U->W$, $u|->f(u,v)$ 是线性映射,
  则称 $f$ 为*双线性映射*.
]

和线性映射一样, 双线性映射的例子在数学里随处可见.

#example[
  乘法本身就是双线性映射. 定义 $f: RR times RR -> RR$, $f(x,y)=x y$. 那么固定 $x$ 时, $x y$ 是关于 $y$ 的线性映射; 固定 $y$ 时, $x y=y x$ 是关于 $x$ 的线性映射.
]

#example[
  中学学过的向量内积就是 $RR^2 times RR^2->RR$ 的双线性映射. 回忆内积的定义: $u dot v=u_1 v_1+u_2 v_2$. 如果固定第一个输入不动, 那么 $u_1$ 和 $u_2$ 均为常数, $u_1 v_1+u_2 v_2$ 是关于 $vec(v_1, v_2)$ 的线性函数; 反之亦然. 类似地, 空间向量的内积是 $RR^3 times RR^3->RR$ 的双线性映射.
]

#example[
  取 $U = V = W = RR^3$, 定义叉积

  $ f(u, v) = u times v=vec(u_2 v_3-u_3 v_2, u_3 v_1-u_1 v_3, u_1 v_2-u_2 v_1). $

  固定 $u$ 时, $v mapsto u times v$ 是线性的; 固定 $v$ 时, $u mapsto u times v$ 也是线性的. 所以叉积是 $RR^3 times RR^3->RR^3$ 的双线性映射.
]

#example[
  假设 $V$ 为线性空间. 我们在第3章提到过, 所有 $V->V$ 的线性映射构成一个线性空间 $Hom(V, V)$. 我们来构造一个 $Hom(V, V) times Hom(V, V) -> Hom(V, V)$ 的双线性映射:

  $ F: Hom(V, V) times Hom(V, V) -> Hom(V, V), quad F(phi,psi)=phi compose psi. $

  固定 $psi$, 对任意 $phi_1,phi_2 in Hom(V, V)$, $k in RR$, 由线性映射的复合性质:

  $
    F(phi_1+phi_2, psi)(v) = & (phi_1+phi_2) (psi(v)) \
                           = & phi_1 (psi(v)) + phi_2 (psi(v)) \
                           = & F(phi_1, psi)(v) + F(phi_2, psi)(v), \
          F(k phi, psi)(v) = & k phi(psi(v)) \
                           = & k dot F(phi, psi)(v).
  $

  因此, 固定 $psi$ 时, $F$ 为关于 $phi$ 的线性映射. 固定 $phi$ 的情形类似. 所以 $F$ 是 $Hom(V, V) times Hom(V, V) -> Hom(V, V)$ 的双线性映射, 也就是说, 复合本身就是双线性运算.
]

细心的读者可能会想到, 我们在第3章定义过乘积空间 $U times V$, 它本身也是一个线性空间. 那么, 双线性映射 $U times V -> W$ 是不是就是乘积空间上的线性映射呢? _不是的!_ 乘积空间上的线性映射 $f: U times V -> W$ 满足的是

$
  f((u_1, v_1)+(u_2, v_2)) = f(u_1, v_1) + f(u_2, v_2),
$

即它是关于 $(u,v)$ 整体的线性映射. 而双线性映射 $f$ 没有这个性质; 事实上, 如果我们对双线性映射 $f:U times V->W$ 计算 $f(u_1+u_2,v_1+v_2)$, 会得到

$
  f(u_1+u_2,v_1+v_2) = & f(u_1, v_1+v_2) + f(u_2, v_1+v_2) \
                     = & f(u_1,v_1)+f(u_1,v_2)+f(u_2,v_1)+f(u_2,v_2).
$

#example[
  向量加法 $f(x,y)=x+y$ _不是_双线性映射. 如果 $f$ 是双线性的, 那么对任何固定的 $y$, $x mapsto x+y$ 应该是线性的. 但 $x_1+x_2+y = (x_1+y)+(x_2+y)-y$, 并不等于 $(x_1+y)+(x_2+y)$; 而且 $f(2x,y)=2x+y$, 而 $2 f(x,y)=2x+2y$, 两者不相等. 因此 $f(x,y)=x+y$ 不是双线性映射.
]


由双线性的定义, 我们可以得到两个常用的特例. 固定第二个变元 $v$, $u |-> f(u, v)$ 是线性映射, 而线性映射把零向量映到零向量, 所以 $f(0, v)=0$; 同理 $f(u, 0)=0$.

另外, 下面的展开式也经常有用:

#proposition[
  假设 $f: U times V -> W$ 是双线性映射. 那么对于任意的 $u_i in U$, $v_j in V$ 和实数 $alpha_i$, $beta_j$, 都有

  $
    f(sum_i alpha_i u_i, sum_j beta_j v_j) = sum_(i j) alpha_i beta_j f(u_i, v_j).
  $
]<prop:bilinear-expand>

#proof[
  先固定第二个变元. 对第一个变元用线性性得 $f(sum_i alpha_i u_i, v)=sum_i alpha_i f(u_i, v)$; 再对第二个变元用线性性, 把每个 $f(u_i, sum_j beta_j v_j)$ 展开成 $sum_j beta_j f(u_i, v_j)$. 两式合起来就是所要的等式.
]

由这个展开式立刻得到一个重要的结论.

#corollary[
  假设 $f, g: U times V -> W$ 是双线性映射, $U$ 是 $m$ 维的, $V$ 是 $n$ 维的. 取 $U$ 的一组基 $u_1, u_2, ..., u_m$ 与 $V$ 的一组基 $v_1, v_2, ..., v_n$. 如果对于所有的 $i$, $j$ 都有 $f(u_i, v_j)=g(u_i, v_j)$, 那么 $f=g$.
]<cor:bilinear-basis-determine>

#proof[
  $U$ 中每个向量都可以写成基向量的线性组合 $sum_i alpha_i u_i$, $V$ 中每个向量都可以写成 $sum_j beta_j v_j$. 由@prop:bilinear-expand, $f$ 与 $g$ 在这样一对向量上的值都由它们在基向量对 $(u_i, v_j)$ 上的值完全决定. 既然这些值相同, 那么 $f$ 与 $g$ 处处相同.
]

也就是说, 有限维情形下, 双线性映射可以由一组 "基向量对" 上的有限多个值记录下来. 这正是下一节要利用的事实.

#exercise-section

#exercise[
  验证下列映射是不是双线性映射.

  + $f: RR times RR -> RR$, $f(x, y)=x y$;
  + $f: RR times RR -> RR$, $f(x, y)=x^2 y$;
  + $f: RR times RR -> RR$, $f(x, y)=x y+1$;
  + $f: RR times RR -> RR$, $f(x, y)=0$;
  + $f: RR^2 times RR^2 -> RR$, $f(u, v)=u_1 v_1-u_2 v_2$.
]

#exercise[
  假设 $f: U times V -> W$ 是双线性映射, $phi: X -> U$ 与 $psi: Y -> V$ 是线性映射. 证明 $g: X times Y -> W$, $g(x, y)=f(phi(x), psi(y))$ 也是双线性映射.
]

#exercise[
  证明所有双线性映射 $U times V -> W$ 在逐点定义的加法与数乘

  $
    (f+g)(u, v)=f(u, v)+g(u, v), quad (k f)(u, v)=k dot f(u, v)
  $

  下构成一个线性空间. (当 $W=RR$ 时, 这个空间就是 $Hom(U, V^*)$, 见下一节的习题.)
]

#exercise[
  举例说明双线性映射一般不满足 $f(u_1+u_2, v_1+v_2)=f(u_1, v_1)+f(u_2, v_2)$.
]

== 双线性型

许多情况下双线性映射的输出空间是 $RR$. 此时我们给它一个专门的名称:

#definition[
  如果 $W = RR$, 则称双线性映射 $f: U times V -> RR$ 为*双线性型*. 如果还有 $U = V$, 则称 $f$ 是 $V$ 上的一个双线性型.
]

也就是说, 双线性型是一个取值在实数中的双线性映射. 这是最常见也最重要的一类双线性映射.

#example[
  取 $V = RR^n$, 定义

  $
    f(x, y) = sum_(i=1)^n x_i y_i.
  $

  这就是 $RR^n$ 上的标准内积, 是 $V$ 上的一个双线性型.
]

#example[
  取 $V = RR^2$, 定义

  $
    f(vec(x_1, y_1), vec(x_2, y_2)) = x_1 x_2-x_1 y_2-y_1 x_2+y_1 y_2.
  $

  右边的式子可以因式分解成 $(x_1-y_1)(x_2-y_2)$, 也就是说, $f$ 是两个线性泛函的乘积. 这样的乘积总是双线性的, 所以 $f$ 是 $RR^2$ 上的双线性型.
]

#example[
  取 $V = cal(C)([0,1])$ 为 $[0,1]$ 上的连续函数构成的空间. 定义

  $
    f(g, h) = integral_0^1 g(x) h(x) dif x.
  $

  由积分的线性性, $f$ 是 $V$ 上的双线性型.
]

双线性型可以从对偶空间的角度来理解. 根据双线性的定义, 固定 $u in U$, 映射 $f(u, -): V -> RR$ 是 $V$ 上的一个线性泛函, 即 $V^*$ 中的元素; 固定 $v in V$, 映射 $f(-, v): U -> RR$ 是 $U^*$ 中的元素. 因此, $f$ 给出了两个映射:

$
  L_f: U -> V^*, quad L_f (u) = f(u, -),\
  R_f: V -> U^*, quad R_f (v) = f(-, v).
$

这两个映射完全决定了 $f$: 由 $L_f$ 可以还原出 $f(u, v)=L_f (u)(v)$, 反过来 $L_f$ 本来就是由 $f$ 定义出来的. 因此, 双线性型也可以视为从 $U$ 到 $V^*$ 的线性映射.

#example[
  假设 $U=V=RR$, $f(x,y)=x y$ 为实数乘法. 固定 $x$ 时, $y |-> x y$ 是一个线性泛函, 即 $RR^*$ 中的元素, 它就是 "乘以 $x$" 这个映射. 固定 $y$ 的情形完全对称, $R_f (y):x|->x y$ 就是 "乘以 $y$".

  在这个例子中, $L_f$ 把实数 $x$ 送到泛函 "乘以 $x$". 也就是说, $L_f$ 就是乘法本身, 只不过它的第二个变元暂时空着, 等待输入.
]

#exercise-section

#exercise[
  验证下列映射是双线性型.

  + $f: RR^n times RR^n -> RR$, $f(u, v)=sum_(i=1)^n u_i v_i$;
  + $f: RR^2 times RR^2 -> RR$, $f(u, v)=u_1 v_2$;
  + $f: cal(C)([0, 1]) times cal(C)([0, 1]) -> RR$, $f(g, h)=integral_0^1 g(x) h(x) dif x$.
]

#exercise[
  设 $alpha: U -> RR$ 与 $beta: V -> RR$ 是线性泛函. 证明由 $f(u, v)=alpha(u) beta(v)$ 定义的 $f: U times V -> RR$ 是双线性型.
]

#exercise[
  沿用 $L_f$ 与 $R_f$ 的记号.

  + 证明 $L_f: U -> V^*$ 与 $R_f: V -> U^*$ 都是线性映射.
  + 反过来, 给定 $phi in Hom(U, V^*)$, 证明由 $f(u, v)=phi(u)(v)$ 定义的 $f$ 是双线性型, 且 $L_f=phi$. 由此说明 $f |-> L_f$ 是所有双线性型 $U times V -> RR$ 与 $Hom(U, V^*)$ 之间的一一对应, 并且与加法, 数乘相容.
  + 假设 $U$ 是 $m$ 维的, $V$ 是 $n$ 维的. 求所有双线性型 $U times V -> RR$ 构成的线性空间的维数.
]

#exercise[
  假设 $f: V times V -> RR$ 是 $V$ 上的双线性型, 且满足 $f(u, v)=f(v, u)$ 对任意 $u, v in V$ 成立. 证明 $L_f=R_f$.
]

== 矩阵表示与换基

线性映射在选定基之后可以用矩阵表示, 双线性型也一样. 由@cor:bilinear-basis-determine, 双线性型完全由它在一组基的每一对基向量上的取值决定, 而这些取值恰好可以排成一个矩阵.

假设 $f: U times V -> RR$ 是双线性型, $u_1, u_2, ..., u_m$ 是 $U$ 的一组基, $v_1, v_2, ..., v_n$ 是 $V$ 的一组基. 记

$
  a_(i j)=f(u_i, v_j), quad 1<=i<=m, quad 1<=j<=n,
$

把它们排成 $m$ 行 $n$ 列的矩阵 $A=(a_(i j))_(m times n)$. 称 $A$ 是 $f$ 在基 $u_1, u_2, ..., u_m$ 与 $v_1, v_2, ..., v_n$ 下的*矩阵表示*.

#proposition[
  假设 $u=sum_(i=1)^m x_i u_i$, $v=sum_(j=1)^n y_j v_j$, 记坐标列向量 $x=vec(x_1, x_2, dots.v, x_m)$ 与 $y=vec(y_1, y_2, dots.v, y_n)$. 那么

  $
    f(u, v)=x^top A y.
  $
]<prop:form-matrix-formula>

#proof[
  由@prop:bilinear-expand,

  $ f(u, v)=sum_(i=1)^m sum_(j=1)^n x_i y_j f(u_i, v_j)=sum_(i=1)^m sum_(j=1)^n x_i a_(i j) y_j. $

  这正是 $x^top A y$.
]

这个矩阵与 $L_f$ 的矩阵表示是同一件事的两种写法. 记 $beta_1, beta_2, ..., beta_n$ 为 $v_1, v_2, ..., v_n$ 的对偶基, 那么

$
  L_f (u_i)=sum_(j=1)^n a_(i j) beta_j,
$

因为两边作用在 $v_k$ 上都得到 $a_(i k)$. 所以 $L_f$ 在基 $u_1, u_2, ..., u_m$ 与对偶基 $beta_1, beta_2, ..., beta_n$ 下的矩阵表示正是 $A^top$: 它的第 $i$ 列是 $A$ 的第 $i$ 行.

我们还需要研究矩阵表示在换基下的变化. 假设 $U$ 与 $V$ 各自换了一组基 $u'_1, u'_2, ..., u'_m$ 与 $v'_1, v'_2, ..., v'_n$. 与第1章一样, 把新基向量的坐标并排放置, 得到过渡矩阵

$
  P = mat(u'_1, u'_2, ..., u'_m), quad Q = mat(v'_1, v'_2, ..., v'_n).
$

按同样的方式, 记 $f$ 在新基下的矩阵为 $A'$, 即 $a'_(k l)=f(u'_k, v'_l)$; 要算的就是 $A'$ 与 $A$ 的关系.

旧基下的 $A$ 是 $L_f$ 的矩阵表示的转置, 所以只需要看 $L_f$ 换基之后变成什么. 定义域 $U$ 换了基, 因此矩阵表示需要右乘 $P$; 值域 $V^*$ 换的是对偶基, 而对偶基的过渡矩阵是 $(Q^(-1))^top$, 因此矩阵表示左乘这个矩阵的逆, 而 $(Q^(-1))^top=(Q^top)^(-1)$, 因此需要左乘 $Q^top$. 于是 $L_f$ 的矩阵表示从 $A^top$ 变成 $Q^top A^top P$. 而 $A'$ 是这个矩阵的转置, 所以

$
  A'=P^top A Q.
$

这个公式也可以直接验证. 设 $u$ 与 $v$ 在新基下的坐标是 $x$ 与 $y$, 那么它们在旧基下的坐标是 $P x$ 与 $Q y$ (见第3章); 而由@prop:form-matrix-formula, 同一对向量的值既可以写成 $(P x)^top A (Q y)$, 也可以写成 $x^top A' y$. 由第3章的 $(A B)^top=B^top A^top$ 得 $(P x)^top=x^top P^top$, 所以

$
  x^top A' y = (P x)^top A (Q y) = x^top (P^top A Q) y.
$

这对任意的 $x$, $y$ 都成立, 因此 $A'=P^top A Q$.

特别地, 如果 $f$ 是 $V$ 上的双线性型, 那么只需 $V$ 的一组基 $e_1, e_2, ..., e_n$, 矩阵 $A$ 的元素是 $a_(i j)=f(e_i, e_j)$. 换基时上面的公式变成

$
  A'=P^top A P,
$

其中 $P$ 是 $V$ 的过渡矩阵.

#exercise-section

#exercise[
  取 $RR^2$ 上的双线性型 $f(u, v)=u_1 v_2-u_2 v_1$.

  + 写出 $f$ 在标准基 $e_1, e_2$ 下的矩阵 $A$.
  + 取新基 $e'_1=e_1+e_2$, $e'_2=e_1-e_2$, 写出过渡矩阵 $P$, 并用 $A'=P^top A P$ 算出 $f$ 在新基下的矩阵 $A'$.
  + 比较 $A'$ 与 $A$: 它们相差一个倍数. 这个倍数与 $e'_1$, $e'_2$ 张成的平行四边形的面积有什么关系?
]

#exercise[
  假设 $f: U times V -> RR$ 是双线性型, 定义 $g: V times U -> RR$ 为 $g(v, u)=f(u, v)$. 证明: 如果 $f$ 在基 $u_1, u_2, ..., u_m$ 与 $v_1, v_2, ..., v_n$ 下的矩阵是 $A$, 那么 $g$ 在基 $v_1, v_2, ..., v_n$ 与 $u_1, u_2, ..., u_m$ 下的矩阵是 $A^top$.
]

#exercise[
  假设 $f$ 在基 $u_1, u_2, ..., u_m$ 与 $v_1, v_2, ..., v_n$ 下的矩阵是 $A$. 先从这两组基换到基 $u'_1, u'_2, ..., u'_m$ 与 $v'_1, v'_2, ..., v'_n$ (过渡矩阵为 $P$ 与 $Q$), 再换到基 $u''_1, u''_2, ..., u''_m$ 与 $v''_1, v''_2, ..., v''_n$ (过渡矩阵为 $P'$ 与 $Q'$). 证明分两步换基的结果与一次换到最后一组基的结果相同.
]

== 对称型与反对称型

我们见过的双线性型中, 有一些在交换两个变元时取值不变, 另一些则只改变符号. 这两类值得单独命名.

#definition[
  假设 $f$ 是 $V$ 上的双线性型.

  + 如果 $f(u, v)=f(v, u)$ 对任意 $u, v in V$ 成立, 就称 $f$ 是*对称*的;
  + 如果 $f(u, v)=-f(v, u)$ 对任意 $u, v in V$ 成立, 就称 $f$ 是*反对称*的.
]

#example[
  第2小节的标准内积 $f(x, y)=sum_(i=1)^n x_i y_i$ 是对称的: 交换 $x$ 与 $y$ 只是交换乘法的顺序.

  第2小节的 $f(vec(x_1, y_1), vec(x_2, y_2))=x_1 x_2-x_1 y_2-y_1 x_2+y_1 y_2$ 也是对称的.
]

#example[
  $RR^2$ 上的 $f(u, v)=u_1 v_2-u_2 v_1$ 是反对称的: 交换 $u$ 与 $v$ 后每一项都改变符号, 即 $f(v, u)=-f(u, v)$.
]

#example[
  $f(u, v)=u_1 v_2$ 既不对称也不反对称, 因为 $f(v, u)=v_1 u_2$ 与 $f(u, v)=u_1 v_2$ 之间没有必然的关系.
]

这两类型各有一些直接的性质. 对反对称型, 把定义里的 $u$ 与 $v$ 取成同一个向量, 就得到 $f(v, v)=-f(v, v)$, 也就是 $f(v, v)=0$. 反过来也成立.

#proposition[
  假设 $f$ 是 $V$ 上的双线性型. 那么 $f$ 反对称当且仅当 $f(v, v)=0$ 对任意 $v in V$ 成立.
]<prop:form-alternating>

#proof[
  如果 $f$ 反对称, 那么 $f(v, v)=-f(v, v)$, 所以 $f(v, v)=0$.

  反过来, 假设 $f(v, v)=0$ 对任意 $v$ 成立. 对任意 $u, v in V$,

  $
    0 = & f(u+v, u+v) \
      = & f(u, u)+f(u, v)+f(v, u)+f(v, v) \
      = & f(u, v)+f(v, u),
  $

  因此 $f(u, v)=-f(v, u)$.
]

由此还能看出, 反对称型至少要 $2$ 维的空间才谈得上. 在 $RR^1$ 上取基 $e_1$, 每个向量都是 $c e_1$ 的形式, 而 $f(c e_1, c e_1)=c^2 f(e_1, e_1)=0$, 所以 $RR^1$ 上不存在非零的反对称型.

$f$ 对称时, 两个变元相等的情况也非常特殊. 假设 $q(v)=f(v,v)$, 我们可以从 $q(v)$ 反推出所有 $f(u,v)$ 的值. 展开 $f(u+v, u+v)$ 得到

$
  f(u+v, u+v) = f(u, u)+2 f(u, v)+f(v, v),
$

于是

$
  f(u, v) = 1/2 (f(u+v, u+v)-f(u, u)-f(v, v)).
$

也就是说:

#proposition[极化恒等式][
  如果 $f$ 是对称型, $q(v)=f(v,v)$, 那么

  $ f(u,v)=1/2 (q(u+v)-q(u)-q(v)). $
]<prop:polarization>

需要强调, $q(v)$ 一般不是线性函数: 取 $V = RR^n$ 与标准内积 $f(x,y)=sum_(i=1)^n x_i y_i$, 那么 $q(x)=sum_(i=1)^n x_i^2$, 而 $q(2 x)=4 q(x)$, 并不等于 $2 q(x)$. 事实上, 这类函数称为*二次型*, 下一章将系统地研究它们.

对反对称型, 同一个展开给出 $f(u+v, u+v)=f(u, u)+f(v, v)$: 交叉项恰好抵消.

这两类双线性型的矩阵表示有特殊的形式:

#proposition[
  假设 $f$ 是 $V$ 上的双线性型, 在基 $e_1, e_2, ..., e_n$ 下的矩阵是 $A$.

  + $f$ 对称当且仅当 $A^top=A$;
  + $f$ 反对称当且仅当 $A^top=-A$.
]<prop:form-symmetric-matrix>

#proof[
  如果 $f$ 对称, 那么 $a_(i j)=f(e_i, e_j)=f(e_j, e_i)=a_(j i)$, 所以 $A^top=A$.

  反过来, 假设 $A^top=A$. 对任意 $u=sum_i x_i e_i$ 与 $v=sum_j y_j e_j$, 由@prop:form-matrix-formula, $f(u, v)=x^top A y$, $f(v, u)=y^top A x$. 这两个数都是 $1$ 阶矩阵, 而

  $
    y^top A x = (y^top A x)^top = x^top A^top y = x^top A y,
  $

  其中第一步用了 $1$ 阶矩阵等于自身的转置, 第二步用了第3章的 $(A B)^top=B^top A^top$, 第三步用了 $A^top=A$. 因此 $f(v, u)=f(u, v)$.

  反对称的论证完全相同, 只是每一步多一个负号.
]

#definition[
  一个方阵 $A$ 如果满足 $A^top=A$, 就称它为*对称矩阵*; 如果满足 $A^top=-A$, 就称它为*反对称矩阵*.

]

反对称矩阵的对角元都是 $0$, 因为 $a_(i i)=-a_(i i)$ 推出 $a_(i i)=0$.

任何一个双线性型都可以写成一个对称型和一个反对称型的和. 对任意 $f$, 记 $f' (u, v)=f(v, u)$, 则 $f'$ 也是双线性型, 并且

$
  f = (f+f')/2 + (f-f')/2.
$

右边第一项是对称的, 第二项是反对称的.

#exercise-section

#exercise[
  判断下列双线性型是否对称或反对称.

  + $RR^2$ 上的 $f(u, v)=u_1 v_1+u_2 v_2$;
  + $RR^2$ 上的 $f(u, v)=u_1 v_2$;
  + $RR^2$ 上的 $f(u, v)=u_1 v_2+u_2 v_1$;
  + $RR^3$ 上的 $f(u, v)=u_1 v_1-u_2 v_2$;
  + $cal(C)([0, 1])$ 上的 $f(g, h)=integral_0^1 g(x) h(x) dif x$.
]

#exercise[
  证明: 如果 $f=g+h$, 其中 $g$ 对称, $h$ 反对称, 那么 $g=(f+f')/2$, $h=(f-f')/2$, 其中 $f'(u,v)=f(v,u)$. 由此说明任意双线性型分解为对称部分与反对称部分的方式是唯一的.
]

#exercise[
  证明: 如果 $A$ 是对称矩阵, 那么 $P^top A P$ 也是对称矩阵; 如果 $A$ 是反对称矩阵, 那么 $P^top A P$ 也是反对称矩阵. 使用两种方法: 一种使用矩阵与二次型的联系, 一种直接使用代数计算.
]

#exercise[
  证明任意方阵 $A$ 都可以唯一地写成一个对称矩阵与一个反对称矩阵之和.
]

== 非退化双线性型

第3章里, $V tilde.equiv (V^*)^*$ 有一个不依赖任何选择的同构: 每个 $v$ 对应求值函数 $"ev"_v$. 而 $V tilde.equiv V^*$ 则不然, 第3章给出的同构依赖一组基的选取. 事实上, 每一个这样的同构都对应着一个 $V$ 上的双线性型. 假设 $phi: V -> V^*$ 是一个同构. 对任意 $u, v in V$, $phi(u)$ 是 $V$ 上的线性泛函, 所以 $phi(u)(v)$ 是一个实数. 记

$
  f_phi (u, v) = phi(u)(v).
$

$phi$ 是线性的, 而每个 $phi(u)$ 又是线性泛函, 所以 $f_phi$ 对两个变元分别线性, 也就是 $V$ 上的一个双线性型. 也就是说: 一个 $V tilde.equiv V^*$ 的同构总会给出一个双线性型.

反过来, 给定 $V$ 上的双线性型 $f$, 是不是一定能得到一个 $V -> V^*$ 的同构呢? 一个自然的候选是第2小节里的映射

$
  L_f: V -> V^*, quad L_f (v)=f(v, -).
$

但它未必是同构. 由第2章, 定义域与值域维数相同时, $L_f$ 是同构当且仅当它是单射, 也就是当且仅当它的核只含 $0$. 而 $L_f$ 的核恰好由那些与每个向量配对都为 $0$ 的向量组成.

所以事情可能失败: 如果存在非零的 $v$ 使得对所有的 $u$, $f(v, u)=0$, 那么 $L_f$ 不是单射, 也就不是同构. 例如, 在 $RR^2$ 上取 $f(u, v)=u_1 v_1$, 那么 $u=vec(0, 1)$ 与所有向量的配对都是 $0$, 于是 $f$ 给不出同构.

把两个方向合起来看. 第2小节已经说明, $f |-> L_f$ 是 $V$ 上的双线性型与 $Hom(V, V^*)$ 之间的一一对应 (见那里的习题). 在这个对应下, 同构对应的正是 $Hom(V, V^*)$ 中可逆的那些元素.

#definition[
  假设 $f: U times V -> RR$ 是双线性型.

  + 满足 $f(u, -)=0$ 的 $u in U$ 构成的集合称为 $f$ 的*左核*;
  + 满足 $f(-, v)=0$ 的 $v in V$ 构成的集合称为 $f$ 的*右核*.

  如果左核与右核都只含 $0$, 就称 $f$ 是*非退化*的.

  如果 $L_f$ 与 $R_f$ 都是同构, 就称 $f$ 是一个*完美配对*.
]

#proposition[
  假设 $U$, $V$ 是有限维线性空间, $f: U times V -> RR$ 是双线性型. 那么如下三条等价:

  + $f$ 非退化;
  + $L_f$ 与 $R_f$ 都是单射;
  + $L_f$ 与 $R_f$ 都是同构, 即 $f$ 为完美配对;

  并且此时必有 $dim U = dim V$.
]<prop:form-nondegenerate>

#proof[
  由定义, $f$ 非退化就是说左核与右核都只含 $0$, 也就是 $L_f$ 与 $R_f$ 都是单射. 如果 $L_f$ 是单射, 那么 $dim U<=dim V^*=dim V$; 同理, $R_f$ 是单射给出 $dim V<=dim U$. 两个不等式合起来, $dim U=dim V$, 而定义域与值域维数相同的单射一定是同构. 反过来, 同构当然是单射. 所以后两条也等价.
]

非退化双线性型的矩阵表示有一个更直接的性质.

#corollary[
  假设 $f$ 在基 $u_1, u_2, ..., u_m$ 与 $v_1, v_2, ..., v_n$ 下的矩阵是 $A$. 那么 $f$ 非退化当且仅当 $A$ 可逆; 特别地此时 $A$ 必为方阵.
]<cor:form-nondegenerate-matrix>

#proof[
  由第3小节, $L_f$ 在基 $u_1, u_2, ..., u_m$ 与对偶基 $beta_1, beta_2, ..., beta_n$ 下的矩阵是 $A^top$. 同样的计算给出 $R_f (v_j)=f(-, v_j)=sum_i a_(i j) alpha_i$, 所以 $R_f$ 在基 $v_1, v_2, ..., v_n$ 与对偶基 $alpha_1, alpha_2, ..., alpha_m$ 下的矩阵是 $A$.

  于是左核只含 $0$ 等价于 $A^top$ 可逆, 右核只含 $0$ 等价于 $A$ 可逆. 而由第3章, $A$ 可逆时 $A^top$ 也可逆, 逆是 $(A^(-1))^top$; 把 $A$ 与 $A^top$ 的位置对调就得到反过来的结论. 所以这两个条件是一回事.
]

#example[
  第2小节的标准内积 $f(u, v)=sum_(i=1)^n u_i v_i$ 是非退化的: 若 $f(u, -)=0$, 取 $v=u$ 得 $sum_(i=1)^n u_i^2=0$, 所以 $u=0$.

  $RR^2$ 上的 $f(u, v)=u_1 v_2-u_2 v_1$ 也是非退化的: 若 $f(u, -)=0$, 取 $v=vec(u_2, -u_1)$ 得 $-(u_1^2+u_2^2)=0$, 同样推出 $u=0$.
]

#example[
  退化双线性型也很常见. $RR^2$ 上的 $f(u, v)=u_1 v_1$ 退化: $u=vec(0, 1)$ 与所有向量配对都得 $0$.

  零双线性型是最极端的例子: 它的左核是整个 $U$, 右核是整个 $V$.
]

于是, $V$ 上的每个非退化双线性型都给出一个 $V tilde.equiv V^*$ 的同构 $L_f$. 不同的型给出的同构一般不同, 所以这样的同构有很多个, 只是每一个都需要先选定一个型.

#exercise-section

#exercise[
  判断下列双线性型是否非退化.

  + $RR^2$ 上的 $f(u, v)=u_1 v_1+u_2 v_2$;
  + $RR^2$ 上的 $f(u, v)=u_1 v_2-u_2 v_1$;
  + $RR^2$ 上的 $f(u, v)=u_1 v_1$;
  + $RR^2$ 上的 $f(u, v)=u_1 v_2+u_2 v_1$;
  + $RR^3$ 上的 $f(u, v)=u_1 v_1+u_2 v_2$;
  + $cal(C)([0, 1])$ 上的 $f(g, h)=integral_0^1 g(x) h(x) dif x$.
]

#exercise[
  假设 $f: U times V -> RR$ 是双线性型, 且 $dim U$ 与 $dim V$ 不相等. 证明 $f$ 一定退化.
]

#exercise[
  假设 $f: V times V -> RR$ 非退化. 证明: 如果 $f(u, w)=f(v, w)$ 对每个 $w in V$ 都成立, 那么 $u=v$.
]

#exercise[
  假设 $f: V times V -> RR$ 非退化. 证明每个线性泛函 $phi in V^*$ 都可以唯一地写成 $f(v, -)$ 的形式, 其中 $v in V$.
]

== 正交补

#definition[
  设 $f$ 是 $V$ 上的双线性型, $W subset.eq V$ 是子空间. 记
  $
    W^bot = {v in V : f(w, v)=0, forall w in W},
  $
  称为 $W$ (关于 $f$) 的*正交补*. 此外, 如果 $f(u, v)=0$, 就说 $u$ 与 $v$ *正交*.
]

#example[
  在 $RR^3$ 上取标准内积, $W$ 是过原点的一张平面. 这时 $v in W^bot$ 说的就是 $v$ 与 $W$ 中的每个向量内积为零, 也就是与 $W$ 垂直. 与一张平面垂直的所有向量构成过原点的一条直线 $L$, 所以 $W^bot=L$, 并且每个向量都能唯一地写成一个 $W$ 中的向量与一个 $L$ 中的向量之和, 即 $RR^3=W plus.o L$.

  正交补这个名字就是从这种情形来的: $W^bot$ 与 $W$ 正交, 而且两者恰好拼成整个空间. 不过需要注意的是, 一般线性空间中没有 "垂直" 一说, 整个空间也不一定是 $W$ 和 $W^bot$ 的直和, 甚至 $W$ 和 $W^bot$ 的交集不一定只有 ${0}$.
]

$W^bot$ 确实是子空间: 若 $v_1, v_2 in W^bot$, 那么对每个 $w in W$ 都有 $f(w, alpha v_1 + beta v_2)=alpha f(w, v_1)+beta f(w, v_2)=0$, 所以 $alpha v_1+beta v_2 in W^bot$.

定义中让第一个变元取遍 $W$ 中的向量. 对一般的双线性型, 也可以让第二个变元取遍 $W$, 这样得到的是另一个子空间, 两者未必相等, 因此一般有_左_正交补与_右_正交补之分. _本小节只讨论 $f$ 是对称型或反对称型的情形_, 此时 $f(w, v)$ 与 $f(v, w)$ 只相差一个符号, 一个为零当且仅当另一个为零, 两个方向给出同一个集合, 不必区分.

取 $W=V$, 条件就变成 "与每个向量都配对为零"; 所以 $f$ 非退化当且仅当 $V^bot={0}$.

$W^bot$ 有多大? 在标准内积那个例子里, $W$ 与 $W^bot$ 是一张平面与一条直线, 两者的维数加起来正好是 $3$. 一般的非退化型也应该如此: $W$ 中的每个向量 $w$ 给出一个限制 $f(w, v)=0$, 而 $W$ 中不同的向量给出的限制也不同 (非退化性说的正是 $f(w, -)=0$ 迫使 $w=0$), 于是 $W$ 有几维, 就会从 $V$ 中削掉几维, 剩下的空间就是 $W^bot$, 其维数是 $dim V-dim W$.

#proposition[
  设 $f$ 是 $V$ 上的非退化双线性型, $W subset.eq V$ 是子空间. 那么
  $
    dim W^bot = dim V - dim W.
  $
]<prop:form-orthogonal-dim>

#proof[
  考虑映射
  $
    rho: V -> W^*, quad rho(v)(w) = f(w, v).
  $
  对固定的 $v$, $w |-> f(w, v)$ 确实是 $W$ 上的线性泛函, 所以 $rho$ 以 $W^*$ 为值域. 而 $rho(v)=0$ 说的正是 $f(w, v)=0$ 对每个 $w in W$ 成立, 也就是 $v in W^bot$. 因此 $W^bot = ker rho$.

  再说明 $rho$ 是满射. 给定 $psi in W^*$, 先把它扩张成 $V$ 上的线性泛函: 取 $W$ 的一组基并扩充为 $V$ 的一组基 (由@cor:basis-completion), 让 $Psi$ 在 $W$ 的基上取 $psi$ 规定的值, 在扩充出来的基向量上取 $0$, 再线性延拓. 由非退化性, $R_f: V -> V^*$ 是同构, 所以存在 $v in V$ 满足 $R_f (v)=Psi$, 即 $f(-, v)=Psi$. 于是对每个 $w in W$ 都有
  $
    rho(v)(w)=f(w, v)=Psi(w)=psi(w),
  $
  即 $rho(v)=psi$. 所以 $rho$ 是满射.

  最后由第2章的秩-零化度公式, $dim W^bot=dim ker rho=dim V-dim W^*=dim V-dim W$.
]

$W inter W^bot$ 能有多大? 下面两个例子里, 它等于 $W$ 本身.

#example[
  在 $RR^2$ 上取 $f(u, v)=u_1 v_1-u_2 v_2$. 它是对称型, 在基 $e_1, e_2$ 下的矩阵是 $mat(1, 0; 0, -1)$, 可逆, 所以非退化. 取 $W=span{vec(1, 1)}$. 由 $f(vec(1, 1), vec(1, 1))=1-1=0$ 与@prop:form-orthogonal-dim 得 $dim W^bot=1$ 且 $vec(1, 1) in W^bot$, 所以 $W^bot=W$. 于是 $W inter W^bot=W!={0}$, 而 $V$ 不等于 $W plus.o W^bot$.

  在 $RR^2$ 上取反对称型 $f(u, v)=u_1 v_2-u_2 v_1$, 它也是非退化的. 取 $W=span{e_1}$, 由 $f(e_1, e_1)=0$ 同样得到 $W^bot=W$.
]

正交补这个名字容易让人以为它是 $W$ 的补, 上面的例子说明这个期望会落空. 那么什么时候它真的是补?

#corollary[
  设 $f$ 是 $V$ 上的非退化双线性型, $W subset.eq V$ 是子空间. 那么如下三条等价:

  + $W inter W^bot={0}$;
  + $V=W plus.o W^bot$;
  + $f$ 在 $W$ 上的限制非退化.

]<cor:form-orthogonal-complement>

#proof[
  由@prop:form-orthogonal-dim, $dim W+dim W^bot=dim V$. 若 $W inter W^bot={0}$, 则由@prop:sum-dim, $W+W^bot$ 的维数是 $dim W+dim W^bot=dim V$, 因此 $W+W^bot=V$; 而 $W$ 与 $W^bot$ 交为零, 所以这是直和分解 $V=W plus.o W^bot$. 反过来, 若 $V=W plus.o W^bot$, 按直和的定义就有 $W inter W^bot={0}$. 所以前两条等价.

  $W inter W^bot$ 中的向量正是 $W$ 中那些满足 $f(w, x)=0$ 对每个 $w in W$ 成立的向量 $x$, 也就是 $f$ 在 $W$ 上的限制的右核. 而限制在 $W$ 上的型仍然是对称型或反对称型, 左核与右核相同, 所以 $W inter W^bot={0}$ 等价于这个限制非退化.
]

正交补这个操作还有一个对称之处: 再取一次就回到了原来的子空间.

#proposition[
  设 $f$ 是 $V$ 上的非退化双线性型, $W subset.eq V$ 是子空间. 那么 $W subset.eq (W^bot)^bot$, 从而 $(W^bot)^bot=W$.
]<prop:form-double-orthogonal>

#proof[
  取 $x in W$. 对每个 $y in W^bot$, 由 $y$ 的定义与 $x in W$ 得 $f(x, y)=0$, 这正是 $x in (W^bot)^bot$ 的意思. 所以 $W subset.eq (W^bot)^bot$. 而由@prop:form-orthogonal-dim,
  $
    dim (W^bot)^bot=&dim V-dim W^bot\ =&dim V-(dim V-dim W)=dim W.
  $
  有限维空间中, 包含关系加上维数相等就是相等, 所以 $(W^bot)^bot=W$.
]

什么样的 $f$ 才能保证 $W inter W^bot={0}$ 对每个子空间 $W$ 都成立? 若存在非零的 $x$ 使 $f(x, x)=0$, 取 $W$ 为 $x$ 张成, 则对每个 $w=lambda x in W$ 都有 $f(w, x)=lambda f(x, x)=0$, 也就是 $x in W^bot$, 交里就有了非零向量. 所以要保证交为零, 必须有

$
  f(x, x)!=0, quad forall x!=0.
$

反对称型永远做不到这一点 (它总有 $f(x, x)=0$), 所以只有对称型有希望. 而满足这个条件的对称型只有两类: $f(x, x)$ 对每个非零的 $x$ 恒为正, 或恒为负, 分别称为*正定*与*负定*.

有了这个条件, 每个子空间 $W$ 都给出直和分解 $V=W plus.o W^bot$: 由@cor:form-orthogonal-complement, 只需验证 $f$ 在 $W$ 上的限制非退化, 而 $x in W$ 满足 $f(x, -)=0$ 时取 $w=x$ 得 $f(x, x)=0$, 于是 $x=0$. 标准内积是正定的典型例子, 这两类特殊的对称型我们会在后面专门研究.

#exercise-section

#exercise[
  在 $RR^3$ 的标准内积下, 求 $W=span{vec(1, 1, 0), vec(0, 1, 1)}$ 的正交补, 并验证 $RR^3=W plus.o W^bot$.
]

#exercise[
  在 $RR^3$ 上取 $f(u, v)=u_1 v_1+u_2 v_2-u_3 v_3$. 判断 $f$ 是否非退化, 并求下列子空间的正交补:

  + $W=span{e_1, e_2}$;
  + $W=span{e_3}$;
  + $W=span{vec(1, 0, 1)}$.

  对每个 $W$ 判断是否有 $V=W plus.o W^bot$.
]

#exercise[
  去掉非退化这个条件, @prop:form-orthogonal-dim 的公式一般不再成立. 在 $RR^2$ 上取 $f(u, v)=u_1 v_1$, 求 $W=RR e_2$ 的正交补, 并与 $dim V-dim W$ 比较; 再说明上面的直观推理中哪一步在 $f$ 退化时失效了.
]

#exercise[
  设 $W_1 subset.eq W_2 subset.eq V$ 是子空间. 证明 $W_2^bot subset.eq W_1^bot$.
]

#exercise[
  设 $W_1$, $W_2 subset.eq V$ 是子空间. 证明 $(W_1+W_2)^bot=W_1^bot inter W_2^bot$, 并由此证明 $(W_1 inter W_2)^bot=W_1^bot+W_2^bot$.
]

#exercise[
  设 $f$ 是 $V$ 上的对称型, 且 $f(x, x)!=0$ 对每个非零的 $x$ 成立. 证明 $f$ 要么正定, 要么负定. (提示: 若有 $f(u, u)>0$ 而 $f(v, v)<0$, 那么 $u$, $v$ 必然线性无关; 考虑关于 $t$ 的二次函数 $f(t u+v, t u+v)$, 它的判别式为 $4 f(u, v)^2-4 f(u, u) f(v, v)>0$, 所以有实根 $t_0$, 而 $t_0 u+v$ 不是零向量.)
]

#supp-exercise-section

#hard-exercise[
  证明任何一个 $RR^2$ 上满足 $f(u, v)=-f(v, u)$ 的双线性型都是 $f(u, v)=c(u_1 v_2-u_2 v_1)$ 的形式. 也就是说, 这样的双线性型构成的空间是 1 维的.
]

#hard-exercise(level: 1)[
  本题证明: 非退化的反对称双线性型只可能存在于偶数维空间上.

  设 $f$ 是 $V$ 上的非退化反对称双线性型, $dim V=n$.

  + 证明 $f$ 不是零, 从而存在 $e_1, e_2 in V$ 满足 $f(e_1, e_2)!=0$; 再证明这样取到的 $e_1, e_2$ 线性无关. 记 $W$ 为 $e_1$ 和 $e_2$ 张成的子空间.
  + 证明 $f$ 在 $W$ 上的限制是非退化的, 由此推出 $W inter W^bot={0}$, 因此 $V=W plus.o W^bot$ 且 $dim W^bot=n-2$.
  + 证明 $f$ 在 $W^bot$ 上的限制仍是非退化的反对称型. (提示: 若 $x in W^bot$ 与 $W^bot$ 中的每个向量配对都为 $0$, 要说明 $x=0$; 由 $V=W plus.o W^bot$, 只需再说明 $x$ 与 $W$ 中的每个向量配对也为 $0$.)
  + 对 $n$ 归纳, 证明 $n$ 是偶数.
]
