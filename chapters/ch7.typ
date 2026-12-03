#import "../prelude.typ": *
#show: show-ref

= 行列式与迹 <sec:determinant-trace>

行列式是线性映射最重要的性质之一. 它将一个映射 $phi$ 变为一个数 $det phi$, 而从这个数中我们可以获知映射本身的关键信息. 例如, $phi$ 可逆当且仅当 $det phi!=0$. 几何上, 行列式可以理解为有向的体积. 迹则是另一种从映射中提取一个数的方式; 它是 
唯一一个自然的" 从映射到实数的线性映射. 另一方面, 迹是行列式的一阶逼近. 这一章的目标就是解释这两个重要概念.

== 多线性型

双线性型有两个输入, 行列式则需要 $n$ 个. 把双线性型的定义照搬过来, 得到的就是在每个输入上分别线性的映射.

#definition[
  设 $V$ 是实线性空间, $k$ 是正整数. 映射 $f: V^k -> RR$ 称为 *$k$-线性*的, 如果对每个 $i = 1, ..., k$, 固定其余 $k-1$ 个变元后, 映射
  $
    x |-> f(v_1, ..., v_(i-1), x, v_(i+1), ..., v_k)
  $
  都是 $V$ 到 $RR$ 的线性映射. 取值在 $RR$ 的 $k$-线性映射也称为 *$k$-线性型*.
]

$k=1$ 时, $k$-线性型就是线性泛函; $k=2$ 时, 就是双线性型. 展开公式对一般的 $k$ 同样成立, 证明方法就是把双线性的展开逐次套用.

#proposition[
  设 $f: V^k -> RR$ 是 $k$-线性的, $e_1, ..., e_n$ 是 $V$ 的一组基. 若
  $
    v_i = sum_(j=1)^n a_(i j) e_j, space i = 1, ..., k,
  $
  那么
  $
    f(v_1, ..., v_k) = sum_(j_1, ..., j_k) a_(1 j_1) ... a_(k j_k) f(e_(j_1), ..., e_(j_k)).
  $
]<prop:multilinear-expand>

#proof[
  对变元的个数归纳. $k=1$ 时就是线性泛函的展开. 设结论对 $k-1$ 成立. 固定前 $k-1$ 个变元, $f(v_1, ..., v_(k-1), -)$ 是线性的, 所以
  $
    f(v_1, ..., v_k) = sum_(j_k) a_(k j_k) f(v_1, ..., v_(k-1), e_(j_k)).
  $
  对每个 $f(v_1, ..., v_(k-1), e_(j_k))$ 再用归纳假设即可.
]

于是 $f$ 完全由它在基向量组 $(e_(j_1), ..., e_(j_k))$ 上的 $n^k$ 个值决定.

$k$-线性型构成的空间并不小: $n$ 维空间里基向量组共有 $n^k$ 个, 而这些组上的取值可以任意指定, 所以它的维数是 $n^k$.

双线性型有对称与反对称之分. 变元增加到 $k$ 个以后, 同样可以要求交换任意两个变元时函数值不变, 或者要求它变号. 我们关心的是后一种.

#definition[
  设 $f: V^k -> RR$ 是 $k$-线性的. 若交换 $f$ 的任意两个变元后函数值变号, 即对任意 $i < j$ 与任意 $v_1, ..., v_k in V$,
  $
    f(..., v_j, ..., v_i, ...) = -f(..., v_i, ..., v_j, ...),
  $
  则称 $f$ 是*完全反对称*的.
]

$k=2$ 时, 这就是第四章的反对称双线性型.

完全反对称有一个更简单的等价说法, 可以看成反对称双线性型 $f(v,v)=0$ 的推广.

#proposition[
  设 $f: V^k -> RR$ 是 $k$-线性的. 则 $f$ 完全反对称, 当且仅当只要有两个变元相等, 就有 $f(v_1, ..., v_k) = 0$.
]<prop:alternating-zero>

