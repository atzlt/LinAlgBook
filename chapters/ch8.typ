#import "../prelude.typ": *
#show: show-ref

= \* 张量积 <sec:tensor>

双线性映射有两个输入, 固定其中一个, 对另一个才是线性的. 这让它在很多地方不好用: 关于线性映射的定理, 到这里一条也用不上. 能不能把两个输入合成一个, 造出一个新空间, 使 $U times V$ 上的双线性映射恰好成为这个新空间到 $W$ 的线性映射? 张量积给出的就是这样一个空间.

== 张量积 <sec:tensor-product>

=== 双线性映射的线性化

设 $U$, $V$, $W$ 是线性空间. 记 $Bil(U times V; W)$ 为所有双线性映射 $U times V -> W$ 的集合, 它在逐点加法和数乘下是线性空间. 我们想找一个空间 $U times.o V$, 使得
$
  Bil(U times V; W) tilde.equiv "Hom"(U times.o V, W)
$
对每个 $W$ 都成立. 换句话说, 双线性映射应当与某个空间上的线性映射一一对应.

#definition[张量积的万有性质][
  设 $U$, $V$ 是线性空间. 一个*张量积*由线性空间 $U times.o V$ 与双线性映射
  $
    times.o: U times V -> U times.o V, space (u, v) |-> u times.o v
  $
  组成, 使得对任意线性空间 $W$ 与任意双线性映射 $f: U times V -> W$, 存在唯一的线性映射 $tilde(f): U times.o V -> W$, 满足
  $
    f = tilde(f) compose times.o.
  $
]

$U times.o V$ 中形如 $u times.o v$ 的元素称为*纯张量*; 一般来说, $U times.o V$ 的元素是若干个纯张量之和.

#proposition[
  设 $(T, times.o)$ 与 $(T', times.o')$ 都满足张量积的万有性质. 则存在唯一的同构 $Phi: T -> T'$ 使
  $
    times.o' = Phi compose times.o.
  $
]<prop:tensor-unique>

#proof[
  对 $(T, times.o)$ 用万有性质, 取 $W = T'$ 与双线性映射 $times.o'$, 得到唯一线性映射 $Phi: T -> T'$ 使 $times.o' = Phi compose times.o$.

  对 $(T', times.o')$ 用同样的论证, 得到唯一线性映射 $Psi: T' -> T$ 使 $times.o = Psi compose times.o'$. 于是
  $
    times.o = Psi compose Phi compose times.o.
  $
  而恒等映射 $id_T$ 也满足 $times.o = id_T compose times.o$, 由万有性质中的唯一性, $Psi compose Phi = id_T$. 同理 $Phi compose Psi = id_(T')$. 所以 $Phi$ 是同构.
]

=== 张量积的构造

万有性质把张量积刻画到了同构的程度, 但没有说明它存在. 这一小节我们给出张量积的显式构造.

取 $U$ 的基 $u_1, ..., u_m$ 与 $V$ 的基 $v_1, ..., v_n$. 取 $m n$ 个形式符号 $u_i times.o v_j$, 以它们为基张成一个 $m n$ 维空间, 记作 $U times.o V$. 再定义
$
  (sum_i a_i u_i) times.o (sum_j b_j v_j) = sum_(i, j) a_i b_j (u_i times.o v_j).
$
右边对每个变元都是线性的, 所以得到双线性映射 $times.o: U times V -> U times.o V$.

#proposition[
  这样构造的 $(U times.o V, times.o)$ 满足张量积的万有性质.
]<prop:tensor-construction>

#proof[
  设 $f: U times V -> W$ 是双线性的. 在基上定义
  $
    tilde(f)(u_i times.o v_j) = f(u_i, v_j),
  $
  再线性延拓到整个 $U times.o V$. 由 $f$ 的双线性,
  $
    tilde(f)(u times.o v) = tilde(f)(sum_(i, j) a_i b_j u_i times.o v_j) = sum_(i, j) a_i b_j f(u_i, v_j) = f(u, v).
  $
  所以 $f = tilde(f) compose times.o$. 另一方面, 线性映射由它在基上的值决定, 所以满足这个等式的 $tilde(f)$ 只有一个.
]

