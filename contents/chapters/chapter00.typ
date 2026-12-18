#import "@preview/theorion:0.6.0": *
#import cosmos.fancy: *
#import "../../utils/symbols.typ": *
= 关系

== 集合、函数和基数的预备知识
有关内容不再赘述，请查阅笔者的 #link(
    "https://github.com/zdWang04/Real-Analysis-Note",
)[实分析笔记第三章和第八章]

== 关系

#definition[关系][
    $A, B$是集合，$A$与$B$之间的关系是$A times B$的子集，记作$relation$，称
    $
        (a, b) in relation
    $为$a$和$b$有关系，写作$a relation b$

    当考虑集合$S$和本身的关系时，简称为$S$上的关系$relation$
]

#definition[函数关系][
    函数$phi:X->Y$是一个集合$X, Y$之间的关系，写作
    $
        (x, y) in phi
    $其中$y = phi(x)$，$X$称作定义域(domain)，$Y$称作陪域(codomain)，$phi$的值域(range)定义为
    $
        phi[X] := {phi(x) : x in X}
    $
]

#example[实数加法是一个函数关系][
    $+: RR times RR ->RR$，将$(a, b) in RR times RR$映射为$(a+b) in RR$，写作
    $
        +(a, b) = a+b
    $
    于是
    $
        ((a, b), a+b) in +
    $
]

== 分拆和等价关系

#definition[分拆][
    集合$S$的分拆是$cal(P)(S)$的子集$cal(S)$，满足如下条件
    + $forall J in cal(S), J != emptyset$
    + $forall s in S, exists! J in cal(S), s in J$

    - $J in cal(S)$，$J$称作是分拆$cal(S)$的一个块(cell)
    - $s in S$，记$s$所属的块为$overline(s)$
]
#corollary[分拆中任意元素都是两两不相交的][
    令$S$的任意拆分为$cal(S)$，$forall J, K in cal(S), J != K, J inter K = emptyset$
]
#proof[
    假设存在$J, K in cal(S)$，使得$J inter K != emptyset$，那么可以取元素
    $
        s_0 in J inter K => s_0 in J and s_0 in K
    $与定义中元素的唯一所属矛盾
]

#theorem[带余除法基本定理][
    任意$q in ZZ, n in ZZ^+$，存在唯一的$k in ZZ, r in {r in NN: 0 <= r < n}$，使得
    $
        q = n k + r
    $
    其中$r$被称作余数，写作
    $
        rem(q, n) = r
    $
]<thm:rem-div-fundamental-theorem>
证明参见#link(
    "https://github.com/zdWang04/Real-Analysis-Note",
)[实分析笔记第二章，第四章]

#definition[同余][
    $a, b in ZZ, n in ZZ^+$，如果存在$k in ZZ$，使得
    $
        (a-b)/n = k
    $则称$a$和$b$模$n$同余，记作
    $
        a eq.triple b (mod n)
    $
]
#corollary[相同的整数模任何正整数同余][
    $a = b => forall n in ZZ^+, a eq.triple b (mod n)$
]
#proof[
    $a = b => a - b = 0$，任取$n in ZZ^+$，总有
    $
        (a-b)/n = 0/n = 0 in ZZ
    $
]

#proposition[模$n$同余将$ZZ$分拆][
    给定$n in ZZ^+$，对任意$0 <= r < n$定义集合
    $
        C_r := {z in ZZ: rem(z, n) = r}
    $那么${C_0, C_1, ..., C_(n-1)}$是$ZZ$的一个拆分
]<prop:residue-classes-modulo-parti-ZZ>
#proof[
    由@thm:rem-div-fundamental-theorem 可知任意$z in ZZ$，对于给定的$n$，都可以唯一写为
    $
        z = n q + r
    $其中$q in ZZ, 0 <= r < n$

    + 先检查$C_r$都是非空的，当$z = r$时，总有
        $
            r = n times 0 + r
        $于是$r in C_r$，那么$C_r$总是非空的
    + 任意$z in ZZ$，都可以被分解，且余数$0 <= r < n$，根据$C_r$的定义，$z$总属于某个$C_r$
    + 接下来证明$C_r$两两不相交，假设$C_r != C_m, C_r inter C_m != emptyset$，所以
    $
        exists z in C_r inter C_m => rem(z, n) =r and rem(z, n) = m => r = m => C_r = C_m
    $矛盾，所以$C_r$两两不相交

    综上${C_0, ..., C_(n-1)}$是$ZZ$的一个分拆
]