#proof[
  若 $f$ 完全反对称, 取 $v_i = v_j$, 交换这两个变元后函数值不变, 按定义又应当变号, 所以 $f = -f$, 即 $f = 0$.

  反过来, 设有两个变元相等时 $f = 0$. 固定其余变元, 只让第 $i$ 与第 $j$ 个变元变化. 对任意 $u$, $w$, 定义 $g(u,w)=f(..., u, ..., w, ...)$, 其中 $u$ 在第 $i$ 个位置, $w$ 在第 $j$ 个位置. 那么根据定义, $g$ 关于两个变元也分别线性, 而且 $g(u,u)=f(..., u, ..., u, ...)=0$. 因此由@prop:form-alternating, $g$ 是反对称的, 即

  $ f(..., u, ..., w, ...)=-f(..., w, ..., u, ...). $

  这就证明了 $f$ 的完全反对称性.
]

完全反对称型在基向量组上的取值受到很强的限制. 若一组下标 $(j_1, ..., j_k)$ 中有重复, 对应的值就是 $0$. 若互不相同, 可以通过若干次交换把它们排成递增顺序, 每次交换变号, 所以最终的值只差一个符号. 事实上, 把一组互不相同的下标重排成递增顺序, 所需的交换次数的奇偶性与交换方式无关, 因此只由下标组本身决定; 由此得到符号 $epsilon(j_1, ..., j_k)$ 如下: 从 $(1,2,...,n)$ 开始经过若干次交换得到 $(j_1, ..., j_k)$. 如果经过奇数次交换, 定义 $epsilon(j_1, ..., j_k)=-1$; 如果经过偶数次交换, 定义 $epsilon(j_1, ..., j_k)=1$. 那么, 完全反对称性等价于

$ f(v_j_1,...,v_j_k)=epsilon(j_1,...,j_k) dot f(v_1,...,v_k). $

#proposition[
  设 $dim V = n$, $f: V^k -> RR$ 是完全反对称 $k$-线性型. 取 $V$ 的一组基 $e_1,...,e_n$, 则 $f$ 由它在所有递增下标组 $(e_(i_1), ..., e_(i_k))$ 上的值决定, 其中 $i_1 < ... < i_k$. 特别地, 完全反对称 $k$-线性型构成的空间的维数是 $binom(n, k)$.
]<prop:alternating-dim>

#proof[
  任取一组下标 $(j_1, ..., j_k)$. 若有重复, $f$ 在这组上的值为 $0$. 若互不相同, 把它们重排成递增顺序 $i_1 < ... < i_k$, 每次交换仅符号变化. 所以所有值都由递增下标组上的值决定. 反过来, 递增下标组上的值可以任意指定, 其余的值按上式补全, 就得到一个完全反对称型. 所以空间的维数是递增下标组的个数 $binom(n, k)$.
]

#corollary[
  设 $dim V = n$.
  + $k > n$ 时, 唯一的完全反对称 $k$-线性型是零.
  + $k = n$ 时, 完全反对称 $n$-线性型构成的空间的维数是 $1$.
]<cor:alternating-dim>

#proof[
  $k > n$ 时, 没有递增的 $k$ 元下标组, 所以 $binom(n, k) = 0$. $k = n$ 时, 只有一组下标 $1 < ... < n$, 这个空间由 $f(e_1, ..., e_n)$ 这一个数决定.
]

#exercise-section

#exercise[
  证明 $k$-线性型 $V^k -> RR$ 在逐点加法和数乘下构成线性空间, 并利用@prop:multilinear-expand 证明它的维数是 $n^k$, 其中 $n = dim V$.
]

#exercise[
  证明: 把一组互不相同的下标重排成递增顺序时, 交换次数的奇偶性与交换的方式无关. (提示: 交换相邻的两项恰好改变奇偶性, 而任意一次交换都可以用奇数次相邻交换代替.)
]

#exercise[
  证明: 在 $1, ..., n$ 的全部 $n!$ 个排列中, $epsilon$ 取 $1$ 的排列与取 $-1$ 的排列一样多.
]

== 行列式

上一节最后的推论说, $n$ 维空间上非零的完全反对称 $n$-线性型在相差一个常数的意义下只有一个. 取一个非零的完全反对称 $n$-线性型 $omega$. 对于 $phi:V->V$, 复合
$
  (v_1, ..., v_n) |-> omega(phi (v_1), ..., phi (v_n))
$
仍是完全反对称 $n$-线性型. 既然非零的这种型只差一个常数, 新得到的型必定是 $omega$ 的某个倍数, 也就是说, 存在一个数 $c$, 使
$
  omega(phi (v_1), ..., phi (v_n)) = c omega(v_1, ..., v_n)