#corollary[
  $dim(U times.o V) = dim U dot dim V$.
]<cor:tensor-dim>

由上一节的唯一性, 任何两个满足万有性质的张量积都同构, 所以这个构造不依赖基的选取; 维数也只依赖 $U$ 与 $V$.

#example[
  @sec:bilinear-form[]提到, $U times V$ 上的双线性型 (即 $Bil(U times V, RR)$) 和 $U -> V^*$ 的线性映射一一对应. 张量积又把 $U times V$ 上的双线性型对应到 $U times.o V -> RR$ 的映射. 这两种说法说明存在线性同构
  $
    Hom(U times.o V, RR) tilde.equiv Hom(U,V^*).
  $
  事实上, 将 $V^*$ 写成 $Hom(V,RR)$, 这个同构将 $RR$ 换成其它空间也成立:
  $
    Hom(U times.o V, W) tilde.equiv Hom(U,Hom(V,W)).
  $
  _证明._ 把两个方向的对应写出来. 给定 $g: U times.o V -> W$, 令
  $
    Phi(g): u |-> (v |-> g(u times.o v)).
  $
  固定 $u$ 时, $v |-> u times.o v$ 与 $g$ 都线性, 所以括号里的映射属于 $Hom(V, W)$; 固定 $v$ 时, $u |-> g(u times.o v)$ 线性, 所以 $Phi(g)$ 是线性的.

  反过来, 给定 $h: U -> Hom(V, W)$. 映射 $(u, v) |-> h(u)(v)$ 双线性: 对 $u$ 线性来自 $h$ 与求值, 对 $v$ 线性来自 $h(u)$ 自身的线性. 由张量积的万有性质, 它给出线性映射
  $
    Psi(h): U times.o V -> W, space Psi(h)(u times.o v) = h(u)(v).
  $

  两者互逆. 对 $g$,
  $
    Psi(Phi(g))(u times.o v) = Phi(g)(u)(v) = g(u times.o v),
  $
  而纯张量张成整个 $U times.o V$, 所以 $Psi(Phi(g)) = g$. 对 $h$,
  $
    Phi(Psi(h))(u)(v) = Psi(h)(u times.o v) = h(u)(v),
  $
  两个线性映射在每个 $v$ 上取值相同, 所以 $Phi(Psi(h)) = h$. 两个方向都按逐点运算定义, 因而保持加法与数乘, 这就是所要的线性同构.
  用范畴论的语言, 这一对应关系也被叫做: _张量积是 $Hom$ 的左伴随_.
]<eg:tensor-hom>

这个同构由显式公式给出, 公式里没有出现基; 用基只是验证它确实是同构. 所以两个空间之间的对应与基的选取无关.

=== 多个因子的张量积

在同构的意义下, 张量积还满足结合律与交换律:
$
  U times.o (V times.o W) tilde.equiv (U times.o V) times.o W, space U times.o V tilde.equiv V times.o U.
$
两侧的维数相同, 万有性质也可以互相转换, 所以同构存在. 具体验证留作习题.

有了结合律, 就可以谈多个因子的张量积. 对 $U_1, ..., U_k$, 空间
$
  U_1 times.o ... times.o U_k
$
连同 $k$ 线性映射 $(u_1, ..., u_k) |-> u_1 times.o ... times.o u_k$ 满足同样的万有性质: 对任意 $W$ 与任意 $k$ 线性映射 $f: U_1 times ... times U_k -> W$, 存在唯一的线性映射 $tilde(f): U_1 times.o ... times.o U_k -> W$ 使 $f = tilde(f) compose times.o$. 加括号的方式不影响结果, 因为不同的加括号之间由结合律给出同构.

这个性质的作用是把多线性映射换成线性映射: 关于线性映射的结论, 从此都能用在多线性映射上. 取 $W = RR$, 就得到 $k$ 线性型与对偶空间 $(U_1 times.o ... times.o U_k)^*$ 的一一对应: 多线性型原来就是某个空间上的线性泛函.