#remark[
    @prop:residue-classes-modulo-parti-ZZ 证明了在给定的$n$下，$ZZ$有一种特殊的分拆${C_1,...,C_(n-1)}$，其中的每一个块称作*$ZZ$关于模$n$的剩余类*，$n$称作*模数*，剩余类有一种更通用的写法：
    $
          overline(0) & = C_0 \
                      & ... \
        overline(n-1) & = C_(n-1) \
    $也可以通过模数定义不同的$ZZ$的分拆，比如
    $
         ZZ slash 2ZZ & = {overline(0), overline(1)} \
         ZZ slash 3ZZ & = {overline(0), overline(1), overline(2)} \
        ZZ slash n ZZ & = {overline(0), overline(1), ..., overline(n-1)} \
    $
]

#definition[等价关系][
    称$S$上的关系$relation$是等价关系，当且仅当对于任意$x, y , z in S$，满足：
    + (自反) $x relation x$
    + (对称) $x relation y <=> y relation x$
    + (传递) $x relation y and y relation z => x relation z$
]

#definition[等价类][
    $S$是非空集合，$~$是$S$上等价关系，对于$s in S$，定义其等价类是集合
    $
        overline(s) := {x in S: x ~ s}
    $
]

#proposition[
    令$S$的分拆为$cal(S)$，定义关系$relation$为
    $
        x, y in S, x relation y <=> x, y "in same cell"
    $证明$relation$是一种等价关系
]<prop:in-same-cell-is-eq-relation>
#proof[
    + $x in overline(x)$，自反性显然
    + 如果$x relation y$，那么$x, y in C$，其中$C$是唯一确定的块，那么自然有$y relation x$，反向同理
    + 如果$x relation y$，那么唯一确定块$C$使得$x, y in C$，由于$y relation z$，那么唯一确定块$C'$，使得$y, z in C'$，如果$C' != C$，那么$y in C inter C' != emptyset$，这和分拆的定义矛盾，所以一定有$C' = C$，所以就有$x, z in C = C'$，所以$x relation z$
]
#corollary[对于任意非空集合，${(x, x): x in S}$是一个等价关系]


#lemma[
    $S$是非空集合，$~$是$S$上的等价关系，任选$x, y in S$，如果$x ~ y$，那么$overline(x) = overline(y)$
]<lem:eqrelation-to-eqset>
#proof[
    那么任选$z in overline(x)$，都有$x ~ z$，由于$x ~ y$，那么根据传递性就有$z ~ y$，于是$z in overline(y)$，所以$overline(x) subset.eq overline(y)$

    任选$z in overline(y)$，都有$z ~ y$，由于$x ~ y$，那么根据传递性就有$z ~ x$，于是$z in overline(x)$，所以$overline(y) subset.eq overline(x)$

    综上有$overline(x) = overline(y)$
]

#theorem[等价关系和分拆][
    $S$是非空集合，$~$是$S$上的等价关系，对任意$a in S$定义等价类
    $
        overline(a) := {x in S: x ~ a}
    $那么所有等价类组成$S$的一个分拆$cal(S) = {overline(a) : a in S}$
]<thm:eq-relation-parti>
#proof[
    + 先证明$cal(S)$中任意集合非空，任选$overline(a) in cal(S)$，由于$~$是等价关系，那么有$a~a$，所以$a in overline(a)$，那么$overline(a)$是非空的
    + 任取$s in S$，一定存在$overline(s)$使得$s in overline(s)$
    + 接下来证明任意两个不同的等价类无交集，假设存在$overline(a), overline(b) in cal(S)$，满足$overline(a) != overline(b) and overline(a) inter overline(b) != emptyset$，取$x in overline(a) inter overline(b)$，那么根据@lem:eqrelation-to-eqset 就有
        $
            x ~ a and x ~ b => a ~ b => overline(a) = overline(b)
        $但是$overline(a) != overline(b)$，矛盾
    综上$cal(S) = {overline(a) : a in S}$确实是$S$的一个分拆
]


集合的分拆产生了一种自然的等价关系——两个元素属于同一个块，那么它们等价。
但是并不意味着一个集合只有这一种等价关系，分拆只是导出等价关系的一个自然想法。

给定一个等价关系，可以得到一个分拆；给定一个分拆，可以得到一个等价关系，这是一体两面的；下面展示两个方向的具体过程：

- 等价到分拆@thm:eq-relation-parti
    + 从一个等价关系出发
    + 根据等价关系可以得到所有等价类
    + 所有等价类构成的集合(这一步包办了去重工作)是原集合的一个分拆
- 分拆到等价@prop:in-same-cell-is-eq-relation
    + 从一个分拆出发
    + 定义一个同属于一个块的关系
    + 这个关系是等价关系