$
对一切 $v_1$, ..., $v_n in V$ 成立. 把 $omega$ 换成 $k omega$, 等式两边同时乘上 $k$, 得到的仍是同一个 $c$, 所以 $c$ 只由 $phi$ 决定.

#definition[
  设 $V$ 是 $n$ 维实线性空间, $phi: V -> V$ 是线性变换. 取 $V$ 上一个非零的完全反对称 $n$-线性型 $omega$. 使得
  $
    omega(phi (v_1), ..., phi (v_n)) = c omega(v_1, ..., v_n), space forall v_1, ..., v_n in V
  $
  成立的数 $c$ 与 $omega$ 的选取无关, 称为 $phi$ 的*行列式*, 记作 $det phi$.
]

#proposition[行列式的乘性][
  设 $phi$, $psi: V -> V$ 是线性变换. 则
  $
    det id_V = 1, space det(psi compose phi) = det psi dot det phi.
  $
]<prop:determinant-multiplicative>

#proof[
  对第一个等式, $id_V$ 不改变任何一个 $v_i$, 所以比例是 $1$.

  对第二个等式, 取任一非零的 $omega$, 把定义用两次:
  $
    omega(psi (phi (v_1)), ..., psi (phi (v_n))) =& (det psi) omega(phi (v_1), ..., phi (v_n))\
    =& (det psi) (det phi) omega(v_1, ..., v_n).
  $
  左边的比例按定义就是 $det(psi compose phi)$.
]

#proposition[
  线性变换 $phi: V -> V$ 可逆, 当且仅当 $det phi != 0$.
]<prop:determinant-invertible>

#proof[
  若 $phi$ 可逆, 由乘性 $det phi dot det(phi^(-1)) = det id_V = 1$, 所以 $det phi != 0$.

  反过来, 设 $det phi != 0$ 而 $phi$ 不可逆. 这时有非零的 $v$ 使 $phi (v) = 0$. 对任意 $v_2, ..., v_n$, 定义给出
  $
    (det phi) omega(v, v_2, ..., v_n) = omega(phi (v), phi (v_2), ..., phi (v_n)) = 0.
  $
  若 $omega(v, v_2, ..., v_n)$ 对一切 $v_2, ..., v_n$ 都为零, 则 $omega$ 本身就是零; 所以总能取到一组使这个值非零, 于是 $det phi = 0$, 与假设矛盾.
]

几何上, 完全反对称 $n$-线性型可以看作是对于 $V$ 的 "体积" 的度量, 而行列式则可以看作是 $phi$ 在空间上造成的体积膨胀的比例. 取标准基与归一化的 $omega$, 那么 $omega(v_1, ..., v_n)$ 就是 $n$ 个向量张成的平行多面体的带符号体积. 把 $v_i = phi (e_i)$ 代入定义, 得到的正是 $det phi$. 所以 $det phi$ 是 $phi$ 把体积放大的倍数. 如果 $det phi$ 为负, 说明 $phi$ 反转了空间的定向; 如果 $det phi=0$, 说明 $phi$ 将空间坍缩成了维数更小, 体积为0的空间.

矩阵的行列式定义为它们所代表的线性变换的行列式. 设 $A$ 是 $phi$ 在某组基下的矩阵, 定义
$
  det A = det phi.
$
在相似变换 $P^(-1) A P$ 下, 矩阵代表的线性变换不变, 只是线性空间换了一组基; 因此
$
  det P^(-1) A P = det A.
$
变换的行列式有哪些性质, 矩阵的行列式就有哪些性质, 而且不必重新证明: 若 $A$, $B$ 分别是 $phi$, $psi$ 的矩阵, 那么 $A B$ 是 $psi compose phi$ 的矩阵, 于是
$
  det A B = det(psi compose phi) = det psi dot det phi = det A dot det B,
$
并且 $A$ 可逆当且仅当 $det A != 0$.

#proposition[
  假设 $phi^*: V^*->V^*$ 为 $phi$ 的转置, 则 $det phi^* = det phi$. 对应地, 若 $A$ 是 $n$ 阶实方阵. 则 $det A^top = det A$.
]<prop:determinant-transpose>