若每个 $U_i$ 有基 $u_(i, 1), ..., u_(i, n_i)$, 那么纯张量 $u_(1, j_1) times.o ... times.o u_(k, j_k)$ 构成一组基, 这可以逐个因子地用构造与结合律看出. 于是
$
  dim(U_1 times.o ... times.o U_k) = dim U_1 dot dim U_2 dot ... dot dim U_k.
$
$k = 1$ 时它就是 $U_1$ 本身; 若某个因子是 $RR$, 张量积与其余因子的张量积同构, 因为乘一个实数不改变空间的结构.

=== 用张量积看迹的构造

@sec:determinant-trace[]末尾把迹定义成唯一满足 $tr T_(f, v) = f(v)$ 的线性映射, 其中 $T_(f, v)$ 是映射 $x |-> f(x) v$. 当时没有说明为什么偏偏在这类映射上指定取值, 只说答案在张量积里. 现在可以把这件事讲清楚.

线性变换与 $V times V^*$ 上的双线性型是一回事: 由@sec:bilinear-form[], 双线性型 $B$ 与线性变换 $phi$ 互相确定, 关系是
$
  B(v, f) = f(phi (v)).
$
来自 $phi$ 的双线性型记作 $B_phi$, 于是 $End(V) tilde.equiv Bil(V times V^*, RR)$. 由张量积的万有性质, $B$ 又对应 $V times.o V^*$ 上唯一的线性泛函 $tilde(B)$, 满足
$
  tilde(B)(v times.o f) = B(v, f).
$
两段对应接起来,
$
  End(V) tilde.equiv Bil(V times V^*, RR) tilde.equiv Hom(V times.o V^*, RR) = (V times.o V^*)^*,
$
$phi$ 对应的那个泛函即由 $tilde(B_phi)(v times.o f)=f(phi (v))$ 刻画.

$V times.o V^*$ 上有一个典范的双线性型, 由两次函数值相乘得到:
$
  beta (v times.o f, space w times.o g) = f(w) g(v),
$
这是 $V times.o V^*$ 上一个典范的非退化的双线性型; 由@sec:nondegenerate[], 它给出
$
  V times.o V^* tilde.equiv (V times.o V^*)^*, space w |-> beta (w, -).
$
与上面那条链接起来, 每个线性变换 $phi$ 对应 $V times.o V^*$ 中唯一一个元素, 记作 $w_phi$, 由
$
  beta (w_phi, u) = tilde(B_phi) (u), space forall u in V times.o V^*
$
刻画. 因此, $beta$ 就导出线性变换 $End(V)$ 上的非退化双线性型
$
  cvs(phi, psi) = beta (w_phi, space w_psi).
$
所以 $psi |-> cvs(-, psi)$ 是 $End(V)$ 与 $End(V)^*$ 之间的同构.

因此, 如果要给一个典范的 $End(V) -> RR$ 的映射, 只需要 $End(V)$ 中一个典范元素. 这个元素当然就是 $id$.

#definition[迹][
  设 $V$ 是有限维实线性空间, $phi: V -> V$ 是线性变换. 那么
  $
    tr phi = cvs(phi, id_V)
  $
  称为 $phi$ 的*迹*.
]

这回答了开头提出的问题. $T_(f, v)$ 把 $x$ 送到 $f(x) v$, 所以
$
  B_(T_(f, v)) (w, g) = g(f(w) v) = f(w) g(v) = beta (v times.o f, space w times.o g),
$
按 $w_phi$ 的刻画, $w_(T_(f, v))$ 就是纯张量 $v times.o f$. 因此, 将线性变换写成 $T_(f,v)$ 之和, 实际上就是把 $V times.o V^*$ 中的元素写成纯张量之和!

#exercise-section

#exercise[
  验证张量积中的映射 $times.o$ 是双线性的, 并利用双线性证明: 对任意 $u in U$, $u times.o 0 = 0$; 对任意 $v in V$, $0 times.o v = 0$.
]

#exercise[
  设 $T$ 与 $T'$ 都满足张量积的万有性质. 证明满足 $times.o' = Phi compose times.o$ 的同构 $Phi$ 只有一个.
]