#problem[
    $n in ZZ^+$，关系$~$定义为
    $
        ~ := {(r, s) subset.eq ZZ times ZZ: rem(r - s, n) = 0}
    $证明：
    + $~$是$ZZ$上的等价关系
    + $~$和模$n$同余是同一个关系
    + $a_1 ~ a_2 and b_1 ~ b_2 => (a_1 + b_1) ~ (a_2 + b_2)$
    + $a_1 ~ a_2 and b_1 ~ b_2 => a_1 b_1 ~ a_2 b_2$
]
#proof[
    + 如果$r ~ s$，那么存在$k in ZZ$，使得
        $
            r - s = n k
        $
        - 自反性：$r in ZZ$，$r - r = 0 = n times 0$，$0 in ZZ$，所以$r ~ r$
        - 对称性：如果$r ~ s$，那么存在$k in ZZ$，使得
            $
                r - s = n k
            $那么就有
            $
                s - r = n (-k)
            $$-k in ZZ$，所以$s ~ r$，反向同理
        - 传递性：如果$r ~ s, s ~ z$，就有$k_1, k_2 in ZZ$满足
            $
                r - s = n k_1\
                s - z = n k_2\
            $于是
            $
                r - z = n (k_1 + k_2)
            $$k_1 + k_2 in ZZ$，所以$r ~ z$
        综上$~$是一个等价关系
    + 令模$n$同余关系的集合为
        $
            relation := {(a, b) in ZZ times ZZ: rem(a, n) = rem(b, n)}
        $为了证明$~$和模$n$同余关系是一个关系，就要证明集合$relation$和$~$相等的

        任取$(a, b) in ~$，那么存在$k in ZZ$，使得
        $
            a - b = n k
        $同时由@thm:rem-div-fundamental-theorem 就有
        $
            a = q_1 n + r_1\
            b = q_2 n + r_2\
        $于是
        $
            a - b = (q_1 - q_2)n + (r_1 - r_2) = k n
        $比较系数就有$r_1 = r_2$，所以$rem(a, n) = rem(b, n)$，所以$(a, b) in relation$，所以$~ subset.eq relation$

        任取$(a, b) in relation$，那么就有
        $
            rem(a, n) = rem(b, n)
        $由@thm:rem-div-fundamental-theorem 就有
        $
            a - b = q_1 n - q_2 n = (q_1 - q_2)n = k n
        $其中$k = q_1 - q_2$，那么$k in ZZ$，于是$(a, b) in ~$，所以$relation subset.eq ~$

        综上就有$~ = relation$，所以它们是同一个关系
    + 由条件，存在$k_a, k_b in ZZ$使得
        $
            a_1 - a_2 = k_a n\
            b_1 - b_2 = k_b n\
        $于是有
        $
            (a_1 + b_1) - (a_2 + b_2) = (k_a + k_b)n
        $$k_a + k_b in ZZ$，那么$(a_1 + b_1) ~ (a_2 + b_2)$
    + 由条件，存在$k_a, k_b in ZZ$使得
        $
            a_1 - a_2 = k_a n\
            b_1 - b_2 = k_b n\
        $于是有
        $
            a_1 = a_2 + k_a n\
            b_1 = b_2 + k_b n\
        $所以
        $
            a_1 b_1 = a_2 b_2 + a_2 k_b n + b_2 k_a n + k_a k_b n^2
        $最终有
        $
            a_1 b_1 - a_2 b_2 = (a_2 k_b + b_2 k_a + k_a k_b n) n = k n
        $其中$k = (a_2 k_b + b_2 k_a + k_a k_b n), k in ZZ$，所以$(a_1 b_1) ~ (a_2 b_2)$
]

#problem[
    $RR times RR$上的关系$relation$定义为
    $
        (x_1, y_1) relation (x_2, y_2) => x_1^2 + y_1^2 = x_2^2 + y_2^2
    $证明$relation$是一个等价关系
]
#proof[
    + 自反性：对于$(x_1,y_1)$总有$x_1^2 + y_1^2 = x_1^2 + y_1^2$，所以自反性成立
    + 对称性：对于$(x_1, y_1) relation (x_2, y_2)$有
        $
            x_1^2 + y_1^2 = x_2^2 + y_2^2 => x_2^2 + y_2^2 = x_1^2 + y_1^2 => (x_2, y_2) relation (x_1, y_1)
        $反向同理
    + 传递性：对于$(x_1, y_1) relation (x_2, y_2), (x_2, y_2) relation (x_3, y_3)$有
        $
            x_1^2 + y_1^2 = x_2^2 + y_2^2\
            x_2^2 + y_2^2 = x_3^2 + y_3^2\
        $于是有
        $
            x_1^2 + y_1^2 = x_3^2 + y_3^2
        $所以$(x_1, y_1) relation (x_3, y_3)$

    综上$relation$是等价关系
]


















#pagebreak()