#proof[
  取 $V$ 的基 $e_1, ..., e_n$ 与对偶基 $alpha_1, ..., alpha_n$, 设 $phi$ 的矩阵是 $A = (a_(i j))$, 即 $phi (e_j) = sum_i a_(i j) e_i$. 转置映射 $phi^*$ 由 $phi^* alpha_i = alpha_i compose phi$ 给出, 在对偶基下的矩阵是 $A^top$.

  取 $omega$ 使 $omega(e_1, ..., e_n) = 1$. 用它把完全反对称型从 $V$ 搬到 $V^*$: 对 $f_1, ..., f_n in V^*$, 令
  $
    eta(f_1, ..., f_n) = omega (sum_j f_1 (e_j) e_j, ..., sum_j f_n (e_j) e_j).
  $
  第 $j$ 个括号是以 $f_j$ 的坐标为坐标的向量. 交换两个变元只是交换两个括号, 所以 $eta$ 也是完全反对称 $n$ 线性型, 并且 $eta(alpha_1, ..., alpha_n) = omega(e_1, ..., e_n) = 1$.

  把 $f_i$ 取成 $phi^* alpha_i$. 它的坐标是
  $
    (phi^* alpha_i)(e_j) = alpha_i (phi (e_j)) = a_(i j),
  $
  所以第 $i$ 个括号以 $A$ 的第 $i$ 行为坐标, 这 $n$ 个括号排成矩阵 $A$. 按行列式的定义, 把 $omega$ 作用在这组向量上就是取坐标矩阵的行列式, 于是
  $
    eta(phi^* alpha_1, ..., phi^* alpha_n) = det A.
  $
  另一方面, 按行列式在 $V^*$ 上的定义, 左边等于 $det (phi^*) dot eta(alpha_1, ..., alpha_n) = det (phi^*)$. 又 $det A = det phi$, 所以 $det (phi^*) = det phi$, 即
  $
    det A^top = det (phi^*) = det phi = det A.
  $
]

#example[
  我们在上一章中看到平面上的正交变换分为两种, 旋转和反射. 利用行列式, 我们可以在代数上区分这两种变换. 设 $A$ 正交, 即 $A^top A = I_n$. 由乘性与@prop:determinant-transpose,
  $
    (det A)^2 = det(A^top) dot det A = det(A^top A) = det I_n = 1,
  $
  所以 $det A = 1$ 或 $det A = -1$. 两种符号对应两种几何行为:

  + $det A = 1$ 时, 变换保持定向, 对应旋转;
  + $det A = -1$ 时, 变换翻转定向; 在2维空间里, 它就是关于某条过原点的直线的反射; 维数更高时, 它是旋转与反射的复合.

  几何上, 这一结果可以这样理解. 取一组标准正交基, 那么这组标准正交基构成的高维正方体的体积是 $1$. 正交变换将标准正交基转移到另一组标准正交基, 因此体积没有膨胀, 也就是行列式为 $1$.
]

#exercise-section

#exercise[
  对线性变换 $phi: V -> V$ 与 $k in RR$, 用行列式的定义证明 $det(k phi) = k^n det phi$.
]

#exercise[
  设 $phi: V -> V$ 满足 $phi compose phi = id_V$. 证明 $det phi = plus.minus 1$.
]

#exercise[
  对 $2$ 阶正交矩阵, 用行列式区分上一章给出的两种形状, 并说明它们分别对应旋转与反射.
]

== 迹

行列式可以从线性变换中得到一个数. 然而, 行列式并不是线性的; $det(phi+psi)$ 和 $det phi + det psi$ 之间没有必然联系. 迹是另一种从线性变换得到数的方式; 与行列式不同的是, 它是线性的, 而且某种意义上是最典范的这种映射. 另外我们还将看到迹事实上就是行列式的导数, 这两者之间的联系尤为重要且有趣.

迹有非常多种定义方式, 不过一个完全自然的定义需要@sec:tensor[]中引入张量积后才能完全理解. 为了清晰起见, 我们在这里暂时对矩阵来定义迹.

设 $V$ 是线性空间, 记所有 $V->V$ 的线性映射构成的空间为 $End(V)$ (也就是 $Hom(V,V)$). 我们将用矩阵来表示 $End(V)$ 中的元素. 假设我们有这样一个线性映射 $tau:End(V)->RR$. 我们希望它在换基下是保持不变的, 这样它就只和映射有关, 而和映射的某一个特定表示形式无关. 也就是说, 我们希望 $tau(P A P^(-1))=tau(A)$. 用 $A P$ 替换 $A$, 我们得到 $tau(P A)=tau(A P)$.