#exercise[
  证明 $u_i times.o v_j$ ($i = 1, ..., m$, $j = 1, ..., n$) 构成 $U times.o V$ 的一组基.
]

#exercise[
  由二元张量积的万有性质出发, 说明 $U times.o V times.o W$ 满足 $3$-线性映射的万有性质; 由此说明两种加括号给出的空间同构. 可以说明 $k$ 元张量积满足 $k$-线性映射的万有性质, 不过证明方法是一样的.
]

#exercise[
  证明 $U times.o V tilde.equiv V times.o U$, 并写出同构在纯张量上的作用.
]

#exercise[
  证明此处定义的迹和上一章定义的迹确实是相等的.
]

== \* 张量代数 <sec:tensor-algebra>

=== 代数与分次代数简介

#definition[
  设 $A$ 是实线性空间. 若 $A$ 上有一个双线性映射 $A times A -> A$, 记作 $(x, y) |-> x y$, 则称 $A$ 连同这个乘法为一个*代数*. 若乘法满足结合律 $(x y) z = x (y z)$, 称它为*结合代数*; 若存在 $1 in A$ 使 $1 x = x 1 = x$ 对一切 $x$ 成立, 称它是*含幺*的.
]

双线性意味着乘法可以按分量展开, 于是固定一个因子时, 另一个因子可以随意相加与数乘. 矩阵在乘法下是含幺结合代数, $"Hom"(V, V)$ 也是. 所有多项式在多项式乘法构成一个代数.

#definition[
  设 $A$ 是代数, 且有直和分解
  $
    A = plus.o.big_(k >= 0) A^k.
  $
  若对一切 $p$, $q$ 都有 $A^p A^q subset.eq A^(p + q)$, 其中 $A^p A^q$ 指所有乘积 $x y$ ($x in A^p$, $y in A^q$) 张成的子空间, 则称 $A$ 为*分次代数*, $A^k$ 称为它的 $k$ 次部分.
]

多项式代数 $RR[x]$ 是分次代数: 取 $A^k$ 为 $x^k$ 张成的一维子空间, 则两个单项式的乘积的次数是次数之和, 所以 $A^p A^q subset.eq A^(p + q)$.

=== 张量代数

对 $V$ 反复做张量积, 得到 $V times.o V$, $V times.o V times.o V$, 等等. 前者的元素是两个向量的张量, 后者是三个向量的张量. 把它们堆在一起, 就得到一个分次代数.

#definition[
  设 $V$ 是线性空间. 记 $V^(times.o 0) = RR$, $V^(times.o k) = underbrace(V times.o ... times.o V, k)$. *张量代数*定义为分次代数
  $
    T(V) = plus.o.big_(k >= 0) V^(times.o k).
  $
  对 $x in V^(times.o p)$ 与 $y in V^(times.o q)$, 定义 $x dot y = x times.o y in V^(times.o (p + q))$, 再双线性地延拓到整个 $T(V)$.
]

$T(V)$ 里的元素是有限个张量的和. 乘法满足结合律, 因为张量积本身满足结合律. 单位元是 $1 in V^(times.o 0) = RR$. 而且
$
  V^(times.o p) dot V^(times.o q) subset.eq V^(times.o (p + q)),
$
所以 $T(V)$ 是分次代数, 分量 $V^(times.o k)$ 就是它的 $k$ 次部分. $0$ 次部分是 $RR$, 一次部分就是 $V$ 本身.

#example[
  取 $dim V = 1$, 基为 $v$. 这时 $V^(times.o k)$ 是 1 维的, 由 $v times.o ... times.o v$ 张成, 于是 $T(V)$ 与 $RR[x]$ 同构: 后者把 $x^k$ 对应到这个 $k$ 重张量. 这个同构保持乘法, 因为 $x^p x^q = x^(p + q)$, 两边对应同一个张量.
]

张量代数是"最自由"的结合代数: 除了要求的结合律, 它没有别的乘法关系.