事实上, 本质只存在一种线性映射是满足这个条件的:

#theorem[
  存在线性映射 $tau:End(V)->RR$ 满足 $tau(A B)=tau(B A)$ 对任意矩阵 $A$, $B$ 成立, 并且任意两个这样的线性映射都是成比例的. 特别地, 我们选取其中一个满足 $tau(I)=dim V$. 这个 $tau$ 被称为*迹*, 记作 $tr$.
]

#proof[
  _存在性._ 令 $tau_0 (A) = sum_i a_(i i)$ 为对角线之和. 它对矩阵的加法与数乘是线性的, 并且
  $
    tau_0 (A B) = sum_i sum_j a_(i j) b_(j i) = sum_j sum_i b_(j i) a_(i j) = tau_0 (B A).
  $
  而 $tau_0 (I_n) = n$.

  _唯一性._ 记 $E_(i j)$ 为第 $i$ 行第 $j$ 列为 $1$、其余位置为 $0$ 的方阵, 称为初等矩阵. 这些 $E_(i j)$ 构成所有 $n$ 阶方阵的基, 并且
  $
    E_(i j) E_(j l) = E_(i l), space E_(j l) E_(i j) = delta_(l i) E_(j j).
  $
  这里 $delta_(i j)$ 是*Kronecker符号*, 当 $i=j$ 时等于 $1$, 否则等于 $0$.
  
  设 $tau$ 满足条件, 于是 $tau(E_(i j) E_(k l)) = tau(E_(k l) E_(i j))$. 取 $k = j$, 上面两式把左边的乘积化为单个初等矩阵, 把右边的乘积化为对角的初等矩阵:
  $
    tau(E_(i l)) = tau(delta_(l i) E_(j j)).
  $
  当 $i != l$ 时右边为 $0$, 所以每个非对角初等矩阵的像都是 $0$. 当 $i = l$ 时, 上式对每个 $j$ 都成立, 说明所有对角初等矩阵的像都等于同一个数 $c$. 于是
  $
    tau(A) = sum_(i, j) a_(i j) tau(E_(i j)) = c sum_i a_(i i) = c tau_0 (A).
  $

  所以满足条件的线性映射恰好是 $tau_0$ 的倍数, 而 $tau_0 (I_n) = dim V$, 其中满足 $tau(I) = dim V$ 的只有一个, 就是 $tau_0$.
]

迹也可以直接定义在映射上, 不过这种定义方式也许目前来看比较奇怪. 对 $f in V^*$ 与 $v in V$, 记 $T_(f, v)$ 为映射
$
  x |-> f(x) v.
$
它是 $End(V)$ 里最简单的一类元素; 事实上, 所有 $T_(f, v)$ 张成整个 $End(V)$.

#proposition[
  存在唯一的线性映射 $tr: End(V) -> RR$, 使
  $
    tr T_(f, v) = f(v), space forall f in V^*, space v in V.
  $
]<prop:trace-rank-one>

为什么偏偏挑这类映射, 以及为什么说这个定义最自然, 要等@sec:tensor[]引入张量积之后才能说清楚.

迹与行列式的联系十分紧密. 简单来说, 迹是行列式在恒等变换处的导数.

#proposition[
  设 $A$ 是 $n$ 阶实方阵. 则 $det(I_n + t A)$ 是关于 $t$ 的 $n$ 次多项式, 而其一次项系数等于 $tr A$.
]<prop:trace-first-order>

#proof[
  取定 $V$ 的一组基 $e_1, ..., e_n$ 与满足 $omega(e_1, ..., e_n) = 1$ 的 $omega$. 按定义,
  $
    det(I_n + t A) = omega((I_n + t A) e_1, ..., (I_n + t A) e_n).
  $
  把 $(I_n + t A) e_i$ 写成 $e_i + t A e_i$, 再用 $omega$ 的 $n$ 线性展开. 展开后每一项在各个位置上要么是 $e_i$, 要么是 $t A e_i$, 总共 $2^n$ 项. 全部是 $e_i$ 的那一项是 $omega(e_1, ..., e_n) = 1$, 给出常数项. 恰好有一个位置 $i$ 取 $t A e_i$ 的项形如
  $
    omega(e_1, ..., t A e_i, ..., e_n),
  $
  其中 $t A e_i$ 位于第 $i$ 个位置. 把 $t A e_i = t sum_k a_(k i) e_k$ 展开, 其余位置都是对应的 $e_j$, 只有 $k = i$ 的项不为零, 值是 $t a_(i i)$. 对 $i$ 求和, 得到 $t sum_i a_(i i) = t tr A$.

  含两个或更多 $t A e_i$ 的项, $t$ 的次数至少是 $2$. 所以一次项就是 $t tr A$.
]