#proposition[
  设 $A$ 是含幺结合代数, $phi: V -> A$ 是线性映射. 则存在唯一的代数同态 $tilde(phi): T(V) -> A$, 使 $tilde(phi)$ 在 $V = V^(times.o 1)$ 上与 $phi$ 一致.
]<prop:tensor-algebra-universal>

#proof[
  在 $V^(times.o k)$ 上令
  $
    tilde(phi)(v_1 times.o ... times.o v_k) = phi(v_1) ... phi(v_k),
  $
  再线性延拓. 由张量积的万有性质, 这与 $k$ 线性映射 $V^k -> A$ 一一对应. 结合律保证它与乘法相容, 而 $1$ 被送到 $A$ 的单位元. 唯一性来自张量积与线性延拓的唯一性.
]

=== 对称代数与外代数

张量代数里, $u times.o v$ 与 $v times.o u$ 一般是不同的元素. 若强行让它们相等, 或者让它们相反, 就得到两个重要的商代数.

#definition[
  设 $A$ 是结合代数, $I$ 是 $A$ 的子空间. 若对 $x in I$ 与任意 $a in A$ 都有 $a x in I$ 与 $x a in I$, 则称 $I$ 是 $A$ 的*双侧理想*.
]

在商空间 $A quo I$ 上定义乘法 $[x][y] = [x y]$. 它不依赖代表元的选取: 若 $x' - x in I$ 与 $y' - y in I$, 则
$
  x' y' - x y = (x' - x) y' + x (y' - y) in I,
$
两项分别属于 $I$. 所以 $A quo I$ 是代数, 称为 $A$ 的*商代数*. 这个构造和商空间是平行的.

#definition[
  设 $V$ 是线性空间. 记 $I$ 为 $T(V)$ 中由所有 $u times.o v - v times.o u$ ($u, v in V$) 生成的理想: 它由这些元素以及它们与 $T(V)$ 中任意元素的乘积张成. 任意多个双侧理想的交仍是双侧理想, 所以最小的双侧理想存在. 商代数 $"Sym"(V) = T(V) quo I$ 称为 $V$ 的*对称代数*. 同样地, 取由所有 $v times.o v$ ($v in V$) 生成的双侧理想 $J$, 商代数 $Lambda(V) = T(V) quo J$ 称为 $V$ 的*外代数*.
]

商去 $I$ 后, $u times.o v$ 与 $v times.o u$ 相等; 商去 $J$ 后, $v times.o v = 0$, 再由双线性性得到 $u times.o v = -v times.o u$. 两种情形正好对应双线性型的对称与反对称.

对称与反对称也可以说成型. 称 $k$ 线性映射 $f: V^k -> W$ *完全对称*, 若交换任意两个变元不改变 $f$ 的值; 称它*完全反对称*, 若交换任意两个变元使 $f$ 变号. 取 $W = RR$, 后一种就是@sec:determinant-trace[]中的完全反对称 $k$ 线性型.

#proposition[
  设 $W$ 是线性空间. 完全对称 $k$ 线性映射 $V^k -> W$ 与线性映射 $"Sym"^k (V) -> W$ 一一对应; 完全反对称 $k$ 线性映射 $V^k -> W$ 与线性映射 $Lambda^k (V) -> W$ 一一对应.
]<prop:sym-exterior-universal>

#proof[
  先看反对称的情形. 给出 $Lambda^k (V) -> W$ 的线性映射, 把它与 $k$ 线性映射 $(x_1, ..., x_k) |-> x_1 times.o ... times.o x_k$ 复合, 就得到 $V^k$ 上的一个完全反对称 $k$ 线性映射: 交换两个变元时, 它们在 $Lambda^k (V)$ 里的乘积变号.

  反方向, 设 $f: V^k -> W$ 完全反对称. 由张量积的万有性质, $f$ 对应 $V^(times.o k)$ 上的线性映射 $tilde(f)$. 两个变元相同时 $f$ 的值为零: 交换这两个相同的变元, 值既应当不变, 又应当变号, 只能为零. 而
  $
    x times.o y + y times.o x = (x + y) times.o (x + y) - x times.o x - y times.o y,
  $
  这类和在 $tilde(f)$ 下的像是 $f$ 在一对交换变元上的两项之和, 由完全反对称性为零. 所以 $tilde(f)$ 在生成 $J$ 的那些元素及其与任意元素的乘积上为零, 因而下降为 $Lambda^k (V)$ 上的线性映射.

  两个方向互为逆, 所以是一一对应. 对称的情形把 $J$ 换成 $I$、把"变号"换成"不变"即可.
]

#corollary[
  设 $dim V = n$. 则
  $
    dim "Sym"^k (V) = binom(n + k - 1, k), space dim Lambda^k (V) = binom(n, k).
  $
]<cor:sym-exterior-dim>

#proof[
  取 $W = RR$. 由@prop:sym-exterior-universal, $Lambda^k (V)$ 的维数等于完全反对称 $k$ 线性型空间的维数, 后者由@prop:alternating-dim 是 $binom(n, k)$.

  对对称的情形, 完全对称 $k$ 线性型由它在 $i_1 <= ... <= i_k$ 的基向量组 $(e_(i_1), ..., e_(i_k))$ 上的值决定, 因为交换变元不改变取值; 而这些值可以任意指定, 其余的组合再按交换补全. 这样的下标组个数是把 $k$ 个不可区分的球放进 $n$ 个盒子的方法数, 即 $binom(n + k - 1, k)$. 所以对称部分的维数也是这个数.
]

$dim V = n$ 时 $Lambda^n (V)$ 是 1 维的, 而 $Lambda^k (V)$ 在 $k > n$ 时是零空间. 这就是行列式只能有 $n$ 个变元的原因, 也给了行列式一个新的说法.

对线性变换 $phi: V -> V$, 映射 $(x_1, ..., x_n) |-> phi (x_1) times.o ... times.o phi (x_n)$ 完全反对称 $n$ 线性, 由@prop:sym-exterior-universal 对应 $Lambda^n (V)$ 到自身的一个线性映射, 记作 $Lambda^n phi$:
$
  Lambda^n phi (x_1 times.o ... times.o x_n) = phi (x_1) times.o ... times.o phi (x_n).
$
$Lambda^n (V)$ 是 1 维的, 它到自身的线性映射只能是乘一个常数.

#proposition[
  设 $dim V = n$, $phi: V -> V$ 是线性变换. 则 $Lambda^n phi$ 是乘 $det phi$ 的映射. 等价地, 对 $V$ 的任一组基 $e_1, ..., e_n$,
  $
    phi (e_1) times.o ... times.o phi (e_n) = (det phi) e_1 times.o ... times.o e_n.
  $
]<prop:determinant-exterior>

#proof[
  $Lambda^n (V)$ 是 1 维的, 所以 $e_1 times.o ... times.o e_n$ 是一个非零元素, 而 $Lambda^n phi$ 把它送到它的某个常数倍; 换一组基只是把这个元素换成它的非零倍数, 倍数不变. 取满足 $omega(e_1, ..., e_n) = 1$ 的完全反对称 $n$ 线性型 $omega$, 它对应 $Lambda^n (V)$ 上的一个线性泛函, 这个泛函在非零元素上不为零, 因为 $omega$ 不是零型. 对等式两边作用这个泛函: 左边是 $omega(phi (e_1), ..., phi (e_n)) = det phi$, 右边是常数乘 $omega(e_1, ..., e_n) = $ 常数. 所以那个常数就是 $det phi$.
]

行列式因此可以读成 $phi$ 在 1 维空间 $Lambda^n (V)$ 上诱导的伸缩: $Lambda^n (V)$ 中一个非零元素可以看成体积的度量, 它既是单位体积, 也指定了定向; $phi$ 把这个度量乘上 $det phi$, 绝对值是体积的倍数, 符号说明定向有没有翻转.

乘性也随之变得一目了然: $Lambda^n (psi compose phi) = Lambda^n psi compose Lambda^n phi$, 而 1 维空间上的两个数乘复合起来, 乘数相乘, 所以 $det(psi compose phi) = det psi dot det phi$.