#exercise-section

#exercise[
  设 $phi$ 是幂等变换, 即 $phi compose phi = phi$. 证明 $tr phi$ 等于 $phi$ 的像的维数.
]

#exercise[
  设 $A$, $B$, $C$ 是 $n$ 阶方阵. 证明 $tr(A B C) = tr(B C A)$, 并举例说明 $tr(A B C)$ 与 $tr(A C B)$ 一般不相等.
]

#exercise[
  写出 $n = 2$ 时 $det(I_2 + t A)$ 的完整展开式, 用 $tr A$ 与 $det A$ 表示各项系数.
]

#exercise[
  假设 $V$ 是内积空间, $phi:V->V$ 满足 $tr phi!=0$. 证明: 存在 $v in V$, 使得 $phi(v)$ 和 $v$ 不正交.
]

#supp-exercise-section

#hard-exercise(level: 1)[
  本题推出行列式的在矩阵表示下的公式. 设 $e_1, ..., e_n$ 是 $V$ 的一组基, $omega$ 满足 $omega(e_1, ..., e_n) = 1$, 线性变换 $phi$ 在这组基下的矩阵是 $A = (a_(i j))$, 也就是 $phi (e_j) = sum_i a_(i j) e_i$.

  + 把 $det phi = omega(phi (e_1), ..., phi (e_n))$ 用 $omega$ 的 $n$-线性展开, 说明它是 $n^n$ 项之和, 每一项形如
    $
      a_(i_1 1) a_(i_2 2) ... a_(i_n n) omega(e_(i_1), ..., e_(i_n)).
    $
  + 说明若 $(i_1, ..., i_n)$ 中有重复, 这一项为零; 剩下的项与 $1, ..., n$ 的排列一一对应.
  + 利用 $omega(e_(sigma(1)), ..., e_(sigma(n))) = epsilon(sigma)$ 写出
    $
      det A = sum_(sigma) epsilon(sigma) a_(sigma(1) 1) a_(sigma(2) 2) ... a_(sigma(n) n).
    $
  + 用上面的公式重新证明 $det A^top = det A$.
]

#hard-exercise(level: 1)[
  本题证明@prop:trace-rank-one, 也就是按 $T_(f, v)$ 上的取值定义的迹确实存在且唯一. 设 $e_1, ..., e_n$ 是 $V$ 的基, $alpha_1, ..., alpha_n$ 是对偶基.

  + 设 $v = sum_i v_i e_i$ 与 $f = sum_k f_k alpha_k$. 证明 $T_(f, v)$ 把 $e_k$ 送到 $f_k v$, 因此它的矩阵第 $i$ 行第 $k$ 列是 $f_k v_i$. 由此说明 $T_(alpha_i, e_j) = E_(j i)$.
  + 证明每个线性变换都能写成有限个 $T_(f, v)$ 的和, 也就是说这些元素张成 $End(V)$.
  + 设 $phi = sum_(k=1)^m T_(f_k, v_k)$ 是 $phi$ 的一种写法, 矩阵为 $A = (a_(i j))$. 逐项使用第一问的结果, 证明
    $
      sum_(k=1)^m f_k (v_k) = sum_i a_(i i).
    $
    特别地, 左端的和只与 $phi$ 有关, 与把 $phi$ 写成 $T_(f, v)$ 的方式无关.
  + 于是可以定义 $tau (phi) = sum_(k=1)^m f_k (v_k)$. 利用上一问的等式说明 $tau$ 是线性的.
  + 证明 $tau (T_(f, v)) = f(v)$ 对一切 $f in V^*$ 与 $v in V$ 成立. 再结合第二问, 说明满足这一条的线性映射只有一个.
]<ex:trace-rank-one>
