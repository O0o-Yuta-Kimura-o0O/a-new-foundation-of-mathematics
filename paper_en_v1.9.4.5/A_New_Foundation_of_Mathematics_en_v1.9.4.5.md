# A New Foundation of Mathematics

**The f-Generative System / Numbers and Operations through Recursive Construction and Finite Computation Traces**

Yuta Kimura

December 2026 (English paper edition v1.9.4.5, verifier v1.9.4.5)

### Abstract

We present the f-generative system, which constructs numbers by finite syntax trees and recursive procedures and verifies equality of representations and laws of operations. For trees written with the symbol `f` and parentheses, each type specifies the admissible representations and the computation by which two representations are judged equal. The internal constructions presuppose neither ZFC nor the axiom of choice.

We read the step sizes $t_n=1/(n+1)$ and $u_n=10^{-n}$ at the same index. For a bivariate rational expression $R$ giving the response $R(t_n,u_n)$, the map $\varphi_{t,u}$ assigns the value $R(\varepsilon,\eta)$. From two valid fraction representations we compute a stage from which both responses are defined and the equality and order tests agree with those in the field. Taking eventual agreement as equality, this map gives an isomorphism onto the ordered field $\mathbb Q(\varepsilon,\eta)$. For each fixed natural number $k$, the positive element $\eta$ is smaller than $\varepsilon^k$. Decimal truncations formed by repeating $9$ and $3$ for $n$ places have images $1-\eta$ and $(1-\eta)/3$, respectively. Both the factor of three and the ratio of the remainder to $\varepsilon$ can be computed in the same field.

Over this field we construct finite-dimensional vectors, matrices, determinants, inverses, and rank. For any rectangular matrix with fixed fraction representations of its entries, we compute the least stage from which substitution is always defined in every entry and the rank of the resulting rational matrix always agrees with the rank over the field. Taking standard parts entrywise for a matrix of finite entries cannot increase rank. It can lower rank even when substitution preserves rank at every stage.

The construction proceeds from natural numbers to rational numbers, finite rational expressions, a quadratic extension, complex numbers, and quaternions. We also treat certified approximation, formal calculus, and computation traces. This paper includes 1,006 Stage 1 definitions. Companion Paper II [2] includes 4,936 Stage 2 theorem declarations and proofs. None of the 4,526 core declarations depends on assumptions introduced with `assume`. Of the 410 declarations in conditional modules, 398 use such assumptions.

**Keywords**  Foundations of mathematics, f-generative system, constructive mathematics, untyped λ-calculus, ordered fields and infinitesimals, rational expressions and generation records, matrix rank, standard part, certified interval arithmetic, LCF-style theorem proving, machine verification

**MSC 2020**  03F60, 03B40, 12J15, 26E35, 68V20

## 1. Understanding Numbers by Making Them

### 1.1 Writing numbers with f alone

The **f-generative system** specifies separately the finite trees that represent numbers and the rules for deciding whether two trees represent the same number. We begin with three forms of tree.

```text
f()        base (no children)
f(t)       one construction step (one child)
f(st)      pair (two children)
```

Here `s` and `t` are strings already constructed. We combine the three forms only finitely many times. Write `f()` for the natural number zero. Each time we enclose the expression just written in the parentheses of a fresh `f()`, the number increases by one.

```text
0 = f()
1 = f(f())
2 = f(f(f()))
```

The pair `f(st)` bundles several pieces of information in one tree. With `f()` for the positive sign and `f(f())` for the negative sign, we write the integer $+2$ as `f(f()f(f(f())))` and $-1$ as `f(f(f())f(f()))`. The rational number $1/2$ has numerator $1$ and denominator $2$, giving the pair `f(f(f()f(f()))f(f()f(f(f()))))`. Companion Paper I [1] (A_New_Foundation_of_Mathematics_f_en_v1.9.4.5) collects concrete examples of strings in fully expanded form U, from natural numbers to quaternions, programs, proof nodes, and computation traces.

The same `f()` represents both the natural number zero and the positive sign. We therefore specify an outer type to interpret a tree. For each type we state the permitted representations, equality, and operations.

### 1.2 Finite construction and two-stage machine verification

The first principle is **finite construction**. We store an infinite decimal as a finite rule (a generation record or a generating label), without supposing we have finished writing infinitely many digits. Before computing, we fix a type by specifying the admissible representations, their equality, and their operations.

The second principle is **two-stage machine verification**. To check that one plus one is two, we can compute directly from the definitions. This is Stage 1. How can we check that for all natural numbers $a,b$ we have $a+b=b+a$? Even if the computation works for several pairs, others remain untested. At Stage 2 we write down what each step of an induction must establish and check the proof. Both stages use the same definition of addition.

These two principles come together in the **unity of construction and evidence**. Numbers, programs, propositions, and proofs can all be written as finite trees of the same symbol `f` and parentheses. To claim, for instance, that from some stage onward the error stays below a specified bound, we construct a function `GN` returning such a stage and prove that the returned value meets the condition. The function `MdKk` of Section 20 also computes a witness in this way.

### 1.3 Five questions for each new type

We need no universal set of numbers at the outset. Whenever a new operation or equation calls for another type, we introduce it by giving the following five items.

1. **Representation.** Which finite trees are valid data of this type? These are the formation conditions.
2. **Equality.** Which representations stand for the same value? Where we have a finite decision procedure we give it. Where we assume none, as for general descriptions of cuts, we state conditions that establish equality.
3. **Operations.** Which recursive rules compute sums, differences, products, quotients, and comparisons?
4. **Links to earlier types.** Which operations and order relations does the embedding of the previous type preserve?
5. **Evidence.** How do we prove the laws of the operations, such as associativity, commutativity, and distributivity, and show that the computations terminate?

| Problem | Type introduced | Section |
|---|---|---|
| Counting iterations, adding, and multiplying | Natural numbers $\mathsf{N}$ | 7 |
| Solving $x+a=b$ and subtracting | Integers $\mathsf{Z}$ | 8 |
| Dividing by a nonzero element | Rational numbers $\mathsf{Q}$ | 9 |
| Recording differences and ratios at the same stage | Linear expressions $\mathsf{L}_{\mathsf Q}$ with rational coefficients | 10–11 |
| Arithmetic and order with infinitesimals | Numbers given by finite rational expressions $\mathsf{F}_\varepsilon$ | 12 |
| Solving $x^2=2$, adjoining an imaginary unit, and composing rotations that do not commute | The extension $\mathsf{T}$, complex numbers $\mathsf{C}_\varepsilon$, and quaternions $\mathsf{H}_\varepsilon$ | 13–14 |
| Certified rational intervals at a requested precision | Interval-generating labels | 15–18 |
| Arithmetic with a sequence advancing term by term and a decimal growing digit by digit | Ordered field $\mathsf{F}_{\varepsilon,\eta}$ with two infinitesimals | 19 |
| Specifying a unique gap in the rationals | Descriptions of rational cuts $\mathsf{Cut}_{\mathsf{Q}}$ | 20, 22 |

### 1.4 Step size and coefficient

Let $A_n=1/(n+1)$ and $B_n=2/(n+1)$. Comparing at the same stage gives $B_n=2A_n$, while reindexing gives $B_{2n+1}=A_n$. To distinguish the identities, choose $A_n$ as the step size. For the response $q+bA_n$ given by the record $G(q,b)$, set $\varphi(G(q,b))=q+b\varepsilon$. Replacing $n$ by $2n+1$ amounts to replacing $\varepsilon$ by $\varepsilon/2$. Section 12 extends this assignment to rational expressions in the same step size.

What about $1/10$? We reach $1/10$ both by increasing the denominator by one at each step and by moving the decimal point one place to the left at each step. To reach $1/100$ next takes another ninety steps by the first method and just one by the second. In Section 19 we will divide the two numbers while retaining this difference in the way they progress.

### 1.5 A guide to the terminology

Three parameters must be kept distinct throughout this paper.
- **Iteration count $n$** (a natural number) gives the number of steps to run the generating procedure.
- **Linear coefficient $b$** (a rational number) tells us, in $q+b\varepsilon$, what multiple of the step size to add to $q$. For an integer coefficient we also write $k$.
- **Requested precision $p$** (a natural number) asks an interval-generating label for an interval of width at most $2^{-p}$.

A generation record gives a rule for computing a response. A linear expression has a constant term and a linear coefficient. Once we specify the step size, the linear expression lets us recover the response at stage $n$. The precision $p$ is a separate input that determines how far to carry the computation.

### 1.6 Organization of the papers and their verification modules

The main paper and the separate Companion Papers I [1] and II [2] divide the material into the following three parts. All three papers in PDF and Markdown  https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/paper_en_v1.9.4.5

| Paper (file identifier) | Scope and purpose |
|---|---|
| **Main paper** (`A_New_Foundation_of_Mathematics_en_v1.9.4.5`, this paper) | Constructions and proofs in Sections 1–36, **all 29 Stage 1 modules with 1,006 definitions** printed in the corresponding sections, interpreter and verifier specification (Sections 23.5–23.10 and 24.9), theorem guide (Appendix A), and notation and glossary (Appendix B) |
| **Companion Paper I [1]** (`A_New_Foundation_of_Mathematics_f_en_v1.9.4.5`) | Encoding specification for fully expanded form U and the reversible conversion $E:P\to U$. Sample syntax trees from natural numbers to quaternions, $\mathsf{T}$, $\lambda$-terms, propositions, proof nodes, traces, and matrices (307 blocks in fully expanded form and 26 character counts) |
| **Companion Paper II [2]** (`A_New_Foundation_of_Mathematics_proofs_en_v1.9.4.5`) | Proof language specification for the ten-rule Stage 2 LCF kernel and complete **Stage 2 verification scripts for all 55 modules and 4,936 theorems** (4,526 core and 410 in conditional modules) |

Sections 1–6 give the rules for syntax, computation, equality, and inference. Sections 7–14 construct the numbers from natural numbers to generated quaternions. Sections 10, 11, and 25 define the map from records to expressions and examine its relation to addition. Sections 15–18 treat certified error bounds and difference quotients with infinitesimals. Sections 19–22 cover repeating decimals, a common ordered field for two step sizes, the Menger sponge, a comparison with the surreal numbers, and a rational cut for π.

Sections 23–28 cover computation traces, proof checking, connections to other computational models and proof assistants, and a procedure for checking the meaning of a proved formula. Sections 29–32 compare the system with the usual theory of real numbers, discuss the consequences of dispensing with choice, and identify limitations and open questions. Sections 33–35 develop linear algebra. Section 36 discusses related work.

Definitions in the text and the corresponding proofs carry identifiers such as `S1.ChXX` and `B.ChXX`. Appendix A distinguishes which parts of each claim were checked by machine and which rest on proofs in words or external comparisons.

## 2. What We Assume and What We Leave Open

This section sets out the assumptions we will use and those we will do without. The same conventions apply throughout.

### 2.1 Four starting conventions

The paper rests on just four conventions.

1. **Finite syntax trees.** We can form strings by combining `f()`, `f(t)`, and `f(st)` finitely many times, recover the tree structure from matching parentheses, and distinguish cases by that structure.
2. **Deterministic computation rules.** We can unfold named λ-definitions (the δ-rule) and reduce function applications (the β-rule) one step at a time.
3. **Equational reasoning with variables.** We can transform equations using reflexivity, symmetry, transitivity, congruence, and substitution for variables.
4. **Structural induction.** Suppose a property holds in the base case and continues to hold when the construction rules are applied to trees with that property. Then it holds for every finite tree built by those rules.

### 2.2 What we do without

The internal construction uses none of the following concepts or axioms as premises. We discuss the relevant theories only for comparison with mathematics outside the system, in Section 21, Section 22.3, Sections 29–32, and Section 36.
- The axioms of ZFC set theory, in particular infinity, power set, and choice.
- The real line $\mathbb{R}$ as a completed infinite set, together with its completeness (the least upper bound property).
- The general law of excluded middle $P \lor \neg P$ and double negation elimination $\neg\neg P \Rightarrow P$ in the absence of a decision procedure.
- An internal proof of the system’s own consistency. In view of Gödel’s incompleteness theorems, we do not undertake such a proof.

### 2.3 How to read the language of logic

We assume no separate axiom system for propositional or predicate logic. The logical expressions in our theorems are **abbreviations** grounded in the four conventions of Section 2.1.

| Expression in the text | Precise meaning in machine verification |
|---|---|
| For every $x\in A$, $t(x)=u(x)$ | An equational theorem for an arbitrary variable `x` satisfying the inductive relation `A x` |
| $P \Rightarrow Q$ | A rule deriving the conclusion `Q` under the premise `P`, which expresses an equation or a relation |
| $P \land Q$ | Prove the two equations separately. When using test values, show that their sum is $0$ (Section 2.4). |
| Decidable $P \lor Q$ | Inspect each test value to see whether it is zero or a successor and establish at least one of the alternatives. |
| $t \ne u$ (negation) | Derive a clash of constructors `N1 = N0` from the premise `h : t = u`. The proof notation `absurd` uses such a clash. |
| There exists a $y$ such that $P(x,y)$ | From the input $x$, compute a witness $y=w(x)$ by defining a Stage 1 function `w`, then prove $P(x,w(x))$ at Stage 2. |

### 2.4 Decidable properties and the representation of truth values

In the pure λ-calculus of Stage 1, we represent natural numbers as data using Scott encoding. The base case `N0` selects its first argument. The successor `S a` passes its predecessor `a` to the second argument.

$$
\mathtt{N0} = \lambda k_0.\lambda k_1.\,k_0,\qquad
\mathtt{S} = \lambda a.\lambda k_0.\lambda k_1.\,k_1\,a.
$$

Unless otherwise stated, **computable predicates such as equality and order tests return `N0` when true and `N1` (or `S k`) when false**. This convention has several advantages.
- The conjunction (and) of $c_1=0$ and $c_2=0$ can be expressed by addition of natural numbers, $\mathtt{NAdd}\;c_1\;c_2 = \mathtt{N0}$.
- The disjunction (or) of $c_1=0$ and $c_2=0$ can be expressed by multiplication of natural numbers, $\mathtt{NMul}\;c_1\;c_2 = \mathtt{N0}$.
- The conditional $\mathtt{If}\;c\;a\;b$ inspects $c$. On $\mathtt{N0}$ it returns $a$ immediately, and on $\mathtt{S}\;k$ it returns $b$.

A property is **decidable** if a procedure halts on every input and returns `N0` when the property holds and `S k` otherwise. For a decidable property, `cases` lets us split the proof into the `N0` branch and the `S k` branch. This is a structural decomposition of a finite tree and requires no axiom of excluded middle.

### 2.5 Four kinds of statements

We distinguish four kinds of statements throughout the paper.
1. **Core theorems.** The 4,526 theorems in Section 2 of Companion Paper II [2] do not depend on external assumptions introduced by `assume`. Conditions on the variables of a theorem form part of its statement.
2. **Theorems in conditional modules.** We specify abstract objects and operations with `relparam` or `param`, and state the required laws explicitly with `assume`. Of the 410 theorems in Section 3 of that paper, 398 depend on at least one `assume`. The remaining 12 have no such dependency.
3. **Computational checks on specific finite inputs.** These are equations on closed inputs checked by `==` at Stage 1. A check of this kind by itself proves no universal theorem.
4. **External comparisons.** We compare the construction with classical analysis and the surreal numbers in Section 21, Proposition 22.4, and Section 29.

### 2.6 Stage 1 definitions for Section 2 (`S1.Ch02`)

The fixed-point combinator `Y`, the base `N0` and successor `S` for natural numbers, the conditional `If`, the constant `N1`, strict order `NLt` (returning `N0` if $a<b$ and `N1` otherwise), addition `NAdd`, multiplication `NMul`, and truncated subtraction `NSub` ($\max(a-b,0)$) are defined below. These nine definitions comprise the entire Stage 1 module `S1.Ch02`.

```text
Y = λf.(λx.f (x x)) (λx.f (x x));
N0 = λk0.λk1.k0;
S = λa.λk0.λk1.k1 a;
If = λc.λa.λb.c a (λk.b);
N1 = S N0;
NLt = Y (λq.λa.λb.b N1 (λbp.a N0 (λap.q ap bp)));
NAdd = Y (λq.λa.λb.b a (λbp.S (q a bp)));
NMul = Y (λq.λa.λb.b N0 (λbp.NAdd (q a bp) a));
NSub = Y (λq.λa.λb.b a (λbp.a N0 (λap.q ap bp)));
```

The Companion Paper II [2] gives the general behavior of the conditional for an arbitrary predicate parameter in `B.Ch02.Assm` and the basic closure properties of natural numbers and elementary lemmas on addition and multiplication in `B.Ch02`.

## 3. The Mathematical Language of This Paper

This section defines the vocabulary of algebra, order, and polynomial normalization used from Section 7 onward. It gives the foundation for automated equational reasoning (`ring`) and string notation in the Stage 1 module `S1.Ch03`.

### 3.1 Types, pairs, maps, and structural induction

A **type** consists of a collection of admissible representations together with a criterion for equality and rules for operations. Two elements $a\in A$ and $b\in B$, taken in that order, form the **pair** $(a,b)$. A procedure assigning to each input of type $A$ a single output of type $B$ is a **map** $f:A\to B$.

Our basic method of proof for finite construction trees is **structural induction**. To prove a property for every natural number $n$, say $P(n)$, it suffices to establish $P(0)$ and, for an arbitrary natural number $k$, to show $P(k)\Rightarrow P(k+1)$. More generally, assign each argument a natural number as its size, for example the number of nodes in a tree, a remainder, or a degree. If the size strictly decreases at each recursive call, the computation must halt after finitely many steps. We can prove properties by induction on that same size, using natural number induction as a form of well-founded induction.

### 3.2 Semirings, commutative rings, fields, and division rings

Consider a type $R$ with two binary operations $+$ (addition) and $\cdot$ (multiplication) and constants $0,1$. In the following definitions, $=$ denotes equality in that type.

- **Commutative semiring.** Both $(R,+,0)$ and $(R,\cdot,1)$ satisfy associativity, commutativity, and the identity law. Multiplication distributes over addition, $a(b+c)=ab+ac$, and zero is absorbing, $a\cdot 0=0$. The natural numbers $\mathsf{N}$ form a commutative semiring.
- **Commutative ring.** A commutative semiring in which every $a$ has an additive inverse $-a$ satisfying $a+(-a)=0$. The integers $\mathsf{Z}$ and the polynomials $\mathsf{M}$ form commutative rings.
- **Field (commutative field).** A commutative ring with $0\ne 1$ in which every $a\ne 0$ has a multiplicative inverse $a^{-1}$ satisfying $a\cdot a^{-1}=1$. Examples are the rationals $\mathsf{Q}$, the field $\mathsf{F}_\varepsilon$ of finite rational expressions, the extension $\mathsf{T}$, and the generated complex numbers $\mathsf{C}_\varepsilon$.
- **Division ring (skew field).** A structure satisfying all the field laws except that commutativity of multiplication, $ab=ba$, is no longer required. The generated quaternions $\mathsf{H}_\varepsilon$ of Section 14 form a noncommutative division ring.

### 3.3 Order and ordered fields

On a type $X$, a relation $<$ is a **strict total order** if it satisfies irreflexivity ($a\not< a$), transitivity ($a<b \land b<c \Rightarrow a<c$), and trichotomy (for any $a,b$, exactly one of $a<b$, $a=b$, and $b<a$ holds). We write $a\le b$ for “$a<b$ or $a=b$.”

A field $F$ equipped with a strict total order $<$ is an **ordered field** if it satisfies the following two conditions.
1. **Translation preserves order.** $a<b \Rightarrow a+c < b+c$.
2. **Positive elements are closed under multiplication.** $0<a \land 0<b \Rightarrow 0<ab$.

In an ordered field we always have $a\ne 0 \Rightarrow 0<a^2$ and in particular $0<1$.

### 3.4 Homomorphisms, representations, and normal forms

A map between two algebraic structures of the same kind that preserves the operations and identity elements is a **homomorphism**. A bijective homomorphism is an **isomorphism**. A value can have several representations, such as the fractions $1/2$ and $2/4$. A procedure that sends all equivalent representations to a single canonical representative is called **normalization**, and its output is a **normal form**. If a normalization $\operatorname{norm}$ preserves values and satisfies $x\equiv y \Longleftrightarrow \operatorname{norm}(x)=\operatorname{norm}(y)$, where equality on the right means syntactic identity, we can decide semantic equality by comparing the syntax of the normal forms.

### 3.5 Repeated division and the Euclidean algorithm

Take a natural number $a$ and a positive natural number $b$. While $a\ge b$, replace $a$ by its difference with $b$. After finitely many subtractions this gives, for the original inputs, a unique decomposition $a = qb + r$ with $0\le r < b$, quotient $q$, and remainder $r$. Repeatedly replacing $(a,b)$ by $(b,r)$ strictly decreases the second component until it reaches $0$ in finitely many steps. The first component then equals the greatest common divisor $\gcd(a,b)$. For instance, $(48,18)\to(18,12)\to(12,6)\to(6,0)$ gives $\gcd(48,18)=6$. We construct and mechanically verify Bézout coefficients using signed integers in Section 9, after introducing the integers.

### 3.6 Normalizing semiring expressions and representing strings (`S1.Ch03`)

Here is how the Stage 2 verifier checks equational steps written with `by ring`. A semiring expression is a tree with nodes for a variable `EV`, a sum `EP`, a product `ET`, zero `EZ`, and one `EO`. The normalization function `Norm` expands the tree into a lexicographically sorted list of monomials. In an environment `r`, let `RNEval` evaluate the original expression and `RNEvP` evaluate the list. We define these functions as Stage 1 λ-terms and prove $\operatorname{RNEval}(r,e)=\operatorname{RNEvP}(r,\operatorname{Norm}(e))$ at Stage 2. This is **proof by reflection**. We can now check equations obtained by distributing products over sums and rearranging terms simply by comparing the two normal forms.

Module `S1.Ch03` also defines the four symbols used in Section 4 (`Yf` = `f`, `Yo` = `(`, `Yc` = `)`, `Ym` = `,`), the constructors and concatenation operation for strings (`YN`, `YC`, `SLApp`), the tree constructors for the fully expanded form U (`Ub`, `Uf`, `Ug`), the conversion `UStr` from trees to strings, and the functions that count occurrences of `f` and opening parentheses, respectively, `SLCf` and `SLCo`. Here are all 37 definitions in the Stage 1 module `S1.Ch03` for Section 3.

```text
use S1.Ch02;
True = λx.λy.x;
False = λx.λy.y;
Nil = λn.λc.n;
Cons = λa.λx.λn.λc.c a x;
EV = λi.λv.λp.λt.λz.λo.v i;
EP = λa.λb.λv.λp.λt.λz.λo.p a b;
ET = λa.λb.λv.λp.λt.λz.λo.t a b;
EZ = λv.λp.λt.λz.λo.z;
EO = λv.λp.λt.λz.λo.o;
LeI = Y (λq.λi.λj.i True (λk.j False (λl.q k l)));
LeM = Y (λq.λm.λh.m True (λi.λx.h False (λj.λy.LeI i j (LeI j i (q x y) True) False)));
InsI = Y (λq.λi.λm.m (Cons i Nil) (λj.λx.LeI i j (Cons i m) (Cons j (q i x))));
MulM = Y (λq.λm.λh.m h (λi.λx.InsI i (q x h)));
InsP = Y (λq.λm.λp.p (Cons m Nil) (λh.λx.LeM m h (Cons m p) (Cons h (q m x))));
AddP = Y (λq.λp.λh.p h (λm.λx.InsP m (q x h)));
MulMP = Y (λq.λm.λp.p Nil (λh.λx.InsP (MulM m h) (q m x)));
MulP = Y (λq.λp.λh.p Nil (λm.λx.AddP (MulMP m h) (q x h)));
Norm = Y (λq.λe.e (λi.Cons (Cons i Nil) Nil) (λa.λb.AddP (q a) (q b)) (λa.λb.MulP (q a) (q b)) Nil (Cons Nil Nil));
RNGet = Y (λq.λr.λi.r N0 (λa.λs.i a (λk.q s k)));
RNEvM = Y (λq.λr.λm.m N1 (λi.λx.NMul (RNGet r i) (q r x)));
RNEvP = Y (λq.λr.λp.p N0 (λm.λx.NAdd (RNEvM r m) (q r x)));
RNEval = Y (λq.λr.λe.e (λi.RNGet r i) (λa.λb.NAdd (q r a) (q r b)) (λa.λb.NMul (q r a) (q r b)) N0 N1);
Yf = λk0.λk1.λk2.λk3.k0;
Yo = λk0.λk1.λk2.λk3.k1;
Yc = λk0.λk1.λk2.λk3.k2;
Ym = λk0.λk1.λk2.λk3.k3;
YN = λk0.λk1.k0;
YC = λa.λb.λk0.λk1.k1 a b;
SLApp = Y (λq.λa.λb.a b (λaa.λab.YC aa (q ab b)));
Ub = λk0.λk1.λk2.k0;
Uf = λa.λk0.λk1.λk2.k1 a;
Ug = λa.λb.λk0.λk1.λk2.k2 a b;
UStr = Y (λq.λa.a (YC Yf (YC Yo (YC Yc YN))) (λap.YC Yf (YC Yo (SLApp (q ap) (YC Yc YN)))) (λaa.λab.YC Yf (YC Yo (SLApp (q aa) (SLApp (q ab) (YC Yc YN))))));
YIsf = λa.a N1 N0 N0 N0;
YIso = λa.a N0 N1 N0 N0;
SLCf = Y (λq.λa.a N0 (λaa.λab.NAdd (YIsf aa) (q ab)));
SLCo = Y (λq.λa.a N0 (λaa.λab.NAdd (YIso aa) (q ab)));
```

(Stage 1, `S1.Ch03`. For Stage 2, see `B.Ch03` in Companion Paper II [2].)

## 4. The Syntax of f

This section gives a reversible encoding of numbers, programs, propositions, and proofs as strings using `f` alone with parentheses, and proves unique readability.

### 4.1 Unary notation for natural numbers and the intermediate notation P

For a natural number $n$ we define its syntactic representation $N(n)$ by the following recursion.

$$
N(0) := \mathtt{f()},\qquad N(n+1) := \mathtt{f(}N(n)\mathtt{)}.
$$

To make multiple arguments and tagged nodes easy to read, we first allow pairs $(s,t)$ with a comma. This gives the following grammar for the **intermediate notation P**.
- Base case  `Pb`, written `f()`
- Unary construction  `Pf(t)`, written `f(t)`
- Pair  `Pp(s, t)`, written `(s,t)`

We represent a finite list $[x_1,x_2,\ldots,x_k]$ by the right-nested pair $(x_1,(x_2,(\ldots,(x_k,\mathtt{f()})\ldots)))$ and the empty list by `f()`.

### 4.2 Tagged nodes and type-directed encoding and decoding

We can encode any finite syntax tree (a λ-term, a mathematical formula, a proposition, and so on) in the intermediate notation P. Combine a constructor number $k$ with an argument list $[a_1,\ldots,a_m]$ to form the node

$$
\operatorname{Node}(k;\,a_1,\ldots,a_m) := \bigl(N(k),\,(a_1,(\ldots,(a_m,\mathtt{f()})\ldots))\bigr)
$$

The same `f()` represents the natural number $0$, the truth value true in Section 2, or the empty list. We therefore always **specify the type** from outside when decoding.

**Proposition 4.1 (Encoding and decoding finite syntax).** For each type, specify finitely many constructors and the types of their arguments. Assign distinct natural number tags to the constructors of the same type. Suppose the encoding and decoding of atomic data satisfy $\operatorname{dec}(\operatorname{enc}(a))=a$. Then every finite syntax tree $t$ of the specified type can be encoded in P, and decoding at the same type gives $\operatorname{dec}_T(\operatorname{enc}_T(t))=t$.

**Proof.** Use structural induction on the syntax tree $t$. Atomic data are recovered by hypothesis. At a constructor node $\operatorname{Node}(k;a_1,\ldots,a_m)$ the first component $N(k)$ uniquely determines the constructor number $k$. This fixes the expected type of each argument $a_i$. By the induction hypothesis each $a_i$ decodes correctly at its own type, so the entire node is recovered. □ (Stage 1, `S1.Ch04`. For Stage 2, see `B.Ch04` and `B.Ch04.Assm` in Companion Paper II [2].)

### 4.3 The fully expanded form U and unique readability

In the intermediate notation P, replace each pair $(s,t)$ by `f(st)`, so that f also encloses pairs. Define the transformation $E:\mathrm{P}\to\mathrm{U}$ by

$$
E(\mathtt{f()}) := \mathtt{f()},\qquad
E(\mathtt{f(}t\mathtt{)}) := \mathtt{f(}E(t)\mathtt{)},\qquad
E((s,t)) := \mathtt{f(}E(s)E(t)\mathtt{)}
$$

Writing out a tree in the resulting **fully expanded form U** uses only `f` and the parentheses `(` and `)`. Increase the depth by one at each opening parenthesis and decrease it by one at each closing parenthesis. The first return to depth zero locates the closing parenthesis matching the first opening parenthesis. Apply the same procedure inside to count the immediate children of the root. Zero children give the base case, one gives the unary construction, and two give a pair.

**Proposition 4.2 (Reversible representation with one constructor symbol).** The transformation $E$ and its inverse convert trees in P to trees in U and back. Moreover, if we write a U-tree as a string using `UStr` and read from the beginning with the reader `URd`, we recover the original tree uniquely.

**Proof.** We argue by induction on the structure of a U-tree $u$. The string $\operatorname{UStr}(u)$ begins with `f(` and has equally many opening and closing parentheses. From the end of the initial `f(` until just before the final `)`, every prefix contains more opening than closing parentheses. The reader $\operatorname{URd}$ bounds the recursion depth by the number of nodes and branches on the symbol following `f(`.
1. If it is `)`, return the base case `Ub` and the remaining string.
2. If it is `f`, the induction hypothesis gives a unique reading of the first subtree $u_1$. If the next symbol is `)`, we have the unary construction $\operatorname{Uf}(u_1)$. If it is `f`, read the second subtree $u_2$ in the same way and check for the final `)` to obtain the pair $\operatorname{Ug}(u_1,u_2)$.

Thus the string determines a unique U-tree. The same structural induction shows, in the base, unary, and pair cases, that the transformation $E$ and the recovery map $D$ (`PE` and `UD` at Stage 1) are mutually inverse. □ (Stage 1, `S1.Ch04`. For Stage 2, see `B.Ch04` in Companion Paper II [2].)

### 4.4 Standard tag numbers

The table lists the standard tags used for the specimens in Companion Paper I [1] and the encodings in Sections 4, 5, and 23.

| Object | Tags and constructors |
|---|---|
| Truth values, comparisons, and results | Test values use `N(0)` for true and `N(1)` for false. Data specimens also specify a convention with $0$ for false and $1$ for true. Success is `Node(0;value)` and failure is `Node(1;reason)`. |
| λ-terms (`LEnc` / `LDec`) | `0` bound variable `LB(distance)`, `1` free variable `LV(name string)`, `2` application `LA(function, argument)`, `3` abstraction `LL(body)` |
| Propositions (Section 23) | `0` propositional variable `PV`, `1` conjunction `PAnd`, `2` disjunction `POr`, `3` implication `PImp`, `4` contradiction `PBot` |
| Type identifiers (Companion Paper I [1]) | `0..6` for $\mathsf{N},\mathsf{Z},\mathsf{Q},\mathsf{M},\mathsf{F}_\varepsilon,\mathsf{C}_\varepsilon,\mathsf{H}_\varepsilon$, `7..13` for truth values, strings, morphisms, λ-terms, propositions, proofs, and unit, `14` for lists, `15` for pairs, `23` for $\mathsf{T}$ |

### 4.5 Stage 1 definitions for Section 4 (`S1.Ch04`) and local definitions for general syntax trees

The constructors and reader for P (`Pb, Pf, Pp, PStr, PRd`), reversible encodings for lists of natural numbers and for λ-terms (`NLEnc, NLDec, LEnc, LDec`), the reader for U, and the conversions between P and U (`URd, PE, UD`) form the Stage 1 module `S1.Ch04`. All 49 definitions follow.

```text
use S1.Ch03;
N2 = S N1;
N3 = S N2;
NEq = Y (λq.λa.λb.a (b N0 (λbp.N1)) (λap.b N1 (λbp.q ap bp)));
YCd = λa.a N0 N1 N2 N3;
N4 = S N3;
SLHd = λa.a N4 (λaa.λab.YCd aa);
SLTl = λa.a YN (λaa.λab.ab);
Pb = λk0.λk1.λk2.k0;
Pf = λa.λk0.λk1.λk2.k1 a;
Pp = λa.λb.λk0.λk1.λk2.k2 a b;
PStr = Y (λq.λa.a (YC Yf (YC Yo (YC Yc YN))) (λap.YC Yf (YC Yo (SLApp (q ap) (YC Yc YN)))) (λaa.λab.YC Yo (SLApp (q aa) (YC Ym (SLApp (q ab) (YC Yc YN))))));
PSz = Y (λq.λa.a N1 (λap.S (q ap)) (λaa.λab.S (NAdd (q aa) (q ab))));
POk = λa.λb.λk0.λk1.k0 a b;
PNo = λk0.λk1.k1;
PRTr = λa.a (λaa.λab.aa) Pb;
PRRs = λa.a (λaa.λab.ab) YN;
PK3 = λa.λb.b (λba.λbb.If (NEq (SLHd bb) N2) (POk (Pp a ba) (SLTl bb)) PNo) PNo;
PK2 = λa.λb.a (λaa.λab.If (NEq (SLHd ab) N3) (PK3 aa b) PNo) PNo;
PK1 = λa.a (λaa.λab.If (NEq (SLHd ab) N2) (POk (Pf aa) (SLTl ab)) PNo) PNo;
PRd = Y (λq.λa.λb.a PNo (λap.If (NEq (SLHd b) N0) (If (NEq (SLHd (SLTl b)) N1) (If (NEq (SLHd (SLTl (SLTl b))) N2) (POk Pb (SLTl (SLTl (SLTl b)))) (PK1 (q ap (SLTl (SLTl b))))) PNo) (If (NEq (SLHd b) N1) (PK2 (q ap (SLTl b)) (q ap (SLTl (PRRs (q ap (SLTl b)))))) PNo)));
PN = Y (λq.λa.a Pb (λap.Pf (q ap)));
PToN = Y (λq.λa.a N0 (λap.S (q ap)) (λaa.λab.N0));
NN = λk0.λk1.k0;
NC = λa.λb.λk0.λk1.k1 a b;
NLEnc = Y (λq.λa.a Pb (λaa.λab.Pp (PN aa) (q ab)));
NLDec = Y (λq.λa.a NN (λap.NN) (λaa.λab.NC (PToN aa) (q ab)));
KA = λk0.λk1.λk2.k0;
KN = λa.λk0.λk1.λk2.k1 a;
KL = λa.λb.λc.λk0.λk1.λk2.k2 a b c;
SA = λa.λk0.λk1.λk2.λk3.k0 a;
SN = λa.λb.λk0.λk1.λk2.λk3.k1 a b;
SE = λk0.λk1.λk2.λk3.k2;
SC = λa.λb.λk0.λk1.λk2.λk3.k3 a b;
LV = λa.λk0.λk1.λk2.λk3.k0 a;
LB = λa.λk0.λk1.λk2.λk3.k1 a;
LA = λa.λb.λk0.λk1.λk2.λk3.k2 a b;
LL = λa.λk0.λk1.λk2.λk3.k3 a;
LEnc = Y (λq.λa.a (λap.Pp (PN N1) (Pp (NLEnc ap) Pb)) (λap.Pp (PN N0) (Pp (PN ap) Pb)) (λaa.λab.Pp (PN N2) (Pp (q aa) (Pp (q ab) Pb))) (λap.Pp (PN N3) (Pp (q ap) Pb)));
LDec = Y (λq.λa.a (LB N0) (λap.LB N0) (λaa.λab.ab (LB N0) (λabp.LB N0) (λaba.λabb.abb (If (NEq (PToN aa) N0) (LB (PToN aba)) (If (NEq (PToN aa) N1) (LV (NLDec aba)) (LL (q aba)))) (λabbp.LB N0) (λabba.λabbb.abbb (If (NEq (PToN aa) N2) (LA (q aba) (q abba)) (LB N0)) (λabbbp.LB N0) (λabbba.λabbbb.LB N0)))));
USz = Y (λq.λa.a N1 (λap.S (q ap)) (λaa.λab.S (NAdd (q aa) (q ab))));
UOk = λa.λb.λk0.λk1.k0 a b;
UNo = λk0.λk1.k1;
URTr = λa.a (λaa.λab.aa) Ub;
URRs = λa.a (λaa.λab.ab) YN;
UK2 = λa.λb.b (λba.λbb.If (NEq (SLHd bb) N2) (UOk (Ug a ba) (SLTl bb)) UNo) UNo;
UK1 = λa.λb.a (λaa.λab.If (NEq (SLHd ab) N2) (UOk (Uf aa) (SLTl ab)) (UK2 aa b)) UNo;
URd = Y (λq.λa.λb.a UNo (λap.If (NAdd (NEq (SLHd b) N0) (NEq (SLHd (SLTl b)) N1)) (If (NEq (SLHd (SLTl (SLTl b))) N2) (UOk Ub (SLTl (SLTl (SLTl b)))) (UK1 (q ap (SLTl (SLTl b))) (q ap (URRs (q ap (SLTl (SLTl b))))))) UNo));
PE = Y (λq.λa.a Ub (λap.Uf (q ap)) (λaa.λab.Ug (q aa) (q ab)));
UD = Y (λq.λa.a Pb (λap.Pf (q ap)) (λaa.λab.Pp (q aa) (q ab)));
```

We check Proposition 4.1 in two ways. For λ-terms, `L.dec.enc` proves that encoding followed by decoding recovers the term. For general syntax, `B.Ch04.Assm` assumes, among other things, that atomic encoding `AtEnc` followed by decoding `AtDec` recovers the atom. For a type specification `k` and a tree `x` conforming to it, `ST.dec.enc` derives from `STWk k x = N0` the equality `STDec k (STEnc x) = x`. The function `SgRk` specifies the type of each argument. This formula does not cover deciding whether the specification lists a given tag or whether the argument list has exactly the required length. The following three definitions are local to this module.

```text
STEnc = Y (λq.λa.a (λap.AtEnc ap) (λaa.λab.Pp (PN aa) (q ab)) Pb (λaa.λab.Pp (q aa) (q ab)));
STDec = Y (λq.λa.λb.a (SA (AtDec b)) (λap.b SE (λbp.SE) (λba.λbb.SN (PToN ba) (q (KL ap (PToN ba) N0) bb))) (λaa.λab.λac.b SE (λbp.SE) (λba.λbb.SC (q (SgRk aa ab ac) ba) (q (KL aa ab (S ac)) bb))));
STWk = Y (λq.λa.λb.a (b (λbp.N0) (λba.λbb.N1) N1 (λba.λbb.N1)) (λap.b (λbp.N1) (λba.λbb.q (KL ap ba N0) bb) N1 (λba.λbb.N1)) (λaa.λab.λac.b (λbp.N1) (λba.λbb.N1) N0 (λba.λbb.NAdd (q (SgRk aa ab ac) ba) (q (KL aa ab (S ac)) bb))));
```

## 5. The λ-Calculus

This section defines syntax, substitution, and β-reduction for the untyped λ-calculus, our reference model of computation. We give an internal representation for manipulating λ-terms themselves as data and establish the correspondence with arithmetic on Church numerals (Proposition 5.1).

### 5.1 Syntax, α-equivalence, and capture-avoiding substitution

A λ-term is built using just three forms, a **variable** $x$, a **λ-abstraction** $\lambda x.\,M$, or a **function application** $M\,N$. Application associates to the left ($M\,N\,P = (M\,N)\,P$). The body of a λ-abstraction extends as far to the right as possible ($\lambda x.\,M\,N = \lambda x.\,(M\,N)$).

Terms that differ only by renaming bound variables in a way that preserves which $\lambda$ binds each variable are **α-equivalent** ($\equiv_\alpha$). We regard them as the same term. Both the implementation and the Stage 1 syntax trees (`LB`, `LV`, `LA`, `LL`) represent a bound variable by a natural number giving the distance to the enclosing $\lambda$ that binds it. These **de Bruijn indices** turn α-equivalence into literal identity of syntax trees.

### 5.2 β-reduction and confluence

Replace the application $(\lambda x.\,M)\,N$ by substituting in the body $M$ for each free occurrence of $x$ the argument $N$, avoiding capture. The result is $M[x:=N]$. We call this single step **β-reduction** ($\to_\beta$) and write $\twoheadrightarrow_\beta$ for zero or more such steps. Two terms are **β-equivalent** ($=_\beta$) if one can pass from one to the other by allowing steps in either direction. A term containing no reducible expression (redex) is in **normal form**.

In the untyped λ-calculus, suppose we start with the same term $M$ and reduce in different orders, obtaining $M\twoheadrightarrow_\beta N_1$ and $M\twoheadrightarrow_\beta N_2$. There is always a common reduct $P$ with $N_1\twoheadrightarrow_\beta P$ and $N_2\twoheadrightarrow_\beta P$. This is the **Church–Rosser theorem**, for which we cite Takahashi’s constructive proof by parallel reduction (1995). In particular, if a term has a normal form, that form is unique up to α-equivalence.

### 5.3 Scott encoding, Church numerals, and the correspondence of operations

Our Stage 1 definitions (`S1.Ch02` through `S1.Ch35`) mainly use **Scott encoding** (`N0`, `S`), which takes a constant number of steps to take a data structure apart and expose one level of recursion. Another classical representation in the λ-calculus uses an operation $f$ iterated $n$ times. The term $\lambda f.\lambda x.\,f^n(x)$ is the **Church numeral** $C(n)$. We verify on syntax trees that the arithmetic of the two representations agrees exactly.

Distinguish two syntax trees representing the same number. The recursively built numeral `LC n` may still contain redexes. Reducing it along `LTrN n` gives the normal form $C(n)=\lambda f.\lambda x.\,f^n(x)$. The addition term `LAdd` represents $\lambda m.\lambda n.\lambda f.\lambda x.\,m\,f\,(n\,f\,x)$, and the multiplication term `LMul` represents $\lambda m.\lambda n.\lambda f.\lambda x.\,m\,(n\,f)\,x$. The function `LRun` reduces a term along a trace, and `LOk` checks the validity of every step.

**Proposition 5.1 (Correspondence of operations on encoded numbers).** For any natural numbers $m,n$, the traces `LTrAdd m n` and `LTrMul m n` certify the following reductions, respectively. The terms on the right are in normal form.

$$
\mathtt{LAdd}\;(\mathtt{LC}\;m)\;(\mathtt{LC}\;n) \twoheadrightarrow_\beta C(m+n),\qquad
\mathtt{LMul}\;(\mathtt{LC}\;m)\;(\mathtt{LC}\;n) \twoheadrightarrow_\beta C(m\cdot n).
$$

Let us also check the projections of a pair. The term `LPair` represents $\lambda a.\lambda b.\lambda h.\,h\,a\,b$. For arbitrary terms $a,b$, applying the pair to $\lambda x.\lambda y.\,x$ reduces to $a$, and applying it to $\lambda x.\lambda y.\,y$ reduces to $b$. These are the operations `LFst` and `LSnd`. In Companion Paper II [2], `L.ex.fst` and `L.ex.snd` verify the traces in the case where $a,b$ are the free variables `LV x` and `LV y`.

**Proof of Proposition 5.1.** The term `LIt f n x` is the syntax tree of $f^n(x)$. By induction on $n$, we obtain a trace that starts with `LC n` applied successively to the arguments $f,x$ and ends at this tree. This trace is `LTrC n`. For addition, after the first two steps, reduce the inner iteration first to obtain $f^n(x)$. The outer $m$ iterations then give $f^{m+n}(x)$. For multiplication, take a function that performs $n$ iterations and apply it $m$ times. By induction on $m$, using the fact that each additional application increases the iteration count by $n$, we obtain a reduction to $f^{m\cdot n}(x)$ with trace `LTrI n m`. In each case the endpoint coincides with the one obtained by separately reducing the numeral for the sum or product along `LTrN`. □ (`S1.Ch05` and Companion Paper II [2], `B.Ch05`)

### 5.4 Recursion and termination

To write recursive functions in the pure λ-calculus without direct self-reference, we use the fixed-point combinator

$$
\mathtt{Y} = \lambda f.\,(\lambda x.\,f\,(x\,x))\,(\lambda x.\,f\,(x\,x))
$$

Write $D=\lambda x.\,F\,(x\,x)$. Then $\mathtt{Y}\,F$ reduces in two steps to $F\,(D\,D)$, and $F\,(\mathtt{Y}\,F)$ reduces to the same term in one step inside its argument. The two expressions are therefore β-equivalent. Recursion stops at a base case that makes no recursive call. In the definition of `If c a b`, namely $\lambda c.\lambda a.\lambda b.\,c\,a\,(\lambda k.\,b)$, if `c` is `N0` the expression selects `a`. For `S k` the second branch receives and discards the predecessor and returns `b`. Leftmost-outermost reduction avoids unfolding recursion in the unselected branch.

### 5.5 Stage 1 definitions for Section 5 (`S1.Ch05`)

The following definitions give the predecessor function `NPred`, de Bruijn shifting `LUp`, capture-avoiding substitution `LSu`, and a single step of β-reduction `LBt`. They also give the three directions in a syntax tree (body `Dbody`, function `Dfn`, argument `Darg`), reduction and checking along paths (`LAt, LOkp, LRun, LOk, LFlt`), and the syntax trees for Church numerals, pairs, and the fixed-point combinator (`LZero` through `LY`). These are all 39 definitions of the Stage 1 module `S1.Ch05`.

```text
use S1.Ch04;
NPred = λa.a N0 (λap.ap);
LUp = Y (λq.λa.λb.b (λbp.LV bp) (λbp.If (NLt bp a) (LB bp) (LB (S bp))) (λba.λbb.LA (q a ba) (q a bb)) (λbp.LL (q (S a) bp)));
LSu = Y (λq.λa.λb.λc.c (λcp.LV cp) (λcp.If (NEq cp a) b (If (NLt cp a) (LB cp) (LB (NPred cp)))) (λca.λcb.LA (q a b ca) (q a b cb)) (λcp.LL (q (S a) (LUp N0 b) cp)));
LBt = λa.a (λap.LV ap) (λap.LB ap) (λaa.λab.aa (λaap.LA (LV aap) ab) (λaap.LA (LB aap) ab) (λaaa.λaab.LA (LA aaa aab) ab) (λaap.LSu N0 ab aap)) (λap.LL ap);
LIsab = λa.a (λap.N1) (λap.N1) (λaa.λab.N1) (λap.N0);
LIsrx = λa.a (λap.N1) (λap.N1) (λaa.λab.LIsab aa) (λap.N1);
Dbody = λk0.λk1.λk2.k0;
Dfn = λk0.λk1.λk2.k1;
Darg = λk0.λk1.λk2.k2;
Ph0 = λk0.λk1.k0;
PhC = λa.λb.λk0.λk1.k1 a b;
Tr0 = λk0.λk1.k0;
TrC = λa.λb.λk0.λk1.k1 a b;
LAt = Y (λq.λa.λb.a (LBt b) (λaa.λab.aa (b (λbp.LV bp) (λbp.LB bp) (λba.λbb.LA ba bb) (λbp.LL (q ab bp))) (b (λbp.LV bp) (λbp.LB bp) (λba.λbb.LA (q ab ba) bb) (λbp.LL bp)) (b (λbp.LV bp) (λbp.LB bp) (λba.λbb.LA ba (q ab bb)) (λbp.LL bp))));
LOkp = Y (λq.λa.λb.a (LIsrx b) (λaa.λab.aa (b (λbp.N1) (λbp.N1) (λba.λbb.N1) (λbp.q ab bp)) (b (λbp.N1) (λbp.N1) (λba.λbb.q ab ba) (λbp.N1)) (b (λbp.N1) (λbp.N1) (λba.λbb.q ab bb) (λbp.N1))));
LRun = Y (λq.λa.λb.a b (λaa.λab.q ab (LAt aa b)));
LOk = Y (λq.λa.λb.a N0 (λaa.λab.NAdd (LOkp aa b) (q ab (LAt aa b))));
TrApp = Y (λq.λa.λb.a b (λaa.λab.TrC aa (q ab b)));
TrPre = Y (λq.λa.λb.b Tr0 (λba.λbb.TrC (PhC a ba) (q a bb)));
LFlt = Y (λq.λa.λb.a Tr0 (λaa.λab.If (LOkp aa b) (TrC aa (q ab (LAt aa b))) (q ab b)));
LZero = LL (LL (LB N0));
LSucc = LL (LL (LL (LA (LB N1) (LA (LA (LB N2) (LB N1)) (LB N0)))));
LC = Y (λq.λa.a (LL (LL (LB N0))) (λap.LL (LL (LA (LB N1) (LA (LA (q ap) (LB N1)) (LB N0))))));
LIt = Y (λq.λa.λb.λc.b c (λbp.LA a (q a bp c)));
LTrC = Y (λq.λa.a (TrC (PhC Dfn Ph0) (TrC Ph0 Tr0)) (λap.TrC (PhC Dfn Ph0) (TrC Ph0 (TrPre Darg (q ap)))));
LTrN = λa.a Tr0 (λap.TrPre Dbody (TrPre Dbody (TrPre Darg (LTrC ap))));
LNf = Y (λq.λa.a (λap.N0) (λap.N0) (λaa.λab.NAdd (NAdd (NSub N1 (LIsab aa)) (q aa)) (q ab)) (λap.q ap));
LAdd = LL (LL (LL (LL (LA (LA (LB N3) (LB N1)) (LA (LA (LB N2) (LB N1)) (LB N0))))));
LMul = LL (LL (LL (LL (LA (LA (LB N3) (LA (LB N2) (LB N1))) (LB N0)))));
LTrAdd = λa.λb.TrC (PhC Dfn Ph0) (TrC Ph0 (TrApp (TrPre Dbody (TrPre Dbody (TrPre Darg (LTrC b)))) (TrPre Dbody (TrPre Dbody (LTrC a)))));
LTrI = Y (λq.λa.λb.b Tr0 (λbp.TrApp (TrPre Darg (q a bp)) (LTrC a)));
LTrMul = λa.λb.TrC (PhC Dfn Ph0) (TrC Ph0 (TrApp (TrPre Dbody (TrPre Dbody (LTrC a))) (TrPre Dbody (TrPre Dbody (LTrI b a)))));
LTrue = LL (LL (LB N1));
LFalse = LL (LL (LB N0));
LPair = LL (LL (LL (LA (LA (LB N0) (LB N2)) (LB N1))));
LFst = LL (LA (LB N0) (LL (LL (LB N1))));
LSnd = LL (LA (LB N0) (LL (LL (LB N0))));
LTrFst = TrC (PhC Darg (PhC Dfn Ph0)) (TrC (PhC Darg Ph0) (TrC Ph0 (TrC Ph0 (LTrC N0))));
LY = LL (LA (LL (LA (LB N1) (LA (LB N0) (LB N0)))) (LL (LA (LB N1) (LA (LB N0) (LB N0)))));
```

## 6. Types and Equality

This section lists our types, distinguishes four levels of equality, and sets out the inference and induction rules at the heart of the Stage 2 verifier. It also gives a procedure for checking a formation condition (Proposition 6.1).

### 6.1 Principal types constructed in this paper

| Symbol | Type | Representation | Criterion for equality | Section |
|---|---|---|---|---|
| $\mathsf{N}$ | Natural numbers | A chain built from `N0` and `S` | Syntactic identity (`NEq`) | 7 |
| $\mathsf{Z}$ | Integers | A sign and a natural number (zero normalizes to `I Pos N0`) | Matching components after normalization (`ZEq`) | 8 |
| $\mathsf{Q}$ | Rationals | A pair of integers with nonzero denominator, positive in normal form | Equal cross products $ad=bc$ (`QEqv`) or identical reduced normal forms | 9 |
| $\mathsf{L}_{\mathsf Q}$ | Linear expressions with rational coefficients | A pair of rationals `LinQ b q` | Matching constant and linear coefficients (`PEq`) | 10, 11 |
| $\mathsf{L}$ | Subgroup with integer linear coefficient | An integer and a rational `E k a` | Matching components (`LEqv`) | 11 |
| $\mathsf{M}$ | M-polynomials | The empty list (zero) or a list of canonical rationals ending in a nonzero term | Equal coefficients at every degree (`MEq`) | 12 |
| $\mathsf{F}_\varepsilon$ | Finite rational expressions | Two M-polynomials, a numerator and a nonzero denominator | Equal cross products $P_1 Q_2 = P_2 Q_1$ (`FEqv`) or identical reduced forms with monic denominator (`FNn`) | 12, 13 |
| $\mathsf{F}_{\varepsilon,\eta}$ | Numbers with two infinitesimals | Two bivariate polynomials, a numerator and a nonzero denominator | Equal cross products for valid representations (`KEqv`) | 19 |
| $\mathsf{T}$ | Extension with $\sigma^2=2$ | Two elements of $\mathsf{F}_\varepsilon$ in normal form, paired as $(a,b)$ | Matching components (`TEq`) | 13 |
| $\mathsf{C}_\varepsilon, \mathsf{H}_\varepsilon$ | Generated complex numbers and quaternions | Pairs over $\mathsf{F}_\varepsilon$ and pairs over $\mathsf{C}_\varepsilon$, respectively | Matching components (`CEq`, `HEq`) | 14 |
| $\mathsf{Cut}_{\mathsf{Q}}$ | Rational cut descriptions | Rules for a lower predicate $L$ and an upper predicate $U$ | The lower predicates agree at every rational, as do the upper predicates | 20, 22 |

### 6.2 Four kinds of equality

The word “equal” has four meanings here.
1. **Syntactic identity ($\equiv$).** The strings coincide literally.
2. **α-equivalence ($\equiv_\alpha$).** The terms coincide after renaming bound variables. In de Bruijn notation this reduces to syntactic identity.
3. **Computational equivalence ($=_{\delta\beta}$).** Finite sequences of δ-unfoldings and β-reductions lead to a common term. Both the Stage 1 check `lhs == rhs;` and the computational equivalence test in the Stage 2 kernel search for a common reduct. Reaching a computational limit alone does not establish inequality.
4. **Semantic equality at a given type ($\equiv_T$).** For example, without first reducing the fractions $1/2$ and $2/4$, we can check $1\cdot 4 = 2\cdot 2$ (`QEqv a b = N0`). For integer representations satisfying `ZNm x = x` and rational representations satisfying `QIsnf q = N0`, equal values have identical representations. For rational expressions, `FN x` specifies only the shape of the representation. Normal form further requires `FNNf x = N0`. The relation `FNn x` combines both conditions.

### 6.3 Inference and induction in the Stage 2 kernel

The LCF kernel of the Stage 2 proof verifier allows just ten rules for producing theorems.

1. **Reflexivity (`refl`).** For $t, u$ computationally equivalent by δ- and β-reduction, admit $\vdash t = u$.
2. **Symmetry (`sym`).** From $\Gamma \vdash t = u$ infer $\Gamma \vdash u = t$.
3. **Transitivity (`trans`).** From $\Gamma \vdash t = u$ and $\Delta \vdash u = v$ infer $\Gamma\cup\Delta \vdash t = v$.
4. **Congruence for application (`app`).** From $\Gamma \vdash f = g$ and $\Delta \vdash a = b$ infer $\Gamma\cup\Delta \vdash f\,a = g\,b$.
5. **Congruence for abstraction (`lam`).** If $x$ does not occur free in the assumptions, infer from $\Gamma \vdash t = u$ that $\Gamma \vdash \lambda x.\,t = \lambda x.\,u$.
6. **Rewriting arguments of a relation (`rewrite`).** From a proof of $R(t_1,\ldots,t_k)$ and proofs of the argument equalities $t_i=u_i$, infer $R(u_1,\ldots,u_k)$. The notation `absurd` for a clash of distinct constructors expands into kernel rules, using, for instance, application of a function that distinguishes the constructors and equational reasoning.
7. **Introducing an assumption (`assume`).** Given a premise $A$, such as an equation, a relation, or an induction hypothesis, take $A \vdash A$.
8. **Instantiating a registered theorem (`use`).** Substitute terms for the free variables of a verified theorem and discharge the corresponding relational and equational premises to obtain its conclusion.
9. **Generalization (`gen`).** Move the designated assumptions into the premises of the theorem. Universally quantify variables that do not occur free in the remaining assumptions.
10. **Induction (`induct`).** Consider the least inductive relation declared with `rel` and `rule`. If the claim holds in the branch for each constructor rule, given the induction hypotheses for the recursive arguments, conclude that it holds for all terms satisfying the relation.

### 6.4 Why specify the type before computing?

Read the string `f(f())` as a natural number of type $\mathsf{N}$ and it means $1$. As a truth value it means false. As a tree in the fully expanded form U it has depth one. Before computing, we decide which operation to apply to representations of which type. For instance, in the extension $\mathsf{T}$ of Section 13, computing $(1+\sigma)(1-\sigma)$ gives $(1,1)\cdot(1,-1)=(-1,0)$. Even after the radical term cancels, a pair of the same type represents the result.

### 6.5 Checking the formation of natural numbers (Proposition 6.1) and `S1.Ch06`

To decide whether a U-tree has the form $N(n)$ from Section 4, a chain containing no pair `Ug`, we use `UNF`. It returns `N0` for a valid chain and `N1` if the tree contains a pair. For the result of parsing a string, we use `UNFr`, which also checks that no symbols remain unread.

**Proposition 6.1 (Checking the formation of natural numbers).** Given a finite U-tree $u$, the procedure `UNF` halts after finitely many steps. We have $\mathtt{UNF}\;u = \mathtt{N0}$ if and only if there is a natural number $n$ such that $u = \mathtt{UN}\;n$.

**Proof.** The procedure `UNF` descends to a child only in the unary case, so it halts in finitely many steps. Induction on the natural number $n$ gives $\mathtt{UNF}\;(\mathtt{UN}\;n)=\mathtt{N0}$. Conversely, suppose $\mathtt{UNF}\;u=\mathtt{N0}$. We show that we can take $n=\mathtt{UCnt}\;u$ by structural induction on the U-tree $u$. In the base case `Ub`, take $n=0$. In the pair case $\mathtt{Ug}\;a\;b$, the procedure `UNF` returns `N1`, so the hypothesis fails. In the unary case $\mathtt{Uf}\;a$ we have $\mathtt{UNF}\;a=\mathtt{N0}$. The induction hypothesis gives $a=\mathtt{UN}\;k$ with $k=\mathtt{UCnt}\;a$. Hence $u=\mathtt{UN}\;(\mathtt{S}\;k)$, and $\mathtt{S}\;k=\mathtt{UCnt}\;u$. □ (Stage 1, `S1.Ch06`. For Stage 2, see `B.Ch06` in Companion Paper II [2].)

Here are all 12 definitions of the Stage 1 module `S1.Ch06` for Section 6. They cover the formation check (`UNF, UN, UCnt, UNFr`) and the natural number constants `N5` through `N12` used in later sections.

```text
use S1.Ch05;
UNF = Y (λq.λa.a N0 (λap.q ap) (λaa.λab.N1));
UN = Y (λq.λa.a Ub (λap.Uf (q ap)));
UCnt = Y (λq.λa.a N0 (λap.S (q ap)) (λaa.λab.N0));
UNFr = λa.a (λaa.λab.ab (UNF aa) (λaba.λabb.N1)) N1;
N5 = S N4;
N6 = S N5;
N7 = S N6;
N8 = S N7;
N9 = S N8;
N10 = S N9;
N11 = S N10;
N12 = S N11;
```

## 7. Natural Numbers

We show that the type $\mathsf{N}$ of natural numbers forms a commutative semiring under addition and multiplication. We also prove the basic properties of its total order and of truncated subtraction.

### 7.1 Recursive rules for the operations

The elements of $\mathsf{N}$ are built from the base $0$ (`N0` at Stage 1) and the successor $S(a)$ (`S a`). In Section 2, the definitions in `S1.Ch02` of addition `NAdd` and multiplication `NMul` implement the following recursive equations on the second argument literally.

$$
\begin{aligned}
a + 0 &= a, & a + S(b) &= S(a + b),\\
a \cdot 0 &= 0, & a \cdot S(b) &= (a \cdot b) + a.
\end{aligned}
$$

For example, in $2+1=3$ (`NAdd N2 N1 == N3;`) neither side contains a variable. Stage 1 δ- and β-reduction alone brings both sides to the same normal form. In $0+b$ and $S(a)+b$ the second argument $b$ is still a variable, so we cannot yet tell which branch of the recursion to use. This is where structural induction comes in.

### 7.2 Laws of addition

**Lemma 7.1 (Zero and successor on the left).** For any natural numbers $a,b$, we have $0+a=a$ and $S(a)+b=S(a+b)$.

**Proof.** Prove the first identity by induction on $a$. When $a=0$, the equation $0+0=0$ holds by definition. Assuming $0+k=k$ gives $0+S(k)=S(0+k)=S(k)$. Prove the second identity by induction on $b$. When $b=0$, we have $S(a)+0=S(a)=S(a+0)$. Assuming $S(a)+k=S(a+k)$ gives $S(a)+S(k)=S(S(a)+k)=S(S(a+k))=S(a+S(k))$. □ (Stage 1, `S1.Ch02`. For Stage 2, see `B.Ch02` in Companion Paper II [2].)

**Theorem 7.2 (Associativity and commutativity of addition).** For any natural numbers $a,b,c$, we have $(a+b)+c = a+(b+c)$ and $a+b = b+a$.

**Proof.** For associativity, use induction on $c$. When $c=0$, both sides reduce to $a+b$. Assuming $(a+b)+k=a+(b+k)$ gives $(a+b)+S(k)=S((a+b)+k)=S(a+(b+k))=a+S(b+k)=a+(b+S(k))$. For commutativity, use induction on $b$. When $b=0$, Lemma 7.1 gives $a+0=a=0+a$. Assuming $a+k=k+a$, the second identity of Lemma 7.1 gives $a+S(k)=S(a+k)=S(k+a)=S(k)+a$. □ (Stage 1, `S1.Ch02`. For Stage 2, see `B.Ch02` in Companion Paper II [2].)

Associativity and commutativity immediately give the four-term interchange law $(a+b)+(c+d)=(a+c)+(b+d)$ (module `B.Ch07`, theorem `N.add.interchange`).

### 7.3 Multiplication and the commutative semiring laws

**Lemma 7.3 (Multiplication by zero and by a successor on the left).** For any natural numbers $a,b$, we have $0\cdot b=0$ and $S(a)\cdot b = a\cdot b + b$.

**Proof.** Use induction on $b$ for both identities. We have $0\cdot 0=0$, and $0\cdot k=0$ implies $0\cdot S(k)=0\cdot k+0=0$. In the second identity, when $b=0$ both sides are $0$. Assuming $S(a)\cdot k = a\cdot k + k$, the definition and Theorem 7.2 give $S(a)\cdot S(k) = (a\cdot k + k) + S(a) = S((a\cdot k + k)+a) = S((a\cdot k + a)+k) = (a\cdot S(k)) + S(k)$. □ (Stage 1, `S1.Ch02`. For Stage 2, see `B.Ch02` in Companion Paper II [2].)

**Theorem 7.4 (Semiring laws).** The structure $(\mathsf{N},+,\cdot,0,1)$ is a commutative semiring. Addition and multiplication are both associative and commutative, with identities $0$ and $1$ respectively. The distributive laws $a(b+c)=ab+ac$ and $(a+b)c=ac+bc$ hold, and zero is absorbing, $a\cdot 0=0=0\cdot a$.

**Proof.** Left distributivity $a(b+c)=ab+ac$ follows by induction on $c$ using associativity of addition. Commutativity of multiplication $ab=ba$ follows by induction on $b$ using Lemma 7.3. Right distributivity follows from left distributivity and commutativity of multiplication. For associativity of multiplication $(ab)c=a(bc)$, induct on $c$ and apply left distributivity to obtain $(ab)S(k)=(ab)k+ab=a(bk)+ab=a(bk+b)=a(bS(k))$. Finally, $a\cdot 1 = a\cdot S(0) = a\cdot 0 + a = 0+a = a$ shows that $1$ is the multiplicative identity. □ (Stage 1, `S1.Ch02`. For Stage 2, see `B.Ch02`, `B.Ch03`, and `B.Ch07` in Companion Paper II [2].)

### 7.4 Comparison, truncated subtraction, cancellation, and `S1.Ch07`

For the non-strict order $a\le b$, introduce the test `NLe`. When $a\le b$ it returns `N0`, and otherwise `N1`. Induction gives the following basic properties of truncated subtraction $b\mathbin{\dot{-}}a$ (`NSub b a`), strict order $a<b$ (`NLt a b`), and the equality test `NEq a b` (Companion Paper II [2], `B.Ch05` and `B.Ch07`).
- **Trichotomy and total order.** For any $a,b$, exactly one of the three tests $a<b$, $a=b$, and $b<a$ returns `N0`, and $<$ is irreflexive and transitive. The theorem `N.trich` shows that the product of the three test values is zero, so at least one condition holds. That no two hold simultaneously follows from `N.lt.ne`, `N.eq.sound`, `N.lt.irrefl`, and `N.lt.asym`.
- **Recovery by subtraction.** If $a\le b$ then $a + (b\mathbin{\dot{-}}a) = b$, and if $a<b$ then $a + S(b\mathbin{\dot{-}}S(a)) = b$.
- **Cancellation and monotonicity of addition.** We have $a+d = b+d \Rightarrow a=b$ and $a<b \Longleftrightarrow a+c < b+c$. For a natural number $c$ we also have $a<b \Rightarrow a\cdot S(c) < b\cdot S(c)$, expressing strict monotonicity under multiplication by a positive element.

Here is the single definition in the Stage 1 module `S1.Ch07` added in Section 7.

```text
use S1.Ch06;
NLe = Y (λq.λa.λb.a N0 (λap.b N1 (λbp.q ap bp)));
```

## 8. Integers

We construct the integer type $\mathsf{Z}$ from pairs consisting of a sign and a natural number magnitude, with a normalization rule for zero. Using the correspondence with differences (Lemma 8.1), we prove the commutative ring laws (Theorem 8.2) and establish a total order.

### 8.1 Signed representations and normalization of zero

There are two signs, positive `Pos` and negative `Neg`. We combine a sign $s$ and a magnitude $m\in\mathsf{N}$ into a pair $I(s,m)$ representing an integer. To eliminate the duplicate representations $+0$ and $-0$, we require the positive sign whenever the magnitude is $0$. This defines the normalization $\zeta(s,m)$ (`ZZeta`).

$$
\zeta(s,0) := I(\mathtt{Pos},0),\qquad \zeta(s,S(k)) := I(s,S(k)).
$$

An integer $x=I(s,m)$ is in **normal form** when $\zeta(s,m)=x$. In that case $x$ is the canonical representative. Since `ZEq` compares signs as well, it distinguishes `I Neg N0` from `I Pos N0` before normalization. Under `ZNm`, both become `I Pos N0`. Negation `ZNeg` and multiplication `ZMul` use $\zeta$. For opposite signs, addition `ZAdd` compares the magnitudes and takes their difference, returning zero with a positive sign if the magnitudes agree. Each of the three operations produces a normal form. For instance, we can check $(-3)\cdot 0=+0$ by computation.

### 8.2 Proving the ring laws using differences

Given a pair $(a,b)$ of natural numbers, we represent the difference $a-b$ by the integer in normal form $D(a,b)$ (`ZD a b` at Stage 1) defined by

$$
D(a,b) := \begin{cases}
I(\mathtt{Pos},\,a\mathbin{\dot{-}}b) & (\text{if } b\le a),\\
I(\mathtt{Neg},\,b\mathbin{\dot{-}}a) & (\text{if } a<b)
\end{cases}
$$

Every integer in normal form can be written as $D(m,0)$ for a positive number or zero, or as $D(0,m)$ for a negative number. This representation lets us express the equivalence condition $a+d = c+b$ from the traditional equivalence class construction as an equality of normal forms.

**Lemma 8.1 (Equality and operations on differences).** For any natural numbers $a,b,c,d$ the following hold.
1. $D(a,b) = D(c,d) \Longleftrightarrow a+d = c+b$.
2. $\operatorname{ZAdd}(D(a,b),\,D(c,d)) = D(a+c,\,b+d)$ and $\operatorname{ZNeg}(D(a,b)) = D(b,a)$.
3. $\operatorname{ZMul}(D(a,b),\,D(c,d)) = D(ac+bd,\,ad+bc)$.

**Proof.** For the forward direction $(\Rightarrow)$ of part 1, distinguish the four cases given by $b\le a$ or $a<b$ and by $d\le c$ or $c<d$. Suppose $b\le a$ on one side and $c<d$ on the other. Then $c<d$ implies $d\mathbin{\dot{-}}c = S(d\mathbin{\dot{-}}S(c))$. The sign on the right is `Neg` and the sign on the left is `Pos`, a clash of constructors. If $b\le a$ and $d\le c$, equality of magnitudes gives $a\mathbin{\dot{-}}b = c\mathbin{\dot{-}}d$. By the recovery identities $b+(a\mathbin{\dot{-}}b)=a$ and $d+(c\mathbin{\dot{-}}d)=c$ from Section 7.4, we obtain $a+d=c+b$. The case of two negative signs is similar. The converse $(\Leftarrow)$ follows by splitting into cases according to whether $b\le a$ and whether $d\le c$, and using cancellation for addition of natural numbers. For parts 2 and 3, in each sign branch of each operation, check the criterion $x_1+y_2 = x_2+y_1$ from part 1 using the semiring laws of the natural numbers. □ (Stage 1, `S1.Ch08`. For Stage 2, see `B.Ch08` in Companion Paper II [2].)

**Theorem 8.2 (The commutative ring of integers).** The integers in normal form $\mathsf{Z}$ form a commutative ring with zero $I(\mathtt{Pos},0)$ and one $I(\mathtt{Pos},1)$ as the respective identities.

**Proof.** Write arbitrary integers in normal form $x,y,z$ as differences $D(a,b), D(c,d), D(e,f)$. By parts 2 and 3 of Lemma 8.1, addition, multiplication, and negation in $\mathsf{Z}$ all reduce to the semiring operations on natural numbers (Theorem 7.4) and part 1 of Lemma 8.1. For example, $x + (-x) = D(a,b) + D(b,a) = D(a+b, b+a) = D(0,0) = I(\mathtt{Pos},0)$. □ (Stage 1, `S1.Ch08`. For Stage 2, see `B.Ch08` in Companion Paper II [2].)

### 8.3 The total order on the integers and `S1.Ch08`

Split an integer in normal form $x$ into its positive part $x_+=\operatorname{ZPp}(x)$ and negative part $x_-=\operatorname{ZNp}(x)$, so that $x=D(x_+,x_-)$. Define the strict order $x<y$ (`ZLt x y`) by the natural number comparison $x_+ + y_- < y_+ + x_-$. By totality and monotonicity of the order on natural numbers, the integers $\mathsf{Z}$ have a strict total order $<$ that is preserved by translation and under which products of positive elements are positive. The product of two nonzero integers is nonzero, the integral domain property.

Here are all 22 definitions of the Stage 1 module `S1.Ch08` for Section 8.

```text
use S1.Ch07;
Pos = λk0.λk1.k0;
Neg = λk0.λk1.k1;
I = λa.λb.λk0.k0 a b;
ZZeta = λa.λb.b (I Pos N0) (λbp.I a (S bp));
ZNm = λa.a (λaa.λab.ZZeta aa ab);
ZFlip = λa.a Neg Pos;
ZSmul = λa.λb.a b (ZFlip b);
ZNeg = λa.a (λaa.λab.ZZeta (ZFlip aa) ab);
ZDif = λa.λb.If (NLt b a) (I Pos (NSub a b)) (If (NLt a b) (I Neg (NSub b a)) (I Pos N0));
ZAdd = λa.λb.a (λaa.λab.aa (b (λba.λbb.ba (ZZeta Pos (NAdd ab bb)) (ZDif ab bb))) (b (λba.λbb.ba (ZDif bb ab) (ZZeta Neg (NAdd ab bb)))));
ZMul = λa.λb.a (λaa.λab.b (λba.λbb.ZZeta (ZSmul aa ba) (NMul ab bb)));
ZSub = λa.λb.ZAdd a (ZNeg b);
N13 = S N12;
N14 = S N13;
N15 = S N14;
ZMag = λa.a (λaa.λab.ab);
ZD = λa.λb.If (NLe b a) (I Pos (NSub a b)) (I Neg (NSub b a));
ZPp = λa.a (λaa.λab.aa ab N0);
ZNp = λa.a (λaa.λab.aa N0 ab);
ZSeq = λa.λb.a (b N0 N1) (b N1 N0);
ZEq = λa.λb.a (λaa.λab.b (λba.λbb.If (ZSeq aa ba) (NEq ab bb) N1));
ZLt = λa.λb.NLt (NAdd (ZPp a) (ZNp b)) (NAdd (ZPp b) (ZNp a));
```

## 9. Rational Numbers

From pairs consisting of an integer numerator and a nonzero integer denominator we construct the rationals $\mathsf{Q}$. We prove uniqueness of the reduced normal form obtained using the greatest common divisor (Theorem 9.1) and establish the ordered field laws (Theorem 9.2).

### 9.1 The denominator condition, the Euclidean algorithm, and Bézout’s identity

The relation `QR x` specifies the shape of a pair of integer representations and admits pairs with denominator zero. A valid raw representation $Q(a,b)$ here consists of two integers $a,b$ in normal form satisfying $b\ne 0$ (validity test `QOk`). We define semantic equality of two representations $Q(a,b)$ and $Q(c,d)$, written $Q(a,b)\equiv_{\mathsf{Q}} Q(c,d)$ (`QEqv`), by equality of cross products $ad=bc$. Since $b,d\ne 0$ and $\mathsf{Z}$ is an integral domain, this is an equivalence relation.

To obtain a unique normal form we define the natural number quotient `NDiv`, remainder `NMod`, greatest common divisor `NGcd`, and extended Euclidean algorithm `NBez`. For arbitrary natural numbers $a,b$ the pair $\operatorname{NBez}(a,b)=(u,v)$ satisfies the identity

$$
u\cdot a + v\cdot b = \gcd(a,b)
$$

in the ring of integers $\mathsf{Z}$. For instance, for $(48,18)$ we have $\gcd(48,18)=6=(-1)\cdot 48 + 3\cdot 18$. Bézout’s identity yields a constructive proof of Euclid’s lemma. If $\gcd(m,n)=1$ and $m\mid nk$, then $m\mid k$.

### 9.2 Uniqueness of the reduced normal form

For a raw representation $Q(a,b)$ with $b\ne 0$, define normalization $\operatorname{QNorm}$ in two steps.
1. **Make the denominator positive (`QSfix`).** If $b<0$, reverse the signs of numerator and denominator together so that $b>0$.
2. **Divide out the greatest common divisor (`QRed`).** If the numerator is $0$, return $Q(0,1)$. If $a\ne 0$, take the numerator and denominator obtained after making the denominator positive, divide each by $g=\gcd(|a|,|b|)$, and return the reduced fraction.

The output $Q(p,q)$ satisfies the normal form condition that $p,q$ are integers in normal form, $q>0$, and $\gcd(|p|,|q|)=1$. The test for this condition is `QIsnf`.

**Theorem 9.1 (Uniqueness of rational normalization).** For valid raw representations $x,y$, the result $\operatorname{QNorm}(x)$ is a normal form equivalent to $x$, and $x\equiv_{\mathsf{Q}} y \Longleftrightarrow \operatorname{QNorm}(x)=\operatorname{QNorm}(y)$, where equality on the right is syntactic identity. In particular, normalization is idempotent.

**Proof.** Write $x$ with a positive denominator as $Q(a,b)$ and its reduced form as $Q(p,q)$. Set $g=\gcd(|a|,b)>0$. Then $a=gp$ and $b=gq$, so $aq=bp$. Reversing both signs together preserves equivalence, whence $\operatorname{QNorm}(x)\equiv_{\mathsf{Q}} x$. The algorithm $\operatorname{NBez}$ gives the Bézout identity $u|a|+vb=g$. Dividing by $g$ yields $u|p|+vq=1$, so $\gcd(|p|,q)=1$. Now suppose two normal forms $Q(p_1,q_1), Q(p_2,q_2)$ satisfy $p_1 q_2 = p_2 q_1$. If $p_1=0$, then $q_1>0$ implies $p_2=0$, and coprimality gives $\gcd(0,q_i)=q_i=1$. Hence $q_1=q_2=1$, so the forms coincide. If $p_1\ne 0$, the signs of $p_1$ and $p_2$ agree. From $|p_1|q_2 = |p_2|q_1$ and Euclid’s lemma we obtain $q_1\mid q_2$ and $q_2\mid q_1$. Thus $q_1=q_2$, and cancellation gives $p_1=p_2$. □ (Stage 1, `S1.Ch09`. For Stage 2, see `B.Ch09` in Companion Paper II [2].)

### 9.3 Arithmetic and the ordered field laws

Compose the raw operations (`QAddr, QMulr, QNegr, QInvr`) with `QNorm` to define arithmetic on rationals in normal form (`QAdd, QMul, QNeg, QInv, QSub, QDiv`). Both the operand of a reciprocal and the divisor in a division must be nonzero. For normal forms $Q(p_1,q_1), Q(p_2,q_2)$ with $q_1,q_2>0$, define the strict order $x<y$ (`QLt`) by $p_1 q_2 < p_2 q_1$.

**Theorem 9.2 (The ordered field of rational numbers).** The rationals in normal form $\mathsf{Q}$ form an ordered field. The embedding of the integers $\iota(z)=Q(z,1)$ (`QOfZ`) is injective and preserves zero, one, addition, multiplication, and order.

**Proof.** For a reciprocal, the numerator is nonzero, so exchanging numerator and denominator again gives a valid representation. This lets us read the cross-product identity for the inverse as an equality of rational numbers. On the domains just specified, the raw operations respect cross-product equivalence $\equiv_{\mathsf{Q}}$. By Theorem 8.2 on the commutative ring of integers, they satisfy associativity, commutativity, distributivity, the additive inverse law, and the multiplicative inverse law for nonzero elements, all up to equivalence of raw representations. In particular, when $a\ne 0$ we have $Q(a,b)\cdot Q(b,a)=Q(ab,ab)\equiv_{\mathsf{Q}} Q(1,1)$. Applying $\operatorname{QNorm}$ to both sides turns these into syntactic equalities of normal forms by Theorem 9.1. Finally, under the condition $q_1,q_2>0$, the comparison $p_1 q_2 < p_2 q_1$ inherits strict total order and monotonicity from the order laws of $\mathsf{Z}$. □ (Stage 1, `S1.Ch09`. For Stage 2, see `B.Ch09` in Companion Paper II [2].)

In $\mathsf{Q}$, the number $1/3$ has reduced normal form $Q(1,3)$ and satisfies $3\cdot (1/3)=1$ exactly. The usual repeating decimal $0.333\ldots$ denotes the same number. Section 19 also considers a record returning the decimal truncated after $n$ digits.

### 9.4 Stage 1 definitions for Section 9 (`S1.Ch09`)

The following module covers division of natural numbers, the Euclidean algorithm, and Bézout coefficients (`NDiv, NMod, NGcd, NBez`). It includes the normalizer for proof by reflection over the integer ring (`RV..RZSpl`, the basis for extending the Stage 2 tactic `ring` to integers) and normalization, arithmetic, order, and absolute value for rationals (`Q..QAbs`). These are all 75 definitions of the Stage 1 module `S1.Ch09`.

```text
use S1.Ch08;
NDiv = Y (λq.λn.λd.If (NEq d N0) N0 (If (NLt n d) N0 (S (q (NSub n d) d))));
NMod = Y (λq.λn.λd.If (NEq d N0) n (If (NLt n d) n (q (NSub n d) d)));
NGcd = Y (λq.λa.λb.If (NEq b N0) a (q b (NMod a b)));
N16 = S N15;
N17 = S N16;
N18 = S N17;
N19 = S N18;
N20 = S N19;
N21 = S N20;
N22 = S N21;
N23 = S N22;
N24 = S N23;
N25 = S N24;
N26 = S N25;
N27 = S N26;
N28 = S N27;
N29 = S N28;
N30 = S N29;
N31 = S N30;
N32 = S N31;
N33 = S N32;
N34 = S N33;
N35 = S N34;
N36 = S N35;
N37 = S N36;
N38 = S N37;
N39 = S N38;
N40 = S N39;
ZP = λa.λb.λk0.k0 a b;
ZBstep = λa.λb.a (λaa.λab.ZP ab (ZSub aa (ZMul (I Pos b) ab)));
NBez = Y (λq.λa.λb.If (NEq b N0) (ZP (I Pos N1) (I Pos N0)) (ZBstep (q b (NMod a b)) (NDiv a b)));
RV = λi.λv.λp.λt.λm.λz.λo.v i;
RP = λa.λb.λv.λp.λt.λm.λz.λo.p a b;
RT = λa.λb.λv.λp.λt.λm.λz.λo.t a b;
RM = λa.λv.λp.λt.λm.λz.λo.m a;
RZ = λv.λp.λt.λm.λz.λo.z;
RO = λv.λp.λt.λm.λz.λo.o;
TwoE = λa.λb.λk.k a b;
FstE = λp.p (λa.λb.a);
SndE = λp.p (λa.λb.b);
DblE = Y (λq.λi.i N0 (λk.S (S (q k))));
SgnE = Y (λq.λe.e (λi.TwoE (Cons (Cons (DblE i) Nil) Nil) (Cons (Cons (S (DblE i)) Nil) Nil)) (λa.λb.TwoE (AddP (FstE (q a)) (FstE (q b))) (AddP (SndE (q a)) (SndE (q b)))) (λa.λb.TwoE (AddP (MulP (FstE (q a)) (FstE (q b))) (MulP (SndE (q a)) (SndE (q b)))) (AddP (MulP (FstE (q a)) (SndE (q b))) (MulP (SndE (q a)) (FstE (q b))))) (λa.TwoE (SndE (q a)) (FstE (q a))) (TwoE Nil Nil) (TwoE (Cons Nil Nil) Nil));
PosE = λe.FstE (SgnE e);
NegE = λe.SndE (SgnE e);
Z0 = I Pos N0;
Z1 = I Pos N1;
RZGetR = Y (λq.λr.λi.r Z0 (λa.λs.i a (λk.q s k)));
RZEvalR = Y (λq.λr.λe.e (λi.RZGetR r i) (λa.λb.ZAdd (q r a) (q r b)) (λa.λb.ZMul (q r a) (q r b)) (λa.ZNeg (q r a)) Z0 Z1);
RZSpl = Y (λq.λr.r Nil (λa.λs.Cons (ZPp a) (Cons (ZNp a) (q s))));
ZFst = λa.a (λaa.λab.aa);
ZSnd = λa.a (λaa.λab.ab);
ZPnm = λa.a (λaa.λab.ZP (ZNm aa) (ZNm ab));
Q = λa.λb.λk0.k0 a b;
QEqv = λa.λb.a (λaa.λab.b (λba.λbb.ZEq (ZMul aa bb) (ZMul ba ab)));
QOk = λa.a (λaa.λab.NAdd (NAdd (NSub N1 (ZEq ab (I Pos N0))) (ZEq (ZNm aa) aa)) (ZEq (ZNm ab) ab));
QIsnf = λa.a (λaa.λab.NAdd (NAdd (NAdd (ZLt (I Pos N0) ab) (NEq (NGcd (ZMag aa) (ZMag ab)) N1)) (ZEq (ZNm aa) aa)) (ZEq (ZNm ab) ab));
QSfix = λa.a (λaa.λab.ab (λaba.λabb.aba (Q aa (I Pos abb)) (Q (ZNeg aa) (ZNeg (I Neg abb)))));
ZDivn = λa.λb.a (λaa.λab.ZZeta aa (NDiv ab b));
QRed = λa.a (λaa.λab.If (ZEq aa (I Pos N0)) (Q (I Pos N0) (I Pos N1)) (Q (ZDivn aa (NGcd (ZMag aa) (ZMag ab))) (ZDivn ab (NGcd (ZMag aa) (ZMag ab)))));
QNorm = λa.a (λaa.λab.QRed (QSfix (Q aa ab)));
QAddr = λa.λb.a (λaa.λab.b (λba.λbb.Q (ZAdd (ZMul aa bb) (ZMul ba ab)) (ZMul ab bb)));
QMulr = λa.λb.a (λaa.λab.b (λba.λbb.Q (ZMul aa ba) (ZMul ab bb)));
QNegr = λa.a (λaa.λab.Q (ZNeg aa) ab);
QInvr = λa.a (λaa.λab.Q ab aa);
QAdd = λa.λb.QNorm (QAddr a b);
QMul = λa.λb.QNorm (QMulr a b);
QNeg = λa.QNorm (QNegr a);
QInv = λa.QNorm (QInvr a);
QSub = λa.λb.QAdd a (QNeg b);
QDiv = λa.λb.QMul a (QInv b);
QNum = λa.a (λaa.λab.aa);
QDen = λa.a (λaa.λab.ab);
QLt = λa.λb.a (λaa.λab.b (λba.λbb.ZLt (ZMul aa bb) (ZMul ba ab)));
QOfZ = λa.Q a (I Pos N1);
QAbs = λa.a (λaa.λab.Q (I Pos (ZMag aa)) ab);
```

## 10. Approaching a Rational Number

For a rational target $q$ and a generation record $G(q,b)$ approaching it, we give a finite error guarantee and examine common subsequences. To compare at a fixed index we use the step size $1/(n+1)$ and its corresponding symbol $\varepsilon$. We preserve the coefficient $b$ by defining the map $\varphi$.

### 10.1 Generation records and a finite error guarantee

For rational parameters $q,b\in\mathsf{Q}$, a **generation record** $G(q,b)$ is a finite piece of data that, for each iteration count $n\in\mathsf{N}$, returns the rational response

$$
Q_{q,b}(n) := q + \frac{b}{n+1}
$$

The Stage 1 constructor is `G q b` and the response function is `GResp`. The theorems `G.resp.pos` and `G.resp.neg` show that if $b>0$ the value at every stage is greater than $q$, and if $b<0$ it is less than $q$. Since $1/(n+2)<1/(n+1)$, the values decrease monotonically in the first case and increase monotonically in the second. If $b=0$ the response at every stage is $q$.

**Proposition 10.1 (Finite error guarantee).** Given rationals $q,b,\delta$ in normal form with $\delta>0$, the witness function $\operatorname{GN}(b,\delta)$ computes the natural number $N = \lceil |b|/\delta \rceil$ in finitely many steps. For every $n\ge N$ we have

$$
\bigl|Q_{q,b}(n) - q\bigr| < \delta
$$



**Proof.** Write $b=Q(p_b,q_b)$ and $\delta=Q(p_\delta,q_\delta)$ with $q_b,p_\delta,q_\delta>0$. The inequality $|Q_{q,b}(n)-q| = |b|/(n+1) < \delta$ is equivalent to the natural number inequality $|p_b|q_\delta < q_b p_\delta (n+1)$. Put $A=|p_b|q_\delta$ and $D=q_b p_\delta \ge 1$, and take the quotient rounded up, $N = \operatorname{NDiv}(A+(D\mathbin{\dot{-}}1),\,D)$. The division identity $A+(D-1) = ND + r$ with $0\le r \le D-1$ gives $A \le ND$. Thus for any $n\ge N$ we have $A \le ND \le nD < (n+1)D$. □ (Stage 1, `S1.Ch10`. For Stage 2, see `B.Ch10` in Companion Paper II [2].)

### 10.2 A common subsequence for approaches from the same side

Let $n=0$ be the initial stage. Compare $A_n=1/(n+1)$ and $B_n=2/(n+1)$ at the same index $n$. We have $B_n=2A_n$. Yet we also have $B_{2n+1}=2/(2n+2)=A_n$. The difference between the two equalities lies in the index of $B$. Let us find such coincidences in general.

**Proposition 10.2 (A common subsequence by a finite change of indices).** Let $q,b,c$ be rationals in normal form, with $b,c$ both nonzero and of the same sign. From the reduced representation of the ratio $b/c$ we can compute positive natural numbers $r=\operatorname{GR2}(b,c)$ and $s=\operatorname{GS}(b,c)$ in finitely many steps such that, for every positive natural number $t\ge 1$, we have

$$
Q_{q,b}(rt - 1) = Q_{q,c}(st - 1)
$$



**Proof.** Since $b,c$ have the same sign, $b/c > 0$. Its reduced normal form gives positive natural numbers $r,s$ with $b/c = r/s$. Thus $bs = cr$. For an arbitrary $t\ge 1$, the left side is $q + b/(rt) = q + bs/(rst)$ and the right side is $q + c/(st) = q + cr/(rst)$. Since $bs=cr$, the rationals on the two sides have identical normal forms. In `G.common` the sign condition is expressed by $c\ne 0$ and $b/c>0$, and a positive $t$ is supplied as the successor of a natural number. □ (Stage 1, `S1.Ch10`. For Stage 2, see `B.Ch10` in Companion Paper II [2].)

### 10.3 The map $\varphi$ reads coefficients at a fixed choice of step size

Write the step size at stage $n$ as $t_n=1/(n+1)$. At every stage the response is $q+b t_n$. Instead of selecting a particular stage, let us replace $t_n$ by the symbol $\varepsilon$.

$$
\varphi\bigl(G(q,b)\bigr)=q+b\varepsilon.
$$

The right side can be represented by two rationals. We write the type of expressions with constant term $q$ and linear coefficient $b$ as $\mathsf{L}_{\mathsf Q}$. At Stage 1, `Phi (G q b)` returns `LinQ b q`. The constructor takes the coefficient first and the constant term second. Throughout, “linear expression” includes constants, so the degree is at most one.

**Proposition 10.3 (Preserving coefficients and recovering responses).** For rationals $q,b,r,c$ in normal form, $\varphi$ is computable in finitely many steps. Both of the following hold.

$$
\begin{aligned}
\varphi(G(q,b))=\varphi(G(r,c)) &\iff q=r\ \text{and}\ b=c,\\
\left.\varphi(G(q,b))\right|_{\varepsilon=t_n} &=Q_{q,b}(n).
\end{aligned}
$$

**Proof.** To compute $\varphi$, extract the two components and arrange them as a pair. Applying the projections `PhiSt` and `PhiCoeff` to both sides gives $q=r$ and $b=c$. Conversely, if the two components agree, so do the pairs. Using `PhiAt` to substitute $t_n$ yields $q+b t_n$, the response of Section 10.1. □ (Module `B.Ch10`, theorems `Phi.eq`, `Phi.eq.const`, `Phi.eq.coeff`, and `Phi.at`)

Substituting for $\varepsilon$ the value $0$ leaves $q$. We call this the **standard part** of the linear expression, $\operatorname{st}(q+b\varepsilon)=q$. The theorem `Phi.st` shows that extracting the constant term from the image gives the same result as applying `GLim` to the record to extract $q$. The error estimate in Proposition 10.1 shows that this $q$ is also the usual limit. In this sense $\operatorname{st}\circ\varphi=\lim$. Before taking the standard part, we can recover the response at any stage from the linear expression.

For instance, $G(0,1)$ and $G(0,2)$ map to $\varepsilon$ and $2\varepsilon$. Both have standard part $0$, but their linear coefficients are $1$ and $2$ respectively. In Section 11.3 we examine the effect of the change of indices in Proposition 10.2 on this coefficient.

### 10.4 Stage 1 definitions for Section 10 (`S1.Ch10`)

The 17 definitions in `S1.Ch10` include the response `GResp`, the error witness `GN`, the functions `GR2` and `GS` that compute the ratio for the common subsequence, the map `Phi` and its two projections, and substitution `PhiAt`. The function `GLim` extracts the target value $q$. In the next section we use `E` and `LSt` when the linear coefficient is restricted to integers.

```text
use S1.Ch09;
QOfN = λa.Q (I Pos a) (I Pos N1);
G = λa.λb.λk0.k0 a b;
GResp = λa.λb.a (λaa.λab.QAdd aa (QDiv ab (QOfN (S b))));
GN = λa.λb.a (λaa.λab.b (λba.λbb.NDiv (NAdd (NMul (ZMag aa) (ZMag bb)) (NSub (NMul (ZMag ab) (ZMag ba)) N1)) (NMul (ZMag ab) (ZMag ba))));
GR2 = λa.λb.ZMag (QNum (QDiv a b));
GS = λa.λb.ZMag (QDen (QDiv a b));
NMax = λa.λb.If (NLe a b) b a;
E = λa.λb.λk0.k0 a b;
LSt = λa.a (λaa.λab.ab);
QSgn = λa.If (QLt (Q (I Pos N0) (I Pos N1)) a) (I Pos N1) (If (QLt a (Q (I Pos N0) (I Pos N1))) (I Neg N1) (I Pos N0));
LinQ = λb.λq.λk.k b q;
Phi = λg.g (λq.λb.LinQ b q);
PhiSt = λx.x (λb.λq.q);
PhiCoeff = λx.x (λb.λq.b);
PhiAt = λx.λt.x (λb.λq.QAdd q (QMul b t));
GLim = λa.a (λaa.λab.aa);
LK = λa.a (λaa.λab.aa);
```

## 11. Linear Expressions in $\varepsilon$ and Their Arithmetic

We define order and addition on the linear expressions with rational coefficients in the image of $\varphi$ and study the subgroup in which the linear coefficient is an integer. We describe addition at a fixed step size and changes of step size, then show why multiplication requires higher-degree terms.

### 11.1 Rational and integer coefficients

In $\mathsf{L}_{\mathsf Q}$ we add constant terms together and linear coefficients together. To compare two expressions, first compare their constant terms. If these agree, compare the linear coefficients. In symbols,

$$
\begin{aligned}
(q+b\varepsilon)+(r+c\varepsilon)&=(q+r)+(b+c)\varepsilon,\\
-(q+b\varepsilon)&=-q-b\varepsilon,\\
q+b\varepsilon<r+c\varepsilon &\iff q<r\ \lor\ (q=r\land b<c).
\end{aligned}
$$

This is the **lexicographic order**. If $b>0$, then however small a positive rational $r$ we choose, $0<b\varepsilon<r$. In particular, $0<\varepsilon/2<\varepsilon$. The average of any two distinct linear expressions is again of this type and lies strictly between them.

Write $\mathsf{L}$ for the part in which the linear coefficient must be an integer. The expression $a+k\varepsilon$ is represented by a pair `E k a` with $k\in\mathsf{Z}$ and $a\in\mathsf{Q}$. The map `POfL` converts the integer $k$ to the rational $k/1$ and carries the same expression into $\mathsf{L}_{\mathsf Q}$. Within $\mathsf{L}$, no element lies strictly between $a+k\varepsilon$ and $a+(k+1)\varepsilon$. Its constant term would have to be $a$, and there is no integer strictly between $k$ and $k+1$. The restriction on the coefficient is what makes these elements adjacent.

### 11.2 Proof of the ordered additive group laws

**Theorem 11.1 (The ordered abelian group $\mathsf{L}$).** The structure $(\mathsf{L},+,0,<)$ is a totally ordered abelian group under addition. Translation preserves the order ($x<y \Rightarrow x+z < y+z$).

**Proof.** Associativity, commutativity, the additive identity $0+0\varepsilon$, and additive inverses follow component by component from the additive group laws of $\mathsf{Z}$ in the first component (Theorem 8.2) and $\mathsf{Q}$ in the second (Theorem 9.2). For irreflexivity, transitivity, trichotomy, and translation invariance of the lexicographic order, distinguish two cases. If the rational components differ, use the order laws of $\mathsf{Q}$. If they agree, use the order laws of $\mathsf{Z}$ on the integer components. □ (Stage 1, `S1.Ch11`. For Stage 2, see `B.Ch11` in Companion Paper II [2].)

The same proof works for $\mathsf{L}_{\mathsf Q}$, using the rational number laws in both components. The theorems `L.add.assoc` and `L.lt.trans` in Companion Paper II [2] concern integer linear coefficients. For the full range of rational coefficients we use the componentwise argument just given. The operations for integer coefficients are `LAdd2`, `LNeg`, `LSub`, and `LLt`. For rational coefficients they are `PAdd`, `PNeg`, `PSub`, and `PLt`. The theorems `L.no.half` and `Phi.ex.mid` bring out the difference between the types by asking the same question in each, whether we can solve $x+x=\varepsilon$.

### 11.3 Adding at the same stage and changing the index

Let $U=G(q,b)$ and $V=G(r,c)$. Adding the responses at the same stage $n$ gives $q+b t_n+r+c t_n=(q+r)+(b+c)t_n$. Thus, defining $U+V=G(q+r,b+c)$ gives

$$
\varphi(U+V)=(q+r)+(b+c)\varepsilon
             =\varphi(U)+\varphi(V).
$$

For a rational scalar $s$, the multiple $sU=G(sq,sb)$ likewise satisfies $\varphi(sU)=s\varphi(U)$ (`G.resp.add`, `Phi.add`, and `Phi.scale`). In particular, adding two copies of $A_n$ from Section 10 gives $B_n$. Thus $\varepsilon+\varepsilon=2\varepsilon$ agrees with the calculation at every stage.

When we read $B_{2n+1}$, however, the step size changes to $t_{2n+1}=t_n/2$. In the expression this amounts to replacing $\varepsilon$ by $\varepsilon/2$.

$$
2\varepsilon\ \longmapsto\ 2(\varepsilon/2)=\varepsilon.
$$

In general, multiplying the step size by $s$ amounts to the substitution $q+b\varepsilon\mapsto q+bs\varepsilon$. Multiplying the entire expression by $s$ also changes the constant term to $sq$. For example, starting with $1+2\varepsilon$, halving the step size gives $1+\varepsilon$, while halving the expression gives $1/2+\varepsilon$. The verifier calls the first operation `PRebase` and the second `PScale`. Returning to the notation of Proposition 10.2, from $b/c=r/s$ we get $b/r=c/s$. This equality expresses the agreement of the subsequences when we multiply their step sizes by $1/r$ and $1/s$ respectively.

Suppose we sent $A$ and $B$ to the same number $x$ solely because they share a subsequence, and also preserved addition. Then $x+x=x$. Subtracting $x$ from both sides gives $x=0$. The theorem `L.collapse.zero` specifies that the image $x$ is a positive element of $\mathsf{L}$ in normal form and derives a contradiction from equality of the two images and this additive identity. Thus to retain $\varepsilon>0$ we need to record the change of index in the expression.

### 11.4 Ratios of linear expressions are not closed under multiplication

What happens when we multiply linear expressions? The product of $\varepsilon$ and $\varepsilon$ corresponds to a record that returns $1/(n+1)^2$ at each stage. Could we represent it by allowing quotients of linear expressions?

**Proposition 11.2 (Failure of closure for ratios of linear expressions).** Squaring the ratio $\varepsilon/1$ gives $\varepsilon^2$, which cannot itself be expressed as a ratio of linear expressions. More precisely, the polynomial identity $\varepsilon^2 (b+l\varepsilon) = a+k\varepsilon$ has no solution in rationals $a,b\in\mathsf{Q}$ and integers $k,l\in\mathsf{Z}$ with $(b,l)\ne(0,0)$.

**Proof.** The left side expands to $0 + 0\varepsilon + b\varepsilon^2 + l\varepsilon^3$ and the right side to $a + k\varepsilon + 0\varepsilon^2 + 0\varepsilon^3$. Comparing coefficients degree by degree gives $b=0$ and $l=0$, contradicting the requirement of a nonzero denominator. □ (Stage 1, `S1.Ch11`. For Stage 2, see `B.Ch11` in Companion Paper II [2].)

The theorem `L.frac.not.closed` verifies the case of integer linear coefficients $k,l$. The same coefficient comparison works when $k,l$ range over the rationals. To keep multiplying, we need a representation that can accommodate degree two, degree three, and any higher degree we need.

### 11.5 Stage 1 definitions for Section 11 (`S1.Ch11`)

The 38 definitions in `S1.Ch11` cover sums and scalar multiples of generation records, operations on linear expressions with rational and integer coefficients, changes of step size, and the polynomial operations used in the next section. The function `PhiPoly` converts a linear expression to a coefficient list, and `PhiMul` returns the product of two linear expressions as a coefficient list.

```text
use S1.Ch10;
GAdd = λx.λy.x (λq.λb.y (λr.λc.G (QAdd q r) (QAdd b c)));
GScale = λs.λx.x (λq.λb.G (QMul s q) (QMul s b));
PAdd = λx.λy.x (λb.λq.y (λc.λr.LinQ (QAdd b c) (QAdd q r)));
PNeg = λx.x (λb.λq.LinQ (QNeg b) (QNeg q));
PSub = λx.λy.PAdd x (PNeg y);
PScale = λs.λx.x (λb.λq.LinQ (QMul s b) (QMul s q));
PRebase = λs.λx.x (λb.λq.LinQ (QMul b s) q);
PEq = λx.λy.x (λb.λq.y (λc.λr.If (QEqv q r) (QEqv b c) N1));
PLt = λx.λy.x (λb.λq.y (λc.λr.If (QEqv q r) (QLt b c) (QLt q r)));
POfL = λx.x (λk.λa.LinQ (QOfZ k) a);
LAdd2 = λa.λb.a (λaa.λab.b (λba.λbb.E (ZAdd aa ba) (QAdd ab bb)));
LNeg = λa.a (λaa.λab.E (ZNeg aa) (QNeg ab));
LSub = λa.λb.LAdd2 a (LNeg b);
LEqv = λa.λb.a (λaa.λab.b (λba.λbb.NAdd (ZEq aa ba) (QEqv ab bb)));
LLt = λa.λb.a (λaa.λab.b (λba.λbb.NMul (QLt ab bb) (NAdd (QEqv ab bb) (ZLt aa ba))));
LIsnf = λa.a (λaa.λab.NAdd (ZEq (ZNm aa) aa) (QIsnf ab));
QN = λk0.λk1.k0;
QC = λa.λb.λk0.λk1.k1 a b;
MCons = λa.λb.b (If (ZEq (QNum a) (I Pos N0)) QN (QC a QN)) (λba.λbb.QC a (QC ba bb));
MIsnf = Y (λq.λa.a N0 (λaa.λab.ab (NAdd (QIsnf aa) (NSub N1 (ZEq (QNum aa) (I Pos N0)))) (λaba.λabb.NAdd (QIsnf aa) (q (QC aba abb)))));
MAdd = Y (λq.λa.λb.a b (λaa.λab.b (QC aa ab) (λba.λbb.MCons (QAdd aa ba) (q ab bb))));
MSmul = Y (λq.λa.λb.b QN (λba.λbb.MCons (QMul a ba) (q a bb)));
MShift = λa.a QN (λaa.λab.QC (Q (I Pos N0) (I Pos N1)) (QC aa ab));
MMul = Y (λq.λa.λb.a QN (λaa.λab.MAdd (MSmul aa b) (MShift (q ab b))));
QLnZero = QN;
QLnOne = QC (Q (I Pos N1) (I Pos N1)) QN;
SQLnGet = Y (λq.λr.λi.r QLnZero (λa.λs.i a (λk.q s k)));
SQLnEvM = Y (λq.λr.λm.m QLnOne (λi.λx.MMul (SQLnGet r i) (q r x)));
SQLnEvP = Y (λq.λr.λp.p QLnZero (λm.λx.MAdd (SQLnEvM r m) (q r x)));
SQLnEval = Y (λq.λr.λe.e (λi.SQLnGet r i) (λa.λb.MAdd (q r a) (q r b)) (λa.λb.MMul (q r a) (q r b)) QLnZero QLnOne);
MEq = Y (λq.λa.λb.a (b N0 (λba.λbb.N1)) (λaa.λab.b N1 (λba.λbb.If (QEqv aa ba) (q ab bb) N1)));
MCoef = Y (λq.λa.λb.a (Q (I Pos N0) (I Pos N1)) (λaa.λab.b aa (λbp.q ab bp)));
F = λa.λb.λk0.k0 a b;
FEqv = λa.λb.a (λaa.λab.b (λba.λbb.MEq (MMul aa bb) (MMul ba ab)));
FMul = λa.λb.a (λaa.λab.b (λba.λbb.F (MMul aa ba) (MMul ab bb)));
MOfL = λa.a (λaa.λab.MCons ab (MCons (QOfZ aa) QN));
PhiPoly = λx.x (λb.λq.MCons q (MCons b QN));
PhiMul = λx.λy.MMul (PhiPoly x) (PhiPoly y);
```

## 12. M-Polynomials and the Field $\mathsf{F}_\varepsilon$ of Finite Rational Expressions

In response to Proposition 11.2 we construct, in the indeterminate $\varepsilon$, the polynomial ring $\mathsf{M}$ over the rationals and its field of fractions, the **field of finite rational expressions** $\mathsf{F}_\varepsilon$. We prove the field laws, uniqueness of normal forms, the ordered field laws, the homomorphism property of the standard part, and $\sqrt{2}\notin\mathsf{F}_\varepsilon$ (Theorem 12.1 through Proposition 12.5).

### 12.1 M-polynomials $\mathsf{M}$

An **M-polynomial** $P(\varepsilon) = c_0 + c_1\varepsilon + \cdots + c_d\varepsilon^d$ is represented by a list of rationals in normal form starting with the constant coefficient. The empty list `QN` represents the zero polynomial $0$, and `QC c rest` represents $c + \varepsilon\cdot\text{rest}$. For a nonzero polynomial we require a nonzero leading coefficient (normal form test `MIsnf`). The function `MCons` prepends a new low-degree coefficient to a list in normal form. Only when prepending zero to the empty list does it drop that coefficient and return the empty list. With addition `MAdd`, subtraction `MSub`, and multiplication `MMul`, the ring $\mathsf{M}$ is an integral domain, a commutative ring without zero divisors. Indeed, the product of the leading coefficients of two nonzero polynomials is nonzero in $\mathsf{Q}$, so $PQ\ne 0$.

**From linear expressions to polynomials.** Multiplying two responses at the same $t_n$ gives

$$
(q+b t_n)(r+c t_n)=qr+(qc+br)t_n+bc\,t_n^2.
$$

Replacing $t_n$ by $\varepsilon$ gives an expression with the same constant term $qr$, linear coefficient $qc+br$, and quadratic coefficient $bc$. In `B.Ch12` the theorems `Phi.mul.c0`, `Phi.mul.c1`, and `Phi.mul.c2` check these coefficients individually. For example, in $(1+\varepsilon)(1-\varepsilon)=1-\varepsilon^2$ the linear term vanishes. The surviving quadratic term tells us how the product differs from $1$.

More generally, for $P(X)=\sum_{j=0}^d c_jX^j$, write the record that at stage $n$ returns $P(t_n)$ as $[P(t_n)]_n$. We use exactly this finite coefficient list to define

$$
\varphi_t\bigl([P(t_n)]_n\bigr)=P(\varepsilon_t)
$$

The subscript $t$ indicates our choice of step size. For $t_n=1/(n+1)$ we use the symbol $\varepsilon$ as in Section 10. Addition of lists coefficient by coefficient and multiplication by convolution show that this correspondence preserves addition and multiplication. We remove trailing zeros but retain internal zeros to keep track of degrees.

### 12.2 Fractions and the field $\mathsf{F}_\varepsilon$

Pair a numerator $P\in\mathsf{M}$ with a nonzero denominator $Q\in\mathsf{M}\setminus\{0\}$. These pairs $F(P,Q)$ (validity condition `FOk`) represent elements of the **field of finite rational expressions** $\mathsf{F}_\varepsilon$. Define equality $F(P_1,Q_1)\equiv_{\mathsf{F}} F(P_2,Q_2)$ (`FEqv`) by equality of polynomial cross products $P_1 Q_2 = P_2 Q_1$. We define the arithmetic operations by

$$
\frac{P_1}{Q_1}+\frac{P_2}{Q_2} := \frac{P_1 Q_2 + P_2 Q_1}{Q_1 Q_2},\quad
\frac{P_1}{Q_1}\cdot\frac{P_2}{Q_2} := \frac{P_1 P_2}{Q_1 Q_2},\quad
-\frac{P}{Q} := \frac{-P}{Q},\quad
\left(\frac{P}{Q}\right)^{-1} := \frac{Q}{P}\;(P\ne 0)
$$

The corresponding functions are `FAdd, FMul, FNeg, FInv, FSub, FDiv`.

**Theorem 12.1 (The field $\mathsf{F}_\varepsilon$ and its embeddings).** The structure $(\mathsf{F}_\varepsilon,+,\cdot,0,1)$ is a field. The composite $\mathsf{Q}\to\mathsf{M}\to\mathsf{F}_\varepsilon$ through the constant polynomials is injective and preserves zero, one, and all four arithmetic operations, with division restricted to nonzero divisors. The map $\mathsf{L}\to\mathsf{M}\to\mathsf{F}_\varepsilon$ given by $a+k\varepsilon \mapsto (a+k\varepsilon)/1$ is injective and preserves zero and addition.

**Proof.** Since $\mathsf{M}$ is an integral domain, the product $Q_1 Q_2$ of nonzero denominators is nonzero. Equality of cross products is an equivalence relation compatible with the arithmetic operations. We can use the ring expression check `CQLn.same` for the polynomial identities obtained by clearing denominators. For inverses we establish two facts. If the numerator is nonzero, interchanging numerator and denominator leaves a nonzero denominator (`F.ok.inv`). Also, the product of the original and interchanged representations has the same cross products as a representation of $1$ (`F.mul.inv`). Only with both facts in hand can we say that the product equals $1$ as an element of the field.

A constant polynomial lets us recover its constant term. If two representations with denominator $1$ are equal, comparing cross products shows that their numerators are equal. Thus $\mathsf{Q}\to\mathsf{M}$ and $\mathsf{M}\to\mathsf{F}_\varepsilon$ are both injective.

Both maps preserve sums, products, and $0,1$, so they also preserve additive inverses. Write $\iota$ for the composite. Let $a,b\in\mathsf{Q}$ with $b\ne 0$. Then in $\mathsf{F}_\varepsilon$ we have $\iota(b)\iota(b^{-1})=\iota(1)=1$. Uniqueness of the inverse gives $\iota(b^{-1})=\iota(b)^{-1}$, whence $\iota(a/b)=\iota(a)/\iota(b)$. Here the elements we invert are rational numbers and their images. For example, $\varepsilon$ has an inverse in the field of fractions, but for every polynomial $P$ the constant term of $\varepsilon P$ is zero. Thus the indeterminate has no inverse in the polynomial ring.

For the map from $\mathsf{L}$, the constant and linear coefficients of $a+k\varepsilon$ recover $a,k$. Addition is coefficientwise, so this map too is injective and preserves zero and addition. □ (Stage 1, `S1.Ch11` and `S1.Ch12`. For Stage 2, see `B.Ch11` and `B.Ch12` in Companion Paper II [2].)

**Embedding the linear expressions obtained from $\varphi$.** The same argument works if we allow the integer $k$ to be replaced by a rational $b$. In $\mathsf{L}_{\mathsf Q}$, map $q+b\varepsilon$ to the polynomial with constant term $q$, linear coefficient $b$, and all higher coefficients zero, and give it denominator $1$. Both coefficients can be recovered, so the map is injective. It preserves componentwise addition and rational scalar multiplication. Indeed, multiplication by the constant polynomial $s$ changes the two coefficients to $sq,sb$ respectively (`M.ofQ.smul`, `M.coef.smul`). When $b$ is an integer this agrees with the embedding of Theorem 12.1 (`Phi.poly.zero`, `Phi.poly.one`, `Phi.poly.add`, `Phi.poly.L`, `F.ofM.inj`).

### 12.3 The Euclidean algorithm for polynomials and unique normal forms

Here $P,Q$ are coefficient lists in normal form with $Q\ne0$. We use polynomial long division over the rationals `MDv` (for $B\ne 0$ it gives $A = QB + R$ with $R=0$ or $\deg R < \deg B$), the extended Euclidean algorithm `MEus`, and scaling to leading coefficient $1$ by `MMon`. Together these give a way to compute the monic greatest common divisor $\gcd(P,Q)$ and, for the Bézout identity $UP+VQ=\gcd(P,Q)$, polynomials $U,V$ satisfying it. The function is `MGcd`. Define normalization as follows. If the numerator is $0$, return $0/1$. Otherwise divide $P,Q$ by $\gcd(P,Q)$ and then scale both so that the denominator has leading coefficient $1$ and is therefore monic. We denote this normalization by $\operatorname{FNorm}$.

**Theorem 12.2 (Uniqueness of normalization in $\mathsf{F}_\varepsilon$).** For valid fraction representations $x,y$, the result $\operatorname{FNorm}(x)$ is a reduced normal form with monic denominator equivalent to $x$, and $x\equiv_{\mathsf{F}} y \Longleftrightarrow \operatorname{FNorm}(x)=\operatorname{FNorm}(y)$, where the equality on the right is syntactic identity.

**Proof.** Follow the proof of Theorem 9.1, replacing the integers by the polynomial ring $\mathsf{M}$ and the requirement of a positive denominator by the requirement that the denominator have leading coefficient $1$ (be monic). Write $P_i,Q_i$ for the normalized numerators and denominators. Use `F.norm.bez` to obtain the Bézout identities $U_i P_i + V_i Q_i = 1$ for $i=1,2$. Together with $P_1 Q_2 = P_2 Q_1$, these yield $Q_1\mid Q_2$ and $Q_2\mid Q_1$. As both denominators are monic, $Q_1=Q_2$. Cancellation in an integral domain now gives $P_1=P_2$. □ (Stage 1, `S1.Ch12`. For Stage 2, see `B.Ch12` in Companion Paper II [2].)

#### Extending $\varphi$ to rational expressions with the same step size

Choose a step size rule $t$ for which each $t_n$ is computable as a positive rational. We also require that for any positive rational $\delta$, we can guarantee that for $n\ge N$ we have $t_n<\delta$ by computing a suitable $N$. Keep this rule fixed throughout the following discussion. The input is a finite representation consisting of $P,Q\in\mathsf{Q}[X]$ with $Q\ne0$. If at stage $n$ we have $Q(t_n)=0$, the value at that stage is undefined.

$$
\varphi_t\left(\left[\frac{P(t_n)}{Q(t_n)}\right]_n\right)
    =\frac{P(\varepsilon_t)}{Q(\varepsilon_t)}
    \in\mathsf Q(\varepsilon_t).
$$

**Why the choice of representation does not matter.** We identify two representations if, from some stage onward, both have defined values at every stage and those values agree. First write an arbitrary nonzero polynomial in the form

$$
R(X)=X^j(a_0+a_1X+\cdots+a_dX^d),\qquad a_0\ne0
$$

Let $C=\sum_{i=1}^d|a_i|$ and set $\delta=\min(1,|a_0|/(1+C))$. If $0<x<\delta$, then

$$
\left|\sum_{i=1}^d a_i x^i\right|\le Cx<|a_0|.
$$

Thus $R(x)$ has the sign of $a_0$ and is nonzero. Applying this estimate to $R=Q$ tells us that the denominator stays nonzero from some stage onward and lets us compute such a stage. Next consider the difference of the two cross products, $R=P_1Q_2-P_2Q_1$. If this polynomial is nonzero, the same estimate shows that from some stage onward the values must differ. If it is the zero polynomial, the values agree whenever both denominators are nonzero. Thus the identification above agrees exactly with equality of fractions in Section 12.2. □

It follows that for representations built with the same step size rule, $\varphi_t$ preserves all four operations and has the entire rational function field as its image. Division requires a nonzero divisor. Indeed, we can use the fraction formulas for addition and multiplication and interchange a nonzero numerator and denominator to take a reciprocal. Conversely, any $P(\varepsilon_t)/Q(\varepsilon_t)$ arises by generating the responses as above. Thus, after the identification just defined, $\varphi_t$ gives an isomorphism onto the rational function field. The input supplies $P,Q$ and the step size rule. The procedure makes no attempt to infer a rational expression from the first few terms of a sequence.

**A computational detail.** The function `PhiRat` normalizes a valid fraction representation. For linear expressions, `PhiDiv` converts the expressions to coefficient lists and passes them to `PhiCheck`. The latter function, `PhiCheck`, checks that the lists are in normal form and that the denominator is a nonzero polynomial. It wraps a successful result in `PhiSome` and returns `PhiNone` on failure. Both $\varepsilon/\varepsilon=1$ and $1/\varepsilon$ are well defined.

In `B.Ch12`, the theorems `Phi.rat.cong` and `Phi.rat.reflect` verify the two directions of the equivalence between agreement of cross products and agreement of normal forms. The theorems `Phi.rat.add`, `Phi.rat.neg`, `Phi.rat.mul`, and `Phi.rat.inv` verify compatibility of normalization with the operations. The estimate above using $\delta$ for an arbitrary admissible step size rule is a proof in prose. Section 17.3 discusses what to check when substituting the step size at a particular stage.

In Section 19 we use $1/(n+1)$ and $10^{-n}$ together. The question will be what relative sizes of the two steps allow the same proof to extend to two variables.

### 12.4 An ordered field with $\varepsilon$ as a positive infinitesimal

For a nonzero polynomial $P(\varepsilon)=c_\nu\varepsilon^\nu + c_{\nu+1}\varepsilon^{\nu+1}+\cdots$ with $c_\nu\ne 0$, define the **least nonzero degree** $\nu(P):=\nu$ (`MNu`) and the **first nonzero coefficient** $c_0(P):=c_\nu$ (`MC0`), reading from low degrees to high. For the zero polynomial set the value of `MC0` to $0$. Since $\varepsilon$ represents a sufficiently small positive quantity, the lowest-degree nonzero term $c_\nu\varepsilon^\nu$ governs the sign of the polynomial. For $x=F(P,Q)$, we therefore define its sign $\operatorname{FSgn}(x)$ to be $\operatorname{sgn}(c_0(P))\cdot\operatorname{sgn}(c_0(Q))$ and set $x<y :\Longleftrightarrow \operatorname{FSgn}(y-x)=1$ (`FLt`).

**Theorem 12.3 (Order, infinitesimals, and infinite elements in $\mathsf{F}_\varepsilon$).** The order $<$ defined above is independent of the representation chosen for a given value, and $(\mathsf{F}_\varepsilon,+,\cdot,0,1,<)$ is an ordered field. The embeddings $\mathsf{Q}\hookrightarrow\mathsf{F}_\varepsilon$ and $\mathsf{L}\hookrightarrow\mathsf{L}_{\mathsf Q}\hookrightarrow\mathsf{F}_\varepsilon$ preserve order. For every positive rational $r>0$ we have

$$
0 < \varepsilon < r,\qquad \frac{1}{r} < \varepsilon^{-1}
$$



To see why order is preserved, consider the sign of the difference of two linear expressions. If their constant terms differ, that difference determines the sign. Otherwise the difference of their linear coefficients determines it. This is exactly the comparison of Section 11.1. The theorem `M.ofL.lt` verifies the case of integer coefficients, and we use the same coefficient comparison for rational coefficients. The theorem `F.eps.inv.large` shows that every rational in normal form is less than $\varepsilon^{-1}$. In the display above we chose $1/r$ as that rational.

**Proof.** For nonzero polynomials $A,B$, multiplying their lowest-degree terms gives $\nu(AB)=\nu(A)+\nu(B)$ and $c_0(AB)=c_0(A)c_0(B)$. Hence if $P_1 Q_2 = P_2 Q_1$, the two values of $\operatorname{FSgn}$ agree, and products of positive elements are positive. To add two positive elements, change the signs of numerator and denominator together where necessary so that the first nonzero coefficient of each denominator is positive (`F.fix.den`). The first nonzero coefficients of the numerators are then positive as well. Write the numerator over a common denominator as $A+B$. If $\nu(A)<\nu(B)$, then $c_0(A+B)=c_0(A)$, and similarly with the terms interchanged. If $\nu(A)=\nu(B)$ and $c_0(A),c_0(B)>0$, then $c_0(A+B)=c_0(A)+c_0(B)>0$. Thus a sum of positive elements is positive, and all the ordered field axioms follow. Moreover, the lowest-degree term of $r-\varepsilon = r - 1\cdot\varepsilon$ is the constant $r>0$, so $0<\varepsilon<r$. □ (Stage 1, `S1.Ch12`. For Stage 2, see `B.Ch12` in Companion Paper II [2].)

### 12.5 Valuation $v(x)$, finite part $\mathsf{O}_\varepsilon$, and standard part $\operatorname{st}$

For a nonzero element $x=F(P,Q)$, the power of $\varepsilon$ that describes its order of magnitude has integer exponent $v(x):=\nu(P)-\nu(Q)\in\mathsf{Z}$ (`FV`).
- $v(x) > 0$ (or $x=0$) gives an infinitesimal, for example $\varepsilon, \varepsilon^2$.
- $v(x) = 0$ gives a finite element distinct from $0$ and from every infinitesimal, for example $2+3\varepsilon, 1/(1+\varepsilon)$.
- $v(x) < 0$ gives an element of infinite magnitude, for example $\varepsilon^{-1}$.

On a valid representation $x=F(P,Q)$, the test `FFin` returns true immediately if $P=0$. If $P\ne0$ it tests $\nu(Q)\le\nu(P)$, equivalently $v(x)\ge0$. In $\mathsf{F}_\varepsilon$ we call the collection of elements passing this test the **finite part** $\mathsf{O}_\varepsilon$. For $x\in\mathsf{O}_\varepsilon$ we extract the rational value at degree $\varepsilon^0$ by the **standard part** map $\operatorname{st}:\mathsf{O}_\varepsilon\to\mathsf{Q}$ (`FSt`). This is the ratio of the constant terms after removing the common power $\varepsilon^{\nu(Q)}$ from numerator and denominator. The presence of $\varepsilon^{-1}$ prevents any multiplicative extension of the standard part to all of $\mathsf{F}_\varepsilon$. Indeed, if $\operatorname{st}(\varepsilon^{-1})=q\in\mathsf{Q}$ we would have $1=\operatorname{st}(\varepsilon\cdot\varepsilon^{-1})=0\cdot q=0$.

**Theorem 12.4 (The finite part and the standard part homomorphism).** The finite part $\mathsf{O}_\varepsilon$ is a subring containing $0,1$ and closed under addition, subtraction, and multiplication. The map $\operatorname{st}:\mathsf{O}_\varepsilon\to\mathsf{Q}$ is a ring homomorphism preserving the identity $1$. Also, if $u\in\mathsf{O}_\varepsilon$ satisfies $\operatorname{st}(u)\ne 0$ (equivalently, $u\ne0$ and $v(u)=0$), then $u^{-1}\in\mathsf{O}_\varepsilon$ and $\operatorname{st}(u^{-1})=\operatorname{st}(u)^{-1}$.

**Proof.** We have $\nu(A+B)\ge\min(\nu(A),\nu(B))$ when $A,B,A+B$ are nonzero. The inequality is strict when the lowest-degree terms cancel. If the sum is zero, it belongs to $\mathsf{O}_\varepsilon$. Together with $\nu(AB)=\nu(A)+\nu(B)$, this shows that $\mathsf{O}_\varepsilon$ is closed under sums and products. Remove the lowest power $\varepsilon^{\nu(Q)}$ of the denominator from numerator and denominator alike. The new denominator has nonzero constant term, the first nonzero coefficient of the original denominator. Since evaluation at the constant term $P\mapsto P(0)$ is a ring homomorphism, we obtain $\operatorname{st}(x+y)=\operatorname{st}(x)+\operatorname{st}(y)$ and $\operatorname{st}(xy)=\operatorname{st}(x)\operatorname{st}(y)$. Negation leaves the positions of the nonzero coefficients unchanged, and the standard parts of $0,1$ are $0,1$ respectively. Finally, if $\operatorname{st}(u)\ne0$, both constant terms are nonzero after the common power has been removed. Interchanging numerator and denominator still gives a finite element and replaces the ratio of constant terms by its reciprocal. □ (For finiteness and standard part, see `B.Ch12`. For the two inverse identities, see the module `B.Ch17` on normal forms, theorems `FN.fin.inv` and `FN.st.inv`.)

**Standard part and ordinary limit.** Return to the step size rule $t$ fixed in Section 12.3. If $x=\varphi_t([R(t_n)]_n)$ is finite, cancellation of a common power lets us write $R=P/Q$ with $Q(0)\ne0$. Set $c=P(0)/Q(0)=\operatorname{st}(x)$. However small a positive rational $\delta$ we choose, the two expressions

$$
\delta+(R(X)-c),\qquad \delta-(R(X)-c)
$$

both take at $X=0$ the positive value $\delta$. Applying the sign estimate from Section 12.3 to the numerators and denominators gives a computable stage from which both expressions stay positive. At and beyond that stage, $|R(t_n)-c|<\delta$. In this way we can recover the ordinary limit from a finite image.

Conversely, suppose $v(x)<0$. For any positive rational $M$, the lowest-degree term of $R(X)^2-M^2$ is the same as that of $R(X)^2$, and its coefficient is positive. The same estimate gives $|R(t_n)|>M$ from some stage onward. For instance, the image of $1/t_n$, namely $1/\varepsilon_t$, has no standard part.

### 12.6 Limits of representation in $\mathsf{F}_\varepsilon$ ($x^2=2$ and $x^2=\varepsilon$)

**Proposition 12.5 (Nonexistence of $\sqrt{2}$).** In $\mathsf{F}_\varepsilon$ there is no solution to $x^2=2$, that is, no element $x$ satisfying the equation. Likewise no element satisfies $x^2=\varepsilon$.

**Proof.** Suppose $x^2=2$ holds for some $x\in\mathsf{F}_\varepsilon$. Then $2v(x)=v(x^2)=v(2)=0$ implies $v(x)=0$, so $x\in\mathsf{O}_\varepsilon$. Taking standard parts on both sides by Theorem 12.4 gives $\operatorname{st}(x)^2 = \operatorname{st}(2) = 2$. Thus the rational $r=\operatorname{st}(x)=p/q$ with $\gcd(|p|,q)=1$ would satisfy $p^2=2q^2$. This forces both $p$ and $q$ to be even, contradicting coprimality. Also, if $x^2=\varepsilon$ then $2v(x)=v(\varepsilon)=1$, but no integer doubles to $1$. Hence no such valuation $v(x)$ exists. □ (Stage 1, `S1.Ch12`. For Stage 2, see `B.Ch12` in Companion Paper II [2].)

The theorem `F.no.sqrt2` in Companion Paper II [2] uses another short proof. Write $x=P/Q$. Then $P^2=2Q^2$ and both $P,Q$ are nonzero. Denote their leading coefficients by $p,q$ respectively. We get $p^2=2q^2$, making the rational $p/q$ a square root of $2$. This reduces the question to the same problem over the rationals as the proof using standard parts.

### 12.7 Stage 1 definitions for Section 12 (`S1.Ch12`)

The 74 definitions in `S1.Ch12` include polynomial long division, the extended Euclidean algorithm, and scaling to monic form. They cover arithmetic in $\mathsf{F}_\varepsilon$, normalization, order, valuation, the finiteness test, and standard part. They also include `PhiRat`, `PhiNone`, `PhiSome`, `PhiCheck`, and `PhiDiv`.

```text
use S1.Ch11;
QRnZero = Q (I Pos N0) (I Pos N1);
QRnOne = Q (I Pos N1) (I Pos N1);
SQRnGet = Y (λq.λr.λi.r QRnZero (λa.λs.i a (λk.q s k)));
SQRnEvM = Y (λq.λr.λm.m QRnOne (λi.λx.QMul (SQRnGet r i) (q r x)));
SQRnEvP = Y (λq.λr.λp.p QRnZero (λm.λx.QAdd (SQRnEvM r m) (q r x)));
SQRnEval = Y (λq.λr.λe.e (λi.SQRnGet r i) (λa.λb.QAdd (q r a) (q r b)) (λa.λb.QMul (q r a) (q r b)) QRnZero QRnOne);
QD = λa.λb.QAdd a (QNeg b);
MNeg = Y (λq.λa.a QN (λaa.λab.QC (QNeg aa) (q ab)));
MSub = λa.λb.MAdd a (MNeg b);
MD = λa.λb.MAdd a (MNeg b);
QLnPos = λx.x;
QLnNeg = λx.QLnZero;
CQLnGetR = Y (λq.λr.λi.r QLnZero (λa.λs.i a (λk.q s k)));
CQLnEvalR = Y (λq.λr.λe.e (λi.CQLnGetR r i) (λa.λb.MAdd (q r a) (q r b)) (λa.λb.MMul (q r a) (q r b)) (λa.MNeg (q r a)) QLnZero QLnOne);
CQLnSpl = Y (λq.λr.r Nil (λa.λs.Cons (QLnPos a) (Cons (QLnNeg a) (q s))));
MLen = Y (λq.λa.a N0 (λaa.λab.S (q ab)));
MLc = Y (λq.λa.a (Q (I Pos N0) (I Pos N1)) (λaa.λab.ab aa (λaba.λabb.q (QC aba abb))));
MDeg = λa.NPred (MLen a);
MCs = Y (λq.λa.λb.λc.λd.c (QMul (MCoef a N0) (MCoef b d)) (λcp.QAdd (q a b cp d) (QMul (MCoef a (S cp)) (MCoef b (NSub d (S cp))))));
FOk = λa.a (λaa.λab.NAdd (NAdd (MIsnf aa) (MIsnf ab)) (NSub N1 (MEq ab QN)));
FAdd = λa.λb.a (λaa.λab.b (λba.λbb.F (MAdd (MMul aa bb) (MMul ba ab)) (MMul ab bb)));
FNeg = λa.a (λaa.λab.F (MNeg aa) ab);
FInv = λa.a (λaa.λab.F ab aa);
FSub = λa.λb.FAdd a (FNeg b);
FDiv = λa.λb.FMul a (FInv b);
MOfQ = λa.MCons a QN;
MShiftn = Y (λq.λa.λb.a b (λap.MShift (q ap b)));
MMono = λa.λb.MShiftn b (MCons a QN);
MDt = λa.λb.MMono (QDiv (MLc a) (MLc b)) (NSub (MLen a) (MLen b));
MP = λa.λb.λk0.k0 a b;
QPQ = λa.a (λaa.λab.aa);
QPR = λa.a (λaa.λab.ab);
MDvadd = λa.λb.b (λba.λbb.MP (MAdd a ba) bb);
MDvs = Y (λq.λa.λb.λc.c (MP QN a) (λcp.If (NLt (MLen a) (MLen b)) (MP QN a) (MDvadd (MDt a b) (q (MSub a (MMul (MDt a b) b)) b cp))));
MDv = λa.λb.MDvs a b (S (NSub (MLen a) (MLen b)));
GC = λa.λb.λc.λd.λe.λk0.k0 a b c d e;
G5G = λa.a (λaa.λab.λac.λad.λae.aa);
G5A = λa.a (λaa.λab.λac.λad.λae.ab);
G5B = λa.a (λaa.λab.λac.λad.λae.ac);
G5U = λa.a (λaa.λab.λac.λad.λae.ad);
G5V = λa.a (λaa.λab.λac.λad.λae.ae);
G5Nf = λa.a (λaa.λab.λac.λad.λae.NAdd (NAdd (NAdd (NAdd (MIsnf aa) (MIsnf ab)) (MIsnf ac)) (MIsnf ad)) (MIsnf ae));
MEustep = λa.λb.a (λaa.λab.b (λba.λbb.λbc.λbd.λbe.GC ba (MAdd (MMul aa bb) bc) bb be (MSub bd (MMul be aa))));
MEus = Y (λq.λa.λb.λc.c (GC a (QC (Q (I Pos N1) (I Pos N1)) QN) QN (QC (Q (I Pos N1) (I Pos N1)) QN) QN) (λcp.If (MEq b QN) (GC a (QC (Q (I Pos N1) (I Pos N1)) QN) QN (QC (Q (I Pos N1) (I Pos N1)) QN) QN) (MEustep (MDv a b) (q b (QPR (MDv a b)) cp))));
MMon = λa.a (λaa.λab.λac.λad.λae.GC (MMul (MOfQ (QInv (MLc aa))) aa) (MMul (MOfQ (MLc aa)) ab) (MMul (MOfQ (MLc aa)) ac) (MMul (MOfQ (QInv (MLc aa))) ad) (MMul (MOfQ (QInv (MLc aa))) ae));
MGcd = λa.λb.MMon (MEus a b (S (MLen b)));
FNum = λa.a (λaa.λab.aa);
FDen = λa.a (λaa.λab.ab);
FNstep = λa.a (λaa.λab.λac.λad.λae.F (MMul (MOfQ (QInv (MLc ac))) ab) (MMul (MOfQ (QInv (MLc ac))) ac));
FNorm = λa.a (λaa.λab.If (MEq aa QN) (F QN (QC (Q (I Pos N1) (I Pos N1)) QN)) (FNstep (MGcd aa ab)));
FBzstep = λa.a (λaa.λab.λac.λad.λae.MP (MMul (MOfQ (MLc ac)) ad) (MMul (MOfQ (MLc ac)) ae));
FNbz = λa.a (λaa.λab.If (MEq aa QN) (MP QN (QC (Q (I Pos N1) (I Pos N1)) QN)) (FBzstep (MGcd aa ab)));
MNu = Y (λq.λa.a N0 (λaa.λab.If (ZEq (QNum aa) (I Pos N0)) (S (q ab)) N0));
MC0 = Y (λq.λa.a (Q (I Pos N0) (I Pos N1)) (λaa.λab.If (ZEq (QNum aa) (I Pos N0)) (q ab) aa));
FSgn = λa.a (λaa.λab.ZMul (QSgn (MC0 aa)) (QSgn (MC0 ab)));
FLt = λa.λb.ZEq (FSgn (FSub b a)) (I Pos N1);
FFix = λa.a (λaa.λab.If (QLt (Q (I Pos N0) (I Pos N1)) (MC0 ab)) (F aa ab) (F (MNeg aa) (MNeg ab)));
MLt = λa.λb.FLt (F a (QC (Q (I Pos N1) (I Pos N1)) QN)) (F b (QC (Q (I Pos N1) (I Pos N1)) QN));
QRnPos = λx.x;
QRnNeg = λx.QRnZero;
CQRnGetR = Y (λq.λr.λi.r QRnZero (λa.λs.i a (λk.q s k)));
CQRnEvalR = Y (λq.λr.λe.e (λi.CQRnGetR r i) (λa.λb.QAdd (q r a) (q r b)) (λa.λb.QMul (q r a) (q r b)) (λa.QNeg (q r a)) QRnZero QRnOne);
CQRnSpl = Y (λq.λr.r Nil (λa.λs.Cons (QRnPos a) (Cons (QRnNeg a) (q s))));
FV = λa.a (λaa.λab.ZD (MNu aa) (MNu ab));
FFin = λa.a (λaa.λab.If (MEq aa QN) N0 (NLe (MNu ab) (MNu aa)));
MDrop = Y (λq.λa.λb.a b (λap.b QN (λba.λbb.q ap bb)));
FRed0 = λa.a (λaa.λab.F (MDrop (MNu ab) aa) (MDrop (MNu ab) ab));
FSt0 = λa.a (λaa.λab.QDiv (MCoef aa N0) (MCoef ab N0));
FSt = λa.FSt0 (FRed0 a);
PhiRat = λx.FNorm x;
PhiNone = λn.λs.n;
PhiSome = λx.λn.λs.s x;
PhiCheck = λx.If (FOk x) (PhiSome (PhiRat x)) PhiNone;
PhiDiv = λx.λy.PhiCheck (F (PhiPoly x) (PhiPoly y));
```

## 13. Adjoining the Elements We Need — Minimality and the Extension $\mathsf{T}$

First we show in what sense the smallest ordered field containing $\mathsf{Q}$ and $\mathsf{L}$ is precisely $\mathsf{F}_\varepsilon$ (Theorem 13.1). By Proposition 12.5, $\mathsf{F}_\varepsilon$ has no solution of $x^2=2$. We adjoin a solution $\sigma$ in the form of a finite pair to construct an ordered field extension $\mathsf{T}=\mathsf{F}_\varepsilon(\sigma)$ (Theorem 13.2 and Corollary 13.3).

### 13.1 Conditional minimality of $\mathsf{F}_\varepsilon$

**Theorem 13.1 (Conditional minimality).** Suppose another system of representations $E$ has decidable equality and order, supports the four arithmetic operations, and satisfies the ordered field laws. Suppose an embedding $j:\mathsf{Q}\to E$ preserving arithmetic and an embedding $i:\mathsf{L}\to E$ preserving addition and strict order satisfy $i(0,a)=j(a)$. In $E$, let the image $i(\mathsf{L})$ generate a subfield $A$ under the four operations, excluding division by zero. Then there is a unique ordered field isomorphism sending $a+k\varepsilon$ to $i(k,a)$, namely $\Phi:\mathsf{F}_\varepsilon \xrightarrow{\sim} A$.

**Proof.** Put $e=i(1,0)$. Since $i$ preserves strict order, for every positive rational $r$ we have $0_E<e<j(r)$. Send the polynomial $P(\varepsilon)=\sum_m c_m\varepsilon^m$ to $\operatorname{ev}(P)=\sum_m j(c_m)e^m$. If $P\ne0$, factor out the power of lowest degree $\nu$ and write $P=\varepsilon^\nu(c_\nu+\varepsilon R)$. For the polynomial $R$, let the sum of the absolute values of its coefficients be $C$ and set $u=j(|c_\nu|/(2(C+1)))$. Since $0_E<e<1_E$, we have $|\operatorname{ev}(R)|\le j(C)$, and since $e<u$ we obtain
$$
|e\operatorname{ev}(R)|\le e\,j(C)<u\bigl(j(C)+1_E\bigr)=j(|c_\nu|/2).
$$
Consequently $\operatorname{ev}(P)$ has the sign of $c_\nu$. In particular, nonzero denominators remain nonzero. Thus $\Phi(P/Q)=\operatorname{ev}(P)\operatorname{ev}(Q)^{-1}$ is independent of the representation, is injective, and preserves arithmetic and order.

Preservation of addition gives $i(k,a)=j(a)+ke$. We can construct $\Phi(P/Q)$ from $i(\mathsf L)$. Conversely, take any expression built from $i(\mathsf L)$ without division by zero. Convert it to a fraction one operation at a time. Its value then lies in the image of $\Phi$. Thus the image is exactly $A$. Any isomorphism extending $i$ must send the coefficients and $\varepsilon$ to prescribed values. This in turn fixes the images of all polynomials and fractions. □ (Stage 1, `S1.Ch13`. For Stage 2, see `B.Ch13` and `B.Ch13.Assm` in Companion Paper II [2].)

The formal proof treats representations in which an affirmative equality test in $E$ licenses substitution by equality (`E.eq.sound`). The reciprocal procedure has a specified output type, and the inverse law applies only to nonzero elements. To prove that zero belongs to $E$, use membership of $1_E$ and closure under negation and addition, together with $1_E+(-1_E)=0_E$ (`E.zero.in`, Section 28.5). For uniqueness, assume that a candidate $\Psi$ gives the same value to equivalent fractions, preserves sums and products, and on $\mathsf L$ agrees with $i$. The proof derives $\Psi(x)=\Phi(x)$ for each valid fraction.

This minimality applies to the part generated from the image of $\mathsf L$ by the four operations. In Section 19 we go beyond rational expressions in $\varepsilon$ alone by specifying another step size $\eta$ that they cannot express. We then need a larger ordered field containing the original one as a subfield.

In $\mathsf{L}$, once the image of $\varepsilon$ has been fixed as $e$, the image of every linear expression with rational coefficients is also fixed by $a+b\varepsilon\mapsto j(a)+j(b)e$. Thus enlarging the starting point to $\mathsf{L}_{\mathsf Q}$ leaves the ordered field generated by the four operations unchanged.

### 13.2 An element whose square is $2$ in the ordered extension $\mathsf{T}$

Write a reduced fraction with monic denominator inside the constructor `FV2`. We use $\mathsf{FN}$ for the resulting type. In the formal language, `FN x` specifies the outer form and `FNNf x = N0` requires the contents to be in normal form. We impose both conditions and use `FNInv` for inverses only on nonzero elements. To work with solutions of $x^2=2$, take elements of $\mathsf{FN}$ in pairs $(a,b)$ (constructor `TP a b`, interpreted as $a+b\sigma$). This gives the type $\mathsf{T}$ with the following arithmetic.

$$
\begin{aligned}
(a,b) + (c,d) &:= (a+c,\,b+d),\qquad -(a,b) := (-a,\,-b),\\
(a,b)\cdot(c,d) &:= (ac + 2bd,\,ad + bc),\\
(a,b)^{-1} &:= \left(\frac{a}{a^2-2b^2},\,\frac{-b}{a^2-2b^2}\right)\quad\bigl((a,b)\ne(0,0)\bigr).
\end{aligned}
$$

The denominator in the inverse, $N(a,b):=a^2-2b^2$ (the norm `TN`), for $(a,b)\ne(0,0)$ can never be $0$. Proposition 12.5 guarantees this, since if $b\ne 0$ then $(a/b)^2\ne 2$. To make $\sigma=(0,1)$ the positive solution, we order the extension by assigning a pair $(a,b)$ its sign $\operatorname{TSgn}(a,b)$ according to the following rules.
- If $a,b$ are both positive or both negative, use their common sign. If exactly one is $0$, use the sign of the other. If both are $0$, return $0$.
- If $a>0, b<0$, use the sign of $a^2-2b^2$.
- If $a<0, b>0$, use the sign of $2b^2-a^2$.
Now define $x<y :\Longleftrightarrow \operatorname{TSgn}(y-x)=1$ (`TLt`).

**Theorem 13.2 (An ordered field extension by finite pairs).** The structure $(\mathsf{T},+,\cdot,(0,0),(1,0),<)$ is an ordered field. The embedding $\iota(a)=(a,0)$ is injective and preserves arithmetic and order. The element $\sigma=(0,1)$ satisfies $\sigma>0$ and $\sigma^2=(2,0)$ and lies outside $\iota(\mathsf{F}_\varepsilon)$.

**Proof.** Associativity and commutativity of addition and multiplication, and distributivity, hold as polynomial identities by the field laws of $\mathsf{FN}$. When $(a,b)\ne(0,0)$, Proposition 12.5 gives $a^2-2b^2\ne 0$, so the inverse is defined and satisfies $(a,b)\cdot(a,b)^{-1}=(1,0)$. For the order, it suffices to show that the positivity condition, given by the four alternatives $(a>0 \land b\ge 0)$, $(a\ge 0 \land b>0)$, $(a>0, b<0, a^2>2b^2)$, or $(a<0, b>0, 2b^2>a^2)$, is closed under sums and products. This follows by cases using the norm identity $(ac+2bd)^2 - 2(ad+bc)^2 = (a^2-2b^2)(c^2-2d^2)$. □ (Stage 1, `S1.Ch13`. For Stage 2, see `B.Ch13` in Companion Paper II [2].)

**Corollary 13.3 (Computing at a fixed type).** Fix the type $\mathsf{T}$ from the outset and put $1=(1,0)$ and $\sigma=(0,1)$. Then $(1+\sigma)(1-\sigma) = (1,1)\cdot(1,-1) = (1-2,\,-1+1) = (-1,0)$ follows from the multiplication rule of $\mathsf{T}$ alone, with no intermediate type conversion. □ (Stage 1, `S1.Ch13`. For Stage 2, see `B.Ch13` in Companion Paper II [2].)

The product just computed is the one checked in `T.ex.c64` and `T.ex.c64b`. Reversing the sign of the second factor in `T.ex.c1` gives $(\sigma+1)(\sigma-1)=1$.

### 13.3 Stage 1 definitions for Section 13 (`S1.Ch13`) and local definitions for minimality

For rational expressions in normal form $\mathsf{FN}$ we give the arithmetic operations and the normalizer for proof by reflection. For the ordered field extension $\mathsf{T}$ we give arithmetic, conjugation, norm, inverse, order, and the normalizer for reflection. Here are all 70 definitions of the Stage 1 module `S1.Ch13`.

```text
use S1.Ch12;
FV2 = λa.λk0.k0 a;
FNAdd = λa.λb.a (λap.b (λbp.FV2 (FNorm (FAdd ap bp))));
FNMul = λa.λb.a (λap.b (λbp.FV2 (FNorm (FMul ap bp))));
FNNeg = λa.a (λap.FV2 (FNorm (FNeg ap)));
FNZero = FV2 (F QN (QC (Q (I Pos N1) (I Pos N1)) QN));
FNOne = FV2 (F (QC (Q (I Pos N1) (I Pos N1)) QN) (QC (Q (I Pos N1) (I Pos N1)) QN));
FNTwo = FV2 (F (QC (Q (I Pos N2) (I Pos N1)) QN) (QC (Q (I Pos N1) (I Pos N1)) QN));
FNQ = λa.FV2 (FNorm (F (MOfQ a) (QC (Q (I Pos N1) (I Pos N1)) QN)));
TP = λa.λb.λk0.k0 a b;
TAdd = λa.λb.a (λaa.λab.b (λba.λbb.TP (FNAdd aa ba) (FNAdd ab bb)));
TNeg = λa.a (λaa.λab.TP (FNNeg aa) (FNNeg ab));
TSub = λa.λb.TAdd a (TNeg b);
TMul = λa.λb.a (λaa.λab.b (λba.λbb.TP (FNAdd (FNMul aa ba) (FNMul FNTwo (FNMul ab bb))) (FNAdd (FNMul aa bb) (FNMul ab ba))));
TOne = TP FNOne FNZero;
TSig = TP FNZero FNOne;
MHs = Y (λq.λa.a (Q (I Pos N0) (I Pos N1)) (λaa.λab.QAdd (QAbs aa) (q ab)));
MThr = λa.λb.QDiv (QAbs a) (QAdd (QAdd (MHs b) (Q (I Pos N1) (I Pos N1))) (QAdd (MHs b) (Q (I Pos N1) (I Pos N1))));
ESrPos = λx.x;
EL = λa.λk0.λk1.λk2.λk3.λk4.k0 a;
EA = λa.λb.λk0.λk1.λk2.λk3.λk4.k1 a b;
EM = λa.λb.λk0.λk1.λk2.λk3.λk4.k2 a b;
EN = λa.λk0.λk1.λk2.λk3.λk4.k3 a;
EI2 = λa.λk0.λk1.λk2.λk3.λk4.k4 a;
EToF = Y (λq.λa.a (λap.F (MOfL ap) (QC (Q (I Pos N1) (I Pos N1)) QN)) (λaa.λab.FAdd (q aa) (q ab)) (λaa.λab.FMul (q aa) (q ab)) (λap.FNeg (q ap)) (λap.FInv (q ap)));
EFromM = Y (λq.λa.a (EL (E (I Pos N0) (Q (I Pos N0) (I Pos N1)))) (λaa.λab.EA (EL (E (I Pos N0) aa)) (EM (EL (E (I Pos N1) (Q (I Pos N0) (I Pos N1)))) (q ab))));
EFromF = λa.a (λaa.λab.EM (EFromM aa) (EI2 (EFromM ab)));
FLit = λa.λb.a (λaa.λab.b (λba.λbb.If (MEq aa ba) (MEq ab bb) N1));
FNf = λa.NAdd (FOk a) (FLit (FNorm a) a);
FNNf = λa.a (λap.FNf ap);
FNInv = λa.a (λap.FV2 (FNorm (FInv ap)));
FNSub = λa.λb.FNAdd a (FNNeg b);
FNEq = λa.λb.a (λap.b (λbp.FEqv ap bp));
FNLt = λa.λb.a (λap.b (λbp.FLt ap bp));
FNSgn = λa.a (λap.FSgn ap);
FNnZero = FNZero;
FNnOne = FNOne;
SFNnGet = Y (λq.λr.λi.r FNnZero (λa.λs.i a (λk.q s k)));
SFNnEvM = Y (λq.λr.λm.m FNnOne (λi.λx.FNMul (SFNnGet r i) (q r x)));
SFNnEvP = Y (λq.λr.λp.p FNnZero (λm.λx.FNAdd (SFNnEvM r m) (q r x)));
SFNnEval = Y (λq.λr.λe.e (λi.SFNnGet r i) (λa.λb.FNAdd (q r a) (q r b)) (λa.λb.FNMul (q r a) (q r b)) FNnZero FNnOne);
FND = λa.λb.FNAdd a (FNNeg b);
FNnPos = λx.x;
FNnNeg = λx.FNnZero;
CFNnGetR = Y (λq.λr.λi.r FNnZero (λa.λs.i a (λk.q s k)));
CFNnEvalR = Y (λq.λr.λe.e (λi.CFNnGetR r i) (λa.λb.FNAdd (q r a) (q r b)) (λa.λb.FNMul (q r a) (q r b)) (λa.FNNeg (q r a)) FNnZero FNnOne);
CFNnSpl = Y (λq.λr.r Nil (λa.λs.Cons (FNnPos a) (Cons (FNnNeg a) (q s))));
FVal = λa.a (λap.ap);
TNf = λa.a (λaa.λab.NAdd (FNNf aa) (FNNf ab));
TN = λa.a (λaa.λab.FNSub (FNMul aa aa) (FNMul FNTwo (FNMul ab ab)));
TConj = λa.a (λaa.λab.TP aa (FNNeg ab));
TInv = λa.a (λaa.λab.TP (FNMul aa (FNInv (FNSub (FNMul aa aa) (FNMul FNTwo (FNMul ab ab))))) (FNMul (FNNeg ab) (FNInv (FNSub (FNMul aa aa) (FNMul FNTwo (FNMul ab ab))))));
TEq = λa.λb.a (λaa.λab.b (λba.λbb.If (FNEq aa ba) (FNEq ab bb) N1));
TSgn = λa.a (λaa.λab.If (FNLt FNZero (FNSub (FNMul aa aa) (FNMul FNTwo (FNMul ab ab)))) (FNSgn aa) (FNSgn ab));
TLt = λa.λb.ZEq (TSgn (TSub b a)) (I Pos N1);
TZero = TP FNZero FNZero;
TEmb = λa.TP a FNZero;
TRnZero = TZero;
TRnOne = TOne;
STRnGet = Y (λq.λr.λi.r TRnZero (λa.λs.i a (λk.q s k)));
STRnEvM = Y (λq.λr.λm.m TRnOne (λi.λx.TMul (STRnGet r i) (q r x)));
STRnEvP = Y (λq.λr.λp.p TRnZero (λm.λx.TAdd (STRnEvM r m) (q r x)));
STRnEval = Y (λq.λr.λe.e (λi.STRnGet r i) (λa.λb.TAdd (q r a) (q r b)) (λa.λb.TMul (q r a) (q r b)) TRnZero TRnOne);
TD = λa.λb.TAdd a (TNeg b);
TRnPos = λx.x;
TRnNeg = λx.TRnZero;
CTRnGetR = Y (λq.λr.λi.r TRnZero (λa.λs.i a (λk.q s k)));
CTRnEvalR = Y (λq.λr.λe.e (λi.CTRnGetR r i) (λa.λb.TAdd (q r a) (q r b)) (λa.λb.TMul (q r a) (q r b)) (λa.TNeg (q r a)) TRnZero TRnOne);
CTRnSpl = Y (λq.λr.r Nil (λa.λs.Cons (TRnPos a) (Cons (TRnNeg a) (q s))));
TFst = λa.a (λaa.λab.aa);
FNEps = FV2 (F (QC (Q (I Pos N0) (I Pos N1)) (QC (Q (I Pos N1) (I Pos N1)) QN)) (QC (Q (I Pos N1) (I Pos N1)) QN));
```

The following 18 local definitions depend on parameters and are used for Theorem 13.1, conditional minimality for an arbitrary ordered field representation `ES` (module `B.Ch13.Assm`).

```text
ESrZero = EZero;
ESrOne = EOne;
SESrGet = Y (λq.λr.λi.r ESrZero (λa.λs.i a (λk.q s k)));
SESrEvM = Y (λq.λr.λm.m ESrOne (λi.λx.EMul (SESrGet r i) (q r x)));
SESrEvP = Y (λq.λr.λp.p ESrZero (λm.λx.EAdd (SESrEvM r m) (q r x)));
SESrEval = Y (λq.λr.λe.e (λi.SESrGet r i) (λa.λb.EAdd (q r a) (q r b)) (λa.λb.EMul (q r a) (q r b)) ESrZero ESrOne);
ESub = λa.λb.EAdd a (ENeg b);
ED = λa.λb.EAdd a (ENeg b);
ESrNeg = λx.ESrZero;
CESrGetR = Y (λq.λr.λi.r ESrZero (λa.λs.i a (λk.q s k)));
CESrEvalR = Y (λq.λr.λe.e (λi.CESrGetR r i) (λa.λb.EAdd (q r a) (q r b)) (λa.λb.EMul (q r a) (q r b)) (λa.ENeg (q r a)) ESrZero ESrOne);
CESrSpl = Y (λq.λr.r Nil (λa.λs.Cons (ESrPos a) (Cons (ESrNeg a) (q s))));
EE = EI (E (I Pos N1) (Q (I Pos N0) (I Pos N1)));
EEv = Y (λq.λa.a EZero (λaa.λab.EAdd (EJ aa) (EMul EE (q ab))));
ESgn = λa.If (ELt EZero a) (I Pos N1) (If (ELt a EZero) (I Neg N1) (I Pos N0));
EPhi = λa.a (λaa.λab.EMul (EEv aa) (EInv (EEv ab)));
EVx = Y (λq.λa.a (λap.EI ap) (λaa.λab.EAdd (q aa) (q ab)) (λaa.λab.EMul (q aa) (q ab)) (λap.ENeg (q ap)) (λap.EInv (q ap)));
EOkx = Y (λq.λa.a (λap.LIsnf ap) (λaa.λab.NAdd (q aa) (q ab)) (λaa.λab.NAdd (q aa) (q ab)) (λap.q ap) (λap.NAdd (q ap) (NSub N1 (EEq (EVx ap) EZero))));
```

## 14. Generated Complex Numbers and Quaternions

We repeat the construction by pairs to obtain an imaginary unit $i$ with $i^2=-1$ in the **generated complex numbers** $\mathsf{C}_\varepsilon$, then three noncommuting imaginary units $i,j,k$ in the **generated quaternions** $\mathsf{H}_\varepsilon$. Both constructions allow $\varepsilon$ in the coefficients, so we can compute infinitesimal changes in a complex number or perturbations of a spatial rotation without rounding error.

### 14.1 The generated complex numbers $\mathsf{C}_\varepsilon$

Take rational expressions in normal form $\mathsf{FN}$ in pairs $J(a,b)$, interpreted as $a+bi$, to represent the **generated complex numbers** $\mathsf{C}_\varepsilon$. Define addition, multiplication, conjugation, norm, and inverse as follows.

$$
\begin{aligned}
(a+bi)+(c+di) &:= (a+c)+(b+d)i,\qquad (a+bi)(c+di) := (ac-bd)+(ad+bc)i,\\
\overline{a+bi} &:= a-bi,\qquad N_{\mathsf{C}}(a+bi) := a^2+b^2,\qquad
(a+bi)^{-1} := \frac{a}{a^2+b^2} - \frac{b}{a^2+b^2}i\quad ((a,b)\ne(0,0)).
\end{aligned}
$$

Since $\mathsf{F}_\varepsilon$ is an ordered field, if $(a,b)\ne(0,0)$ the two squares $a^2,b^2$ are nonnegative and at least one is positive. Hence $a^2+b^2>0$, so the denominator in the inverse formula is nonzero. Also, the map sending $J(a,b)$ to the matrix $\begin{pmatrix}a & -b\\ b & a\end{pmatrix}$ (`CMat`) preserves sums and products (module `B.Ch14`, theorems `C.mat.add` and `C.mat.mul`).

**Theorem 14.1 (The field of generated complex numbers).** The structure $(\mathsf{C}_\varepsilon,+,\cdot,0,1)$ is a field, and $i=J(0,1)$ satisfies $i^2=-1$. The map $\mathsf{F}_\varepsilon\hookrightarrow\mathsf{C}_\varepsilon$ given by $a\mapsto J(a,0)$ is injective and preserves all four arithmetic operations.

**Proof.** The ring laws hold as polynomial identities over $\mathsf{FN}$. For a nonzero element, $a^2+b^2>0$ gives the existence of the inverse, and $(a+bi)(a+bi)^{-1}=1+0i$. The theorems `C.emb.add` and `C.emb.mul` verify preservation of sums and products under the embedding. We supply the remaining steps here. Reading the first component recovers the original element, so the map is injective. It preserves $0,1$ by definition. It therefore preserves negation by uniqueness of additive inverses and reciprocals of nonzero elements by uniqueness of multiplicative inverses. □ (Stage 1, `S1.Ch14`. For Stage 2, see `B.Ch14` in Companion Paper II [2].)

**Can we order the complex numbers?** In a total order compatible with the field operations, the square of a nonzero element must be positive. Since $i\ne0$, we would have $i^2>0$, yet $i^2=-1<0$. Such an order is therefore impossible on this field. In `B.Ch14.Assm`, the theorem `C.no.order` assumes the order properties and derives a contradiction. The field laws in Theorem 14.1 use none of these assumptions.

### 14.2 The generated quaternions $\mathsf{H}_\varepsilon$ (Cayley–Dickson construction)

Take generated complex numbers in $\mathsf{C}_\varepsilon$ in pairs $H(z,w)$ (written `HP z w` at Stage 1 and interpreted as $z+wj$) to define the **generated quaternions** $\mathsf{H}_\varepsilon$. Define multiplication, conjugation, and norm by

$$
(z_1,w_1)\cdot(z_2,w_2) := \bigl(z_1 z_2 - \overline{w_2}\,w_1,\; w_2 z_1 + w_1\overline{z_2}\bigr),\qquad
\overline{(z,w)} := (\overline{z},\,-w),\qquad
N_{\mathsf{H}}(z,w) := N_{\mathsf{C}}(z) + N_{\mathsf{C}}(w)
$$

The identity is $1=(1,0)$. The basis elements $i=(i,0)$, $j=(0,1)$, and $k=(0,i)$ satisfy $i^2=j^2=k^2=-1$ and $ij=k = -ji$.

**Theorem 14.2 (The noncommutative division ring of generated quaternions).** The structure $(\mathsf{H}_\varepsilon,+,\cdot,0,1)$ is an associative noncommutative division ring. Its center, consisting of the elements that commute with every element, contains $\mathsf{F}_\varepsilon$ as a subfield.

**Proof.** In the formal proof we map a quaternion to the following complex matrix (`HTh`).
$$
(z,w)\longmapsto \begin{pmatrix}z&-w\\ \overline w&\overline z\end{pmatrix}.
$$
The first row recovers the pair, and matrix multiplication gives exactly the product defined above. Thus associativity of matrix multiplication carries over to quaternions (`H.th.mul`, `H.th.inj`, `H.mul.assoc`). Distributivity follows componentwise. If $(z,w)\ne(0,0)$, the sum of the squares of the four components $N_{\mathsf H}(z,w)$ is positive. Multiplying $x$ by its conjugate in either order gives the image of $N_{\mathsf H}(x)$. Hence $N_{\mathsf H}(x)^{-1}\overline x$ is a two-sided inverse. Since $ij\ne ji$, multiplication is noncommutative. The theorem `H.emb.central` shows that the center contains the image of the coefficient field. □ (Stage 1, `S1.Ch14`. For Stage 2, see `B.Ch14` in Companion Paper II [2].)

**A further observation on the center.** Comparing components gives the reverse inclusion as well. If $x=(z,w)$ commutes with $i$, then $-wi=iw$, so $2iw=0$ implies $w=0$. If it also commutes with $j$, then $z=\overline z$ and the imaginary part of $z$ vanishes. Thus the center is exactly the image of the coefficient field. This reverse inclusion follows from the calculation here.

### 14.3 Stage 1 definitions for Section 14 (`S1.Ch14`)

We give the operations on $2\times 2$ matrices. For the generated complex numbers $\mathsf{C}_\varepsilon$ we give arithmetic, conjugation, norm, and a normalizer for proof by reflection. For the generated quaternions $\mathsf{H}_\varepsilon$ we give arithmetic, conjugation, norm, and basis elements. These are all 55 definitions of the Stage 1 module `S1.Ch14`.

```text
use S1.Ch13;
FX = λa.λb.λc.λd.λk0.k0 a b c d;
FMAdd = λa.λb.a (λaa.λab.λac.λad.b (λba.λbb.λbc.λbd.FX (FNAdd aa ba) (FNAdd ab bb) (FNAdd ac bc) (FNAdd ad bd)));
FMMul = λa.λb.a (λaa.λab.λac.λad.b (λba.λbb.λbc.λbd.FX (FNAdd (FNMul aa ba) (FNMul ab bc)) (FNAdd (FNMul aa bb) (FNMul ab bd)) (FNAdd (FNMul ac ba) (FNMul ad bc)) (FNAdd (FNMul ac bb) (FNMul ad bd))));
J = λa.λb.λk0.k0 a b;
CNf = λa.a (λaa.λab.NAdd (FNNf aa) (FNNf ab));
CMat = λa.a (λaa.λab.FX aa (FNNeg ab) ab aa);
CAdd = λa.λb.a (λaa.λab.b (λba.λbb.J (FNAdd aa ba) (FNAdd ab bb)));
CNeg = λa.a (λaa.λab.J (FNNeg aa) (FNNeg ab));
CMul = λa.λb.a (λaa.λab.b (λba.λbb.J (FNSub (FNMul aa ba) (FNMul ab bb)) (FNAdd (FNMul aa bb) (FNMul ab ba))));
CEq = λa.λb.a (λaa.λab.b (λba.λbb.If (FNEq aa ba) (FNEq ab bb) N1));
CZero = J FNZero FNZero;
COne = J FNOne FNZero;
CI = J FNZero FNOne;
CEmb = λa.J a FNZero;
CN = λa.a (λaa.λab.FNAdd (FNMul aa aa) (FNMul ab ab));
CInv = λa.a (λaa.λab.J (FNMul aa (FNInv (FNAdd (FNMul aa aa) (FNMul ab ab)))) (FNMul (FNNeg ab) (FNInv (FNAdd (FNMul aa aa) (FNMul ab ab)))));
CD = λa.λb.CAdd a (CNeg b);
CSub = λa.λb.CAdd a (CNeg b);
CRnZero = CZero;
CRnOne = COne;
SCRnGet = Y (λq.λr.λi.r CRnZero (λa.λs.i a (λk.q s k)));
SCRnEvM = Y (λq.λr.λm.m CRnOne (λi.λx.CMul (SCRnGet r i) (q r x)));
SCRnEvP = Y (λq.λr.λp.p CRnZero (λm.λx.CAdd (SCRnEvM r m) (q r x)));
SCRnEval = Y (λq.λr.λe.e (λi.SCRnGet r i) (λa.λb.CAdd (q r a) (q r b)) (λa.λb.CMul (q r a) (q r b)) CRnZero CRnOne);
CRnPos = λx.x;
CRnNeg = λx.CRnZero;
CCRnGetR = Y (λq.λr.λi.r CRnZero (λa.λs.i a (λk.q s k)));
CCRnEvalR = Y (λq.λr.λe.e (λi.CCRnGetR r i) (λa.λb.CAdd (q r a) (q r b)) (λa.λb.CMul (q r a) (q r b)) (λa.CNeg (q r a)) CRnZero CRnOne);
CCRnSpl = Y (λq.λr.r Nil (λa.λs.Cons (CRnPos a) (Cons (CRnNeg a) (q s))));
CConj = λa.a (λaa.λab.J aa (FNNeg ab));
CSmul = λa.λb.b (λba.λbb.J (FNMul a ba) (FNMul a bb));
HP = λa.λb.λk0.k0 a b;
HAdd = λa.λb.a (λaa.λab.b (λba.λbb.HP (CAdd aa ba) (CAdd ab bb)));
HNeg = λa.a (λaa.λab.HP (CNeg aa) (CNeg ab));
HMul = λa.λb.a (λaa.λab.b (λba.λbb.HP (CSub (CMul aa ba) (CMul ab (CConj bb))) (CAdd (CMul aa bb) (CMul ab (CConj ba)))));
HOne = HP COne CZero;
HI = HP CI CZero;
HJ = HP CZero COne;
HK = HP CZero CI;
HEmb = λa.HP (CEmb a) CZero;
HN = λa.a (λaa.λab.FNAdd (CN aa) (CN ab));
HInv = λa.a (λaa.λab.HP (CSmul (FNInv (HN (HP aa ab))) (CConj aa)) (CSmul (FNInv (HN (HP aa ab))) (CNeg ab)));
HNf = λa.a (λaa.λab.NAdd (CNf aa) (CNf ab));
HEq = λa.λb.a (λaa.λab.b (λba.λbb.If (CEq aa ba) (CEq ab bb) N1));
HZero = HP CZero CZero;
HEmbC = λa.HP a CZero;
HConj = λa.a (λaa.λab.HP (CConj aa) (CNeg ab));
HFst = λa.a (λaa.λab.aa);
CRe = λa.a (λaa.λab.aa);
CX = λa.λb.λc.λd.λk0.k0 a b c d;
CMNf = λa.a (λaa.λab.λac.λad.NAdd (NAdd (CNf aa) (CNf ab)) (NAdd (CNf ac) (CNf ad)));
CMMul = λa.λb.a (λaa.λab.λac.λad.b (λba.λbb.λbc.λbd.CX (CAdd (CMul aa ba) (CMul ab bc)) (CAdd (CMul aa bb) (CMul ab bd)) (CAdd (CMul ac ba) (CMul ad bc)) (CAdd (CMul ac bb) (CMul ad bd))));
CMP11 = λa.a (λaa.λab.λac.λad.aa);
CMP12 = λa.a (λaa.λab.λac.λad.ab);
HTh = λa.a (λaa.λab.CX aa (CNeg ab) (CConj ab) (CConj aa));
```

## 15. Interval-Generating Labels

The fields $\mathsf{F}_\varepsilon$ and $\mathsf{T}$ allow exact algebraic computations. For tasks such as decimal approximation of $\sqrt{2}$ or of the number $\pi$, we may wish to represent a procedure itself by finite data. Given a requested precision $p$, it should return a rational interval of width at most $2^{-p}$ containing the desired value. This section defines **interval-generating labels**, gives examples for $\sqrt{2}$ and $\pi$, and establishes response consistency and composition of labels by interval arithmetic (Proposition 15.1).

### 15.1 The contract for an interval-generating label

Represent a closed rational interval $I=[L,U]$ by a pair of rationals in normal form $QI(L,U)$ with $L\le U$. Define its width as $W(I):=U-L$ (`QIW`). A procedure $I:\mathsf{N}\to\text{rational intervals}$ is an **interval-generating label** if it satisfies the following three conditions, which we call its contract.
1. **Termination and validity.** For each precision request $p\in\mathsf{N}$, it returns $I(p)=[L_p,U_p]$ with $L_p\le U_p$ in finitely many steps.
2. **Nesting (monotone inclusion).** For every $p\le q$ we have $L_p \le L_q \le U_q \le U_p$. In particular, $I(p)\cap I(q)\ne\emptyset$.
3. **Width guarantee.** For every $p\in\mathsf{N}$ we have $U_p - L_p \le 2^{-p}$. At Stage 1, $2^{-p}$ is written `QHp p`.

### 15.2 First example — a bisection label for $\sqrt{2}$

Start with $I_0=[0,2]$ and compare the square of the midpoint $m=(L+U)/2$ with $2$. If $m^2<2$ choose $[m,U]$, if $2<m^2$ choose $[L,m]$, and in case of equality choose $[m,m]$. Denote this iteration by `B2Bis`. Both endpoints are in normal form and satisfy $0\le L_n\le U_n$ and $L_n^2\le 2\le U_n^2$. This invariant, `B2Inv`, is preserved by a single step.

The new interval lies inside the old one and has at most half its width. Thus $U_n-L_n\le 2\cdot 2^{-n}$ (`B2.bis.w`). For precision $p$, taking the output of `B2Bis` at stage $p+1$ gives width at most $2^{-p}$ (`B2.lab.w`). A rational midpoint can never satisfy $m^2=2$, so in this example each step exactly halves the width. The inequality alone suffices for the guarantee.

### 15.3 Second example — a label for pi from the alternating series of Leibniz

Here we check the rational interval contract. Section 22.3 deals with agreement with the usual value of pi. Consider the following partial sums of the Gregory–Leibniz series and their multiples.

$$
S_k := \sum_{j=0}^{k} \frac{(-1)^j}{2j+1},\qquad
A_m := 4 S_{2m},\qquad B_m := 4 S_{2m+1}
$$

The functions are `PiPs, PiA, PiB`. Initially $A_0=4$ and $B_0=4(1-1/3)=8/3$, so the first interval has width $4/3$. For every $m\ge 0$ we have

$$
B_m < B_{m+1} < A_{m+1} < A_m,\qquad
A_m-B_m=\frac{4}{4m+3}.
$$

When $m\ge 1$ we have $4m+3>4m$, so the width is less than $1/m$. Thus for precision $p$ take $m=2^p$. The interval returned by `PiLab p` is $[B_{2^p}, A_{2^p}]$ and has width less than $2^{-p}$. Even for the request $p=0$ we use $m=1$. We must distinguish the initial interval of the partial sums from the response to the first precision request.

Fix $m$. The endpoints $B_m$ and $A_m$ are rational. For example, consider the linear expressions $B_m+b\varepsilon$ and $A_m-c\varepsilon$ with $b,c>0$, pointing inward from the endpoints. Their constant terms differ, so the former is smaller. The theorems `Pi.phi.B` and `Pi.phi.A` let us read off the coefficients. The direct comparison in `Pi.eps.lt` uses $b=c=1$. Here the step size $1/(n+1)$ is independent of the interval index $m$.

### 15.4 Consistency of responses and composition by interval arithmetic

To compare algorithms approaching the same value, such as bisection and Newton’s method, we say two interval-generating labels $I, J$ have **consistent responses** if for every $p,q\in\mathsf{N}$ we have $I(p)\cap J(q)\ne\emptyset$. Equivalently, $\max(L_p^I, L_q^J) \le \min(U_p^I, U_q^J)$, so the gap test `QIGap` returns false. Among labels satisfying the contract, response consistency is reflexive, symmetric, and transitive. To check transitivity, assume $I\sim J$ and $J\sim K$. Suppose that for some $p,r$ the intervals $I(p)$ and $K(r)$ are disjoint. Interchanging left and right if necessary, assume $U_p^I < L_r^K$. For the gap $\Delta = L_r^K - U_p^I > 0$, require $2^{-q} < \Delta$ and choose a suitable $q$. For example, write $\Delta$ in lowest terms and take its positive denominator as $q$. Then $2^{-q}<1/q\le\Delta$ (`Q.hp.lt.den`). The interval $J(q)$ has width at most $2^{-q}$ and therefore cannot intersect both $I(p)$ and $K(r)$, contradicting our assumptions (`B.Ch15.Assm1`).

Define arithmetic on rational intervals by the following rules.
- $[a,b]+[c,d] := [a+c,\,b+d]$ and $[a,b]-[c,d] := [a-d,\,b-c]$.
- $[a,b]\cdot[c,d] := [\min(ac,ad,bc,bd),\,\max(ac,ad,bc,bd)]$.
- If $0\notin[a,b]$, meaning $0<a$ or $b<0$, set $[a,b]^{-1} := [b^{-1},\,a^{-1}]$.
The functions are `QIAdd, QISub, QIMul, QIInv`. Since `QIInv` simply reverses the order of the endpoint reciprocals, first check that the interval excludes zero. The zero classification `QIZc` assigns to $[0,0]$ the value $0$, to an interval strictly separated from zero the value $1$, and to any remaining interval (one of positive width containing zero) the value $2$.

**Proposition 15.1 (Combining labels by interval arithmetic).** Given interval-generating labels $I, J$ satisfying the contract, we can raise the input precision appropriately for each request $p$ and construct labels for the sum $I+J$, difference $I-J$, and product $I\cdot J$ by finite procedures. Suppose further that $I$ comes with **evidence of separation from zero** at some stage $p_0$, namely a positive rational $d>0$ such that $d\le L_{p_0}$ or $U_{p_0}\le -d$. Then we can also construct a reciprocal label $I^{-1}$.

**Proof.** For addition and subtraction use $I(p+1)$ and $J(p+1)$. Nesting is preserved, and the output width is the sum of the input widths, hence at most $2^{-p}$.

For multiplication, take the larger absolute value of the endpoints of $I(0)$ and call it $A$. For $J(0)$ call the corresponding bound $B$. Nesting keeps both bounds valid. To satisfy $2^s\ge A+B+1$, search for $s$ from $0$ through $\lceil A+B\rceil+1$ and put $n=p+s$. In $I(n)$ take any two points $x,x'$, and in $J(n)$ take any two points $y,y'$. Then
$$
|xy-x'y'|\le A|y-y'|+B|x-x'|\le (A+B)2^{-n}\le 2^{-p}.
$$
Both endpoints of the product interval are products of this form, so its width is at most $2^{-p}$. When the input intervals shrink, all four products of the new endpoints lie in the original product interval. Thus nesting is preserved as well.

For reciprocals, to satisfy $2^t\ge 1/d^2$, search for $t$ from $0$ through $\lceil 1/d^2\rceil$ and put $q=\max(p_0,p+t)$. The endpoints of $I(q)=[a,b]$ have the same sign and absolute values at least $d$. Taking reciprocals reverses order on each side of zero, so exchanging the endpoints preserves nesting and the width satisfies
$$
|a^{-1}-b^{-1}|=\frac{|b-a|}{|a||b|}\le \frac{2^{-q}}{d^2}\le 2^{-p}
$$
Both searches succeed within the stated bounds because $h<2^h$ for every natural number $h$. □ (Stage 1, `S1.Ch15`. For Stage 2, see `B.Ch15` and `B.Ch15.Assm1..3` in Companion Paper II [2].)

### 15.5 Stage 1 definitions for Section 15 (`S1.Ch15`) and local definitions for combining labels

We define $2^{-p}$ and $2^p$, rational interval arithmetic, bisection for $\sqrt{2}$, the alternating series label for pi, the ceiling of a nonnegative rational, and bounded search for a power of two. Here are all 27 definitions of the Stage 1 module `S1.Ch15`.

```text
use S1.Ch14;
QHp = Y (λq.λa.a (Q (I Pos N1) (I Pos N1)) (λap.QMul (q ap) (Q (I Pos N1) (I Pos N2))));
QI = λa.λb.λk0.k0 a b;
QIL = λa.a (λaa.λab.aa);
QIU = λa.a (λaa.λab.ab);
QIW = λa.a (λaa.λab.QSub ab aa);
B2Sel = λa.λb.λc.If (QLt (QMul c c) (Q (I Pos N2) (I Pos N1))) (QI c b) (If (QLt (Q (I Pos N2) (I Pos N1)) (QMul c c)) (QI a c) (QI c c));
B2Step = λa.a (λaa.λab.B2Sel aa ab (QMul (QAdd aa ab) (Q (I Pos N1) (I Pos N2))));
B2Bis = Y (λq.λa.a (QI (Q (I Pos N0) (I Pos N1)) (Q (I Pos N2) (I Pos N1))) (λap.B2Step (q ap)));
B2Inv = λa.a (λaa.λab.NAdd (NAdd (NAdd (NAdd (NAdd (QIsnf aa) (QIsnf ab)) (NSub N1 (QLt aa (Q (I Pos N0) (I Pos N1))))) (NSub N1 (QLt ab aa))) (NSub N1 (QLt (Q (I Pos N2) (I Pos N1)) (QMul aa aa)))) (NSub N1 (QLt (QMul ab ab) (Q (I Pos N2) (I Pos N1)))));
NP2 = Y (λq.λa.a N1 (λap.NAdd (q ap) (q ap)));
PiSg = Y (λq.λa.a (Q (I Pos N1) (I Pos N1)) (λap.QNeg (q ap)));
PiT = λa.QMul (PiSg a) (QInv (QOfN (S (NAdd a a))));
PiPs = Y (λq.λa.a (Q (I Pos N1) (I Pos N1)) (λap.QAdd (q ap) (PiT (S ap))));
PiA = λa.QMul (Q (I Pos N4) (I Pos N1)) (PiPs (NAdd a a));
PiB = λa.QMul (Q (I Pos N4) (I Pos N1)) (PiPs (S (NAdd a a)));
PiLab = λa.QI (PiB (NP2 a)) (PiA (NP2 a));
QMax = λa.λb.If (QLt a b) b a;
QMin = λa.λb.If (QLt a b) a b;
QIGap = λa.λb.a (λaa.λab.b (λba.λbb.QLt (QMin ab bb) (QMax aa ba)));
QIMul = λa.λb.a (λaa.λab.b (λba.λbb.QI (QMin (QMin (QMul aa ba) (QMul aa bb)) (QMin (QMul ab ba) (QMul ab bb))) (QMax (QMax (QMul aa ba) (QMul aa bb)) (QMax (QMul ab ba) (QMul ab bb)))));
QIAdd = λa.λb.a (λaa.λab.b (λba.λbb.QI (QAdd aa ba) (QAdd ab bb)));
QISub = λa.λb.a (λaa.λab.b (λba.λbb.QI (QSub aa bb) (QSub ab ba)));
QIInv = λa.a (λaa.λab.QI (QInv ab) (QInv aa));
QIZc = λa.a (λaa.λab.If (NAdd (QEqv aa (Q (I Pos N0) (I Pos N1))) (QEqv ab (Q (I Pos N0) (I Pos N1)))) N0 (If (NMul (QLt (Q (I Pos N0) (I Pos N1)) aa) (QLt ab (Q (I Pos N0) (I Pos N1)))) N1 N2));
QCeil = λa.a (λaa.λab.NDiv (NAdd (ZMag aa) (NSub (ZMag ab) N1)) (ZMag ab));
LgFind = Y (λq.λa.λb.λc.c b (λcp.If (QLt (QOfN (NP2 b)) a) (q a (S b) cp) b));
QIA = λa.QMax (QAbs (QIL a)) (QAbs (QIU a));
```

The following ten local definitions depend on parameters and are used for the general composition of labels in Proposition 15.1 (`B.Ch15.Assm3`).

```text
LabS = λa.λb.λc.QIAdd (LF a (S c)) (LF b (S c));
LabD = λa.λb.λc.QISub (LF a (S c)) (LF b (S c));
LabS2 = λa.λb.LgFind (QAdd (QAdd (QIA (LF a N0)) (QIA (LF b N0))) (Q (I Pos N1) (I Pos N1))) N0 (NAdd (QCeil (QAdd (QIA (LF a N0)) (QIA (LF b N0)))) N1);
LabM = λa.λb.λc.QIMul (LF a (NAdd c (LabS2 a b))) (LF b (NAdd c (LabS2 a b)));
RiT = LgFind (QInv (QMul RiD RiD)) N0 (QCeil (QInv (QMul RiD RiD)));
RiQ = λa.NMax RiR0 (NAdd a RiT);
RiLab = λa.QIInv (RiI (RiQ a));
RnT = LgFind (QInv (QMul RnD RnD)) N0 (QCeil (QInv (QMul RnD RnD)));
RnQ = λa.NMax RnR0 (NAdd a RnT);
RnLab = λa.QIInv (RnI (RnQ a));
```

## 16. General Methods for Constructing Intervals

We treat alternating series with nonincreasing term magnitudes (Theorem 16.1), show that the rapidly converging Newton iteration gives responses consistent with bisection (Theorem 16.2), and give a general method for converting a sequence with a specified modulus of convergence into a label whose intervals are necessarily nested (Theorem 16.3).

### 16.1 Alternating sums and a modulus for the error

**Theorem 16.1 (Finite alternating sums with an error bound).** Suppose a rational sequence $a_j$ satisfies, for every $j$, the inequalities $a_j \ge a_{j+1} \ge 0$. Suppose also that for each precision $p$ we have the guarantee $a_{2\mu(p)} \le 2^{-p}$ from a given **modulus** $\mu:\mathsf{N}\to\mathsf{N}$. Use the partial sums $S_n = \sum_{j=0}^{n}(-1)^j a_j$ and the nondecreasing index $M(p)=\max(p,\mu(0),\ldots,\mu(p))$ to define $I(p):=[S_{2M(p)+1},\,S_{2M(p)}]$. Then $I$ satisfies the entire contract for an interval-generating label. Its responses are also consistent with those of a label built from any other such modulus $\mu'$ for the same sequence.

**Proof.** The identities $S_{2m+3}-S_{2m+1}=a_{2m+2}-a_{2m+3}\ge 0$ and $S_{2m+2}-S_{2m}=-a_{2m+1}+a_{2m+2}\le 0$ give $S_{2m+1}\le S_{2m+3}\le S_{2m+2}\le S_{2m}$ by induction. Since $M(p)$ is nondecreasing in $p$, nesting follows, and the width satisfies $S_{2M(p)}-S_{2M(p)+1}=a_{2M(p)+1}\le a_{2\mu(p)}\le 2^{-p}$. Even with different moduli or different requested precisions, the two intervals come from the same nested sequence. The interval with the larger index lies inside the other, proving consistency of responses. This last argument uses no width estimate. Consequently in `B.Ch16.Assm2` we can prove `Al.I.gap` without the condition on the modulus used in `B.Ch16.Assm1` for `Al.I.w`. □ (Stage 1, `S1.Ch16`. For Stage 2, see `B.Ch16` and `B.Ch16.Assm1..2` in Companion Paper II [2].)

### 16.2 Comparing two approximations to $\sqrt{2}$ by Newton’s method and bisection

Starting with $u_0=2$, define the upper sequence by $u_{n+1} = \frac{1}{2}(u_n + 2/u_n)$ (`NwU`) and the lower sequence by $l_n = 2/u_n$ (`NwL`).

**Theorem 16.2 (Consistency of the Newton and bisection labels).** The procedure that for each $p$ returns $[l_p, u_p]$ (`NwIv p`) is an interval-generating label for $\sqrt{2}$. Its responses are consistent with the bisection label of Section 15.2.

**Proof.** Put $u=u_n,\ l=2/u$. Initially $1\le l\le u\le 2$. The new upper endpoint $u'=(u+l)/2$ lies between $l$ and $u$. Since $ul=2$, we have $(u')^2-2=(u-l)^2/4\ge 0$. Thus setting $l'=2/u'$ gives $1\le l\le l'\le u'\le u\le2$. By induction we obtain nesting and $l_n^2\le 2\le u_n^2$.

For the width, since $u-l\le 1$ and $u+l\ge 2$, we have
$$
u'-l'=\frac{(u-l)^2}{2(u+l)}\le \frac{u-l}{4}
$$
This is verified by `Nw.s.wid` and `Nw.s.w`. Since the initial width is $1$, we obtain $u_p-l_p\le 2^{-2p}\le 2^{-p}$. Now let $L,U$ be the endpoints at any stage of bisection. Then $l_p^2\le 2\le U^2$ and $L^2\le 2\le u_p^2$. All endpoints are nonnegative, so $l_p\le U$ and $L\le u_p$. Thus the two intervals intersect. □ (Stage 1, `S1.Ch16`. For Stage 2, see `B.Ch16` in Companion Paper II [2].)

### 16.3 From a Cauchy sequence with a modulus to nested intervals

If we choose a fresh approximation for each precision $p$, an endpoint can extend beyond the previous interval even as the error bound shrinks. We therefore intersect all intervals obtained so far. Under the following error condition we can show that the intersection stays nonempty.

**Theorem 16.3 (From a modulus to an interval-generating label).** Suppose a rational sequence $s_n$ and a nondecreasing modulus $\mu:\mathsf{N}\to\mathsf{N}$ satisfy, for every $h$ and all $m,n\ge \mu(h)$, the bound $|s_m - s_n| \le 2^{-h}$. For each $k$ put $a_k = s_{\mu(k+2)} - 2^{-(k+2)}$ and $b_k = s_{\mu(k+2)} + 2^{-(k+2)}$, and define

$$
L_p := \max_{0\le k\le p} a_k,\qquad U_p := \min_{0\le k\le p} b_k
$$

Then $I(p)=[L_p,U_p]$ satisfies all the requirements for an interval-generating label, namely $L_p\le U_p$, nesting, and $U_p - L_p \le 2^{-p}$.

**Proof.** Write $\nu(k)=\mu(k+2)$. For any $n\ge\nu(p)$ and $k\le p$, monotonicity of $\nu$ gives $n\ge\nu(k)$. Applying the hypothesis with $h=k+2$ yields $|s_n-s_{\nu(k)}|\le 2^{-(k+2)}$. Thus $s_n$ belongs to every $[a_k,b_k]$ in question, so $L_p\le s_n\le U_p$. Nesting follows as we intersect progressively more intervals. The width satisfies $U_p-L_p\le b_p-a_p=2^{-(p+1)}\le 2^{-p}$. Even for intervals constructed from two different moduli, every term at or beyond both specified stages belongs to both intervals. □

In `B.Ch16.Assm3` the parameter `ErMu` stands for $\nu$. The condition `Er.rate` states that whenever $i,j\ge\nu(h)$ we have $s_i-s_j\le 2^{-(h+2)}$. Interchanging $i,j$ gives the equivalent absolute value bound. There is no need to shift the index by two again.

**The reverse construction.** If a modulus fails to be nondecreasing, first replace its values by their running maxima (`En.M.rate`). Suppose also that at stage $j$ of an interval-generating label a procedure selects a rational $t_j$ from that interval. Then for $i,j\ge h+2$ both $t_i,t_j$ lie in the interval at stage $h+2$. Hence $|t_i-t_j|\le 2^{-(h+2)}$, and the intervals reconstructed from this sequence intersect the original label’s interval at every stage (`Rv.rate`, `Rv.gap`). (Stage 1, `S1.Ch16`. For Stage 2, see `B.Ch16` and `B.Ch16.Assm3..4` in Companion Paper II [2].)

### 16.4 Stage 1 definitions for Section 16 (`S1.Ch16`) and local definitions for converting moduli

The following Stage 1 module `S1.Ch16` contains six definitions for alternating harmonic terms, Newton iteration, and an example using a geometric series.

```text
use S1.Ch15;
Ex16A = λa.QInv (QOfN (S a));
NwU = Y (λq.λa.a (Q (I Pos N2) (I Pos N1)) (λap.QMul (QAdd (q ap) (QMul (Q (I Pos N2) (I Pos N1)) (QInv (q ap)))) (Q (I Pos N1) (I Pos N2))));
NwL = λa.QMul (Q (I Pos N2) (I Pos N1)) (QInv (NwU a));
NwIv = λa.QI (NwL a) (NwU a);
NwOk = λa.NAdd (NAdd (NAdd (NAdd (QIsnf a) (QLt (Q (I Pos N0) (I Pos N1)) a)) (NSub N1 (QLt (QMul (Q (I Pos N2) (I Pos N1)) (QInv a)) (Q (I Pos N1) (I Pos N1))))) (NSub N1 (QLt a (QMul (Q (I Pos N2) (I Pos N1)) (QInv a))))) (NSub N1 (QLt (Q (I Pos N2) (I Pos N1)) a));
Ex16S = Y (λq.λa.a (Q (I Pos N0) (I Pos N1)) (λap.QAdd (q ap) (QHp (S ap))));
```

The following local definitions depend on parameters. They are used in Theorems 16.1 and 16.3, the examples, and the reverse construction (`B.Ch16.Assm1..4`).

```text
AlS = Y (λq.λa.a (AlA N0) (λap.QAdd (q ap) (QMul (PiSg (S ap)) (AlA (S ap)))));
AlMu2 = Y (λq.λa.λb.b (AlMu a N0) (λbp.NMax (q a bp) (AlMu a (S bp))));
AlM = λa.λb.NMax b (AlMu2 a b);
AlI = λa.λb.QI (AlS (S (NAdd (AlM a b) (AlM a b)))) (AlS (NAdd (AlM a b) (AlM a b)));
```

```text
ErLo = Y (λq.λa.λb.b (QSub (ErS (ErMu a N0)) (QHp N2)) (λbp.QMax (q a bp) (QSub (ErS (ErMu a (S bp))) (QHp (S (S (S bp)))))));
ErHi = Y (λq.λa.λb.b (QAdd (ErS (ErMu a N0)) (QHp N2)) (λbp.QMin (q a bp) (QAdd (ErS (ErMu a (S bp))) (QHp (S (S (S bp)))))));
ErI = λa.λb.QI (ErLo a b) (ErHi a b);
```

```text
EnM = Y (λq.λa.a (EnMu N0) (λap.NMax (q ap) (EnMu (S ap))));
RvLo = Y (λq.λa.a (QSub (RvT N2) (QHp N2)) (λap.QMax (q ap) (QSub (RvT (S (S (S ap)))) (QHp (S (S (S ap)))))));
RvHi = Y (λq.λa.a (QAdd (RvT N2) (QHp N2)) (λap.QMin (q ap) (QAdd (RvT (S (S (S ap)))) (QHp (S (S (S ap)))))));
```

## 17. Differentiation and Integration

We begin with formal differentiation and integration over the rationals, error bounds, and rectangle sums. In $\mathsf{F}_\varepsilon$ we then use a nonzero infinitesimal step $h$ to define a **derivative as the standard part of a difference quotient** (Theorems 17.2–17.6). We also study **left and right $\varepsilon$-derivatives** of piecewise rational functions with corners or jumps (Theorem 17.8 through Proposition 17.10). We can do all this with exact algebra in $\mathsf{F}_\varepsilon$ and the standard part $\operatorname{st}$, without any limit notation.

### 17.1 Formal differentiation and integration, and error bounds for finite rectangle sums

For an M-polynomial $P(x)=\sum_{k=0}^d c_k x^k$, define the **formal derivative** $DP(x)=\sum_{k=1}^d k c_k x^{k-1}$ (`MDer`) and the **formal integral** $\int_0^x P(t)\,dt = \sum_{k=0}^d \frac{c_k}{k+1} x^{k+1}$ (`MInt`, with definite integral $\int_a^b P := (\operatorname{MInt} P)(b)-(\operatorname{MInt} P)(a)$ computed by `MDint`) entirely by operations on coefficients. They satisfy linearity, the Leibniz rule $D(PQ)=(DP)Q+P(DQ)$, and the fundamental identity $D(\operatorname{MInt} P)=P$.

Form the polynomial $|P|$ (`MAb`) by taking absolute values of the coefficients. Under the bounds $|x|\le B, |x+h|\le B$ put $M_1 = (D|P|)(B)$ (`MMR`) and $M_2 = \frac{1}{2}(D^2|P|)(B)$ (`MCR`). We obtain the mean value estimate $|P(x+h)-P(x)| \le M_1 |h|$ and the first-order approximation bound $|P(x+h)-P(x)-DP(x)h| \le M_2 h^2$. Suppose further that $-B\le a\le b\le B$. Divide the interval $[a,b]$ into $N$ equal parts and form the left-endpoint rectangle sum $W_N(P;a,b)$ ($N\ge1$, function `MW`). Its integration error satisfies

$$
\left|W_N(P;a,b) - \int_a^b P(t)\,dt\right| \le \frac{M_1 (b-a)^2}{2N}
$$

All these estimates hold as rational inequalities (Companion Paper II [2], module `B.Ch17`, theorems `M.vl.lip`, `M.vl.dq`, and `M.W.err`). For a tolerance $e>0$, the theorem `M.W.choose` shows that choosing $N=1+\lceil M_1(b-a)^2/(2e)\rceil$ makes the error at most $e$.

### 17.2 Recognizing infinitesimals and differentiating polynomials and rational functions

**Lemma 17.1 (Criterion for an infinitesimal).** In $\mathsf{F}_\varepsilon$, for a nonzero element $h\ne 0$ the following three conditions are equivalent.
1. For every positive rational $r>0$ we have $|h| < r$ (the infinitesimal condition).
2. $v(h) > 0$ (positive valuation).
3. $h\in\mathsf{O}_\varepsilon$ (membership in the finite part) and $\operatorname{st}(h) = 0$.

**Proof.** The equivalence $2\Leftrightarrow 3$ follows immediately from $v(h)=\nu(P)-\nu(Q)$ and the definition of $\operatorname{st}$. For $2\Rightarrow 1$, since $v(h)\ge 1$, the element $r-|h|$ is finite and has the sign of its standard part $r>0$. Conversely, suppose $v(h)\le 0$. If $v(h)<0$, then $|h|>1$. If $v(h)=0$, put $c=|\operatorname{st}(h)|>0$ and choose $r=c/2>0$. Then $\operatorname{st}(|h|-r)=c/2>0$, so $|h|>r$. Each case contradicts condition 1. □ (Stage 1, `S1.Ch17`. For Stage 2, see `B.Ch17` and `B.Ch17.Assm1` in Companion Paper II [2].)

**Theorem 17.2 (Polynomial difference quotient).** Let $P$ be an M-polynomial. Take a rational number (or an element of $\mathsf{O}_\varepsilon$) as the evaluation point $a$ and a nonzero infinitesimal $h$ with $v(h)>0$. There is a polynomial remainder with value $R_P(a,h)\in\mathsf{O}_\varepsilon$ (`MRF`) such that

$$
\frac{P(a+h) - P(a)}{h} = DP(a) + h\,R_P(a,h) \in \mathsf{O}_\varepsilon,\qquad
\operatorname{st}\!\left(\frac{P(a+h)-P(a)}{h}\right) = DP(\operatorname{st}(a))
$$

When $a\in\mathsf{Q}$, the right side of the second identity is the rational value $DP(a)$.

**Proof.** By induction on the list structure of $P$, prove the algebraic Taylor expansion $P(a+h) = P(a) + DP(a)h + h^2 R_P(a,h)$. The case $P=0$ is immediate. If $P(x)=c + x P_1(x)$, substitute the induction hypothesis $P_1(a+h)=P_1(a)+DP_1(a)h+h^2 R_{P_1}(a,h)$ and collect terms. The linear coefficient is $P_1(a)+a\,DP_1(a) = DP(a)$ and the factor multiplying $h^2$ is $DP_1(a)+(a+h)R_{P_1}(a,h)=:R_P(a,h)$. Since $a,h\in\mathsf{O}_\varepsilon$, we have $R_P(a,h)\in\mathsf{O}_\varepsilon$. Divide the difference by the nonzero $h$ and apply the ring homomorphism $\operatorname{st}$ of Theorem 12.4. The second term vanishes because $\operatorname{st}(h)=0$. Since $P$ has rational coefficients, $\operatorname{st}(DP(a))=DP(\operatorname{st}(a))$. The theorem `Ep.poly` takes a rational evaluation point. For a general finite element $a$ we can also carry out the calculation above by combining `M.dq` with `M.rF.fin` and `M.vF.st`. □ (Stage 1, `S1.Ch17`. For Stage 2, see `B.Ch17` in Companion Paper II [2].)

Extending this argument to rational functions $f=P/Q$ yields the quotient rule, independence of the representation, the chain rule, and the fundamental theorem.

**Theorem 17.3 (Difference quotient of a rational function).** Let $f=P/Q$ be a rational function. Suppose $Q(a)\ne 0$ at a rational point $a$, and let $h$ be a nonzero infinitesimal. Then $Q(a+h)\ne 0$, the difference quotient $(f(a+h)-f(a))/h$ belongs to $\mathsf{O}_\varepsilon$, and we have

$$
\operatorname{st}\!\left(\frac{f(a+h)-f(a)}{h}\right) = \frac{DP(a)\,Q(a) - P(a)\,DQ(a)}{Q(a)^2} =: Df(a).
$$

**Proof.** By Theorem 17.2, $\operatorname{st}(Q(a+h))=Q(a)\ne 0$, so $Q(a+h)$ is a unit of $\mathsf{O}_\varepsilon$ and in particular is nonzero. Taking a common denominator gives

$$
\frac{f(a+h)-f(a)}{h} = \frac{\frac{P(a+h)-P(a)}{h}\,Q(a) - P(a)\,\frac{Q(a+h)-Q(a)}{h}}{Q(a+h)\,Q(a)}
$$

Apply Theorems 12.4 and 17.2 to the two sides to obtain the result. □ (Stage 1, `S1.Ch17`. For Stage 2, see `B.Ch17` in Companion Paper II [2].)

**Corollary 17.4 (Independence of the representation).** At a rational point $a$, suppose two representations $P/Q$ and $P'/Q'$ satisfy $PQ'=P'Q$ and $Q(a)Q'(a)\ne 0$. Both give the same derivative $Df(a)$.

**Proof.** The two representations agree at $a$. At $a+\varepsilon$ as well, we have $f(a+\varepsilon)=P(a+\varepsilon)/Q(a+\varepsilon)=P'(a+\varepsilon)/Q'(a+\varepsilon)$. Thus for $h=\varepsilon$ the difference quotients agree as elements of $\mathsf{F}_\varepsilon$, and their standard parts $Df(a)$ agree too. A direct calculation starting from $D(PQ')=D(P'Q)$ gives the same conclusion. □ (Stage 1, `S1.Ch17`. For Stage 2, see `B.Ch17` in Companion Paper II [2].)

**Theorem 17.5 (Differentiation of a composite, or the chain rule).** Let $f,g$ be rational functions and $a$ a rational number. Suppose $f$ is defined at $a$ and $g$ is defined at $b=f(a)$. For any nonzero infinitesimal $h$, the value $g(f(a+h))$ is defined, the difference quotient belongs to $\mathsf{O}_\varepsilon$, and we have

$$
\operatorname{st}\!\left(\frac{g(f(a+h))-g(f(a))}{h}\right) = Dg(f(a))\cdot Df(a)
$$



**Proof.** Put $b=f(a)$, $k=f(a+h)-b$, and $u=k/h$. By Theorem 17.3, $u$ is finite with $\operatorname{st}(u)=Df(a)$. Hence $k=uh$ is also finite and $\operatorname{st}(k)=0$. Writing $g=R/S$ gives $\operatorname{st}(S(b+k))=S(b)\ne 0$, so the denominator of the outer function remains nonzero.

If $k=0$, then $u=0$ and the difference quotient of the composite is zero as well. If $k\ne0$, then
$$
\frac{g(b+k)-g(b)}{h}=\frac{g(b+k)-g(b)}{k}\cdot u.
$$
We can apply Theorem 17.3 to the first factor on the right too. Both factors are finite, so the product is finite and its standard part is $Dg(b)Df(a)$. The theorem `Ep.chain.dom` deals with the denominator of the outer function, and `Ep.chain` with the standard part of the difference quotient. □ (Stage 1, `S1.Ch17`. For Stage 2, see `B.Ch17` in Companion Paper II [2].)

**Theorem 17.6 (The $\varepsilon$ form of the fundamental theorem of calculus).** Let $P$ be an M-polynomial, $a$ a rational number, and $h$ a nonzero infinitesimal (in particular, we may take $h=\varepsilon$). For the integral function $F(x)=\int_a^x P(t)\,dt$ we have $(F(a+h)-F(a))/h \in \mathsf{O}_\varepsilon$ and $\operatorname{st}\bigl((F(a+h)-F(a))/h\bigr) = P(a)$.

**Proof.** Use the identity $D(\operatorname{MInt} P)=P$ in Theorem 17.2. The constant contributed by the lower endpoint cancels in the difference, giving the conclusion (`Ep.ftc1`). Reversing the operations, differentiation followed by formal integration gives $P(x)-P(0)$, so for all $x,y\in\mathsf F_\varepsilon$ we also have $\int_x^y DP=P(y)-P(x)$ (`Ep.ftc2`). □ (Stage 1, `S1.Ch17`. For Stage 2, see `B.Ch17` in Companion Paper II [2].)

### 17.3 Right and left $\varepsilon$-derivatives at slopes, corners, and jumps

Fix the step $h=\varepsilon$ and consider the **right $\varepsilon$-derivative** $D_\varepsilon^+ f(a) := (f(a+\varepsilon)-f(a))/\varepsilon$ and the **left $\varepsilon$-derivative** $D_\varepsilon^- f(a) := (f(a)-f(a-\varepsilon))/\varepsilon$. These are elements of $\mathsf{F}_\varepsilon$ in their own right, before we take standard parts.

**Lemma 17.7 (Distinguishing the two sides of a breakpoint).** For rationals $c < a < d$ we have $c < a-\varepsilon < a < a+\varepsilon < d$. □ (For Stage 2, see `B.Ch17` in Companion Paper II [2].)

Thus, for a piecewise rational function $f$ with rational breakpoints, evaluation at $a+\varepsilon$ always uses the formula on the open interval $(a,d)$ immediately to the right, namely $g$. Evaluation at $a-\varepsilon$ uses the formula on $(c,a)$ immediately to the left, namely $k$.

**Theorem 17.8 (One-sided $\varepsilon$-derivatives at a breakpoint).** Suppose a piecewise rational function $f$ has a breakpoint $a\in\mathsf{Q}$ at which its value $f(a)$ is rational. Suppose that for some rationals $c<a<d$ the function $f$ agrees on $(a,d)$ with a rational function $g$ and on $(c,a)$ with a rational function $k$. Both denominators of $g,k$ must be nonzero at $a$. Define the right jump $J^+ = g(a)-f(a)$ and the left jump $J^- = f(a)-k(a)$. Then the following hold.
1. **Right side.** If $J^+=0$, then $D_\varepsilon^+ f(a)$ is finite and its standard part is $Dg(a)$. If $J^+\ne 0$, the right difference quotient has valuation $-1$.
2. **Left side.** If $J^-=0$, then $D_\varepsilon^- f(a)$ is finite and its standard part is $Dk(a)$. If $J^-\ne 0$, the left difference quotient has valuation $-1$.

The following two identities hold whether or not there is a jump.

$$
\operatorname{st}(\varepsilon D_\varepsilon^+ f(a))=J^+,\qquad
\operatorname{st}(\varepsilon D_\varepsilon^- f(a))=J^-.
$$

**Proof.** By Lemma 17.7, $f(a+\varepsilon)=g(a+\varepsilon)$, so
$$
D_\varepsilon^+ f(a)=\frac{J^+}{\varepsilon}+\frac{g(a+\varepsilon)-g(a)}{\varepsilon}.
$$
The second term is finite and by Theorem 17.3 has standard part $Dg(a)$. If $J^+=0$, the first term vanishes. Multiply both sides by $\varepsilon$. Whether or not there is a jump, the result is finite with standard part $J^+$. If $J^+\ne0$, this product has valuation $0$. Since $v(\varepsilon)=1$, the valuation before multiplication was $-1$. The left side follows similarly by taking $h=-\varepsilon$. □ (Stage 1, `S1.Ch17`. For Stage 2, see `B.Ch17` and `B.Ch17.Assm2` in Companion Paper II [2].)

Allowing an arbitrary finite element as the value at the breakpoint changes what we can infer from a nonzero jump. Take $f(a)=\varepsilon$ and, immediately to the right, $g(x)=0$. Then $J^+=-\varepsilon\ne0$, yet the right difference quotient is $-1$ and has valuation $0$. The hypothesis used by `Ep.jump.v` is that the **standard part** of the jump is nonzero.

If neither side has a jump and $Dg(a)=Dk(a)$, the two one-sided first derivatives agree. For example, consider the function that for $x<0$ takes the value $0$ and for $x\ge0$ takes the value $x^2$. At the origin the left and right difference quotients are $0$ and $\varepsilon$ respectively. Both standard parts are $0$, yet the one-sided second derivatives differ. For $|x|$ at the origin, the two difference quotients are $-1$ and $1$. The corner survives taking standard parts.

**Proposition 17.9 (Information about the second derivative).** For an M-polynomial $P$ and a rational point $a$ we have $(D_\varepsilon^+ P(a) - D_\varepsilon^- P(a))/\varepsilon \in \mathsf{O}_\varepsilon$, and its standard part is the second derivative $D^2 P(a)$. In particular, if $D^2 P(a)\ne 0$ then $D_\varepsilon^+ P(a) - DP(a)$ has the sign of $D^2 P(a)$. Thus the infinitesimal term of the first difference quotient retains information about convexity or concavity.

**Proof.** The binomial expansion gives $P(a+t)=P(a)+DP(a)t+\tfrac12 D^2P(a)t^2+t^3 R(t)$. Substituting $t=\pm\varepsilon$ yields

$$
D_\varepsilon^\pm P(a)=DP(a)\pm\tfrac12 D^2P(a)\varepsilon+\varepsilon^2 R(\pm\varepsilon).
$$

Divide the difference between the right and left expressions by $\varepsilon$. Its constant term is $D^2P(a)$ and every remaining term has positive degree. Also, if $D^2P(a)\ne0$, subtracting $DP(a)$ from the right difference quotient leaves a lowest-degree term with coefficient $\tfrac12 D^2P(a)$. □ (Stage 1, `S1.Ch17`. For Stage 2, see `B.Ch17` in Companion Paper II [2].)

**Proposition 17.10 (Rules for $\varepsilon$-derivatives).** The right $\varepsilon$-derivative is linear and satisfies the exact shifted product rule $D_\varepsilon^+(fg)(a) = (D_\varepsilon^+ f(a))g(a+\varepsilon) + f(a)(D_\varepsilon^+ g(a))$. For the left derivative, replace $D_\varepsilon^+$ by $D_\varepsilon^-$ on both sides and replace $a+\varepsilon$ by $a-\varepsilon$.

**Proof.** Linearity follows by distributing the difference. In the difference of products $f(a+\varepsilon)g(a+\varepsilon)-f(a)g(a)$, subtract and add back $f(a)g(a+\varepsilon)$, then divide by $\varepsilon$. The same calculation with step $-\varepsilon$ gives the left-hand rule. □ (Stage 1, `S1.Ch17`. For Stage 2, see `B.Ch17` in Companion Paper II [2].)

#### Applying $\varphi$ after forming a difference quotient

For $f(x)=3x^2$ at $x=1$, compute the difference quotient using a nonzero rational $h$.

$$
\frac{3(1+h)^2-3}{h}=6+3h.
$$

With the positive step $h=1/(n+1)$ this is the response of $G(6,3)$. Thus $\varphi(G(6,3))=6+3\varepsilon$, which agrees with the right difference quotient computed directly in the field by taking $h=\varepsilon$ from the outset. The standard part is $6$, and the linear coefficient $3$ comes from the original quadratic term. For $f(x)=cx+d$ the same procedure gives $\varphi(G(c,0))=c$ (`Ep.q2.resp`, `Ex17.q2.phi`, `Ex17.q2`).

The same idea works for polynomial responses. The function `MVl` splits off the constant term, writing $P(X)=c+XQ(X)$, and computes $P(t)=c+tQ(t)$ recursively. Substitution preserves sums and products (`M.vl.add`, `M.vl.mul`). For example, the difference quotient of $f(x)=x^3$ at the origin is $h^2$, beyond the scope of the map $\varphi$ for linear expressions alone. Multiply two copies of the step $\varphi(G(0,1))$ to get $\varepsilon^2$. Substituting $1/(n+1)$ back into it recovers the difference quotient at every stage (`Phi.eval.n`, `Phi.eval.mul`).

#### When a denominator vanishes at one stage

The denominator of $R(X)=(1+X)/(X-1)$ is a nonzero polynomial. Yet when the step size is $t_n=1/(n+1)$, substituting its first value $t_0=1$ makes the denominator zero. At the next step $t_1=1/2$, the value is $-3$. The function `PhiRatAt` checks the denominator of the supplied representation at that stage. It returns `PhiNone` in the first case and, in the second, `PhiSome` wrapped around $-3$ (`Phi.at.cut`, `Phi.at.later`).

Likewise $(X-1)/(X-1)$ is undefined at $X=1$, although its reduced form $1/1$ has a value even at that stage (`Phi.at.hole`, `Phi.at.reduced`). This is why we used eventual agreement in Section 12.3. To check whether the calculation was defined at individual stages, keep the representation before cancellation.

### 17.4 Stage 1 definitions for Section 17 (`S1.Ch17`)

The 18 definitions of the Stage 1 module `S1.Ch17` give formal differentiation, polynomial evaluation, error bounds, formal integration, and rectangle sums. They also give the standard part, finiteness test, and Taylor remainder over $\mathsf{FN}$ and substitution into fraction representations by `PhiRatAt`.

```text
use S1.Ch16;
MDer = Y (λq.λa.a QN (λaa.λab.MAdd ab (MShift (q ab))));
MVl = Y (λq.λa.λb.a (Q (I Pos N0) (I Pos N1)) (λaa.λab.QAdd aa (QMul b (q ab b))));
MAb = Y (λq.λa.a QN (λaa.λab.QC (QAbs aa) (q ab)));
MBnd = λa.λb.MVl (MAb a) b;
MMR = λa.λb.MVl (MDer (MAb a)) b;
MCR = λa.λb.QMul (MVl (MDer (MDer (MAb a))) b) (Q (I Pos N1) (I Pos N2));
MIk = Y (λq.λa.λb.a QN (λaa.λab.MCons (QDiv aa (QOfN (S b))) (q ab (S b))));
MInt = λa.MShift (MIk a N0);
MDint = λa.λb.λc.QSub (MVl (MInt a) c) (MVl (MInt a) b);
MRs = Y (λq.λa.λb.λc.λd.d (Q (I Pos N0) (I Pos N1)) (λdp.QAdd (q a b c dp) (MVl a (QAdd b (QMul (QOfN dp) c)))));
MW = λa.λb.λc.λd.QMul (QDiv (QSub c b) (QOfN d)) (MRs a b (QDiv (QSub c b) (QOfN d)) d);
FNSt = λa.a (λap.FSt ap);
FNFin = λa.a (λap.FFin ap);
MVF = Y (λq.λa.λb.a FNZero (λaa.λab.FNAdd (FNQ aa) (FNMul b (q ab b))));
FNAbs = λa.a (λap.If (FLt ap (F QN (QC (Q (I Pos N1) (I Pos N1)) QN))) (FV2 (FNorm (FNeg ap))) (FV2 ap));
FNV = λa.a (λap.FV ap);
MRF = Y (λq.λa.λb.λc.a FNZero (λaa.λab.FNAdd (MVF (MDer ab) b) (FNMul (FNAdd b c) (q ab b c))));
PhiRatAt = λx.λt.x (λp.λq.If (FOk x) (If (QEqv (MVl q t) (Q (I Pos N0) (I Pos N1))) PhiNone (PhiSome (QDiv (MVl p t) (MVl q t)))) PhiNone);
```

## 18. Two Notions of Precision and the Approximation of Exact Elements

In an ordered field with an infinitesimal $\varepsilon$, requiring an error below the rational number $2^{-p}$ behaves quite differently from requiring an error below an arbitrary positive element, which may itself be infinitesimal, for example $\varepsilon^2$. We write $\delta\in\mathsf{F}_\varepsilon$ for such a tolerance. This section distinguishes the two requirements and connects exact algebraic elements with rational interval approximations.

### 18.1 Rational precision and full precision

1. **Rational precision.** We specify a positive rational $\delta$ as the tolerance. The distance from the constant sequence $0$ to $\varepsilon$ is always $\varepsilon<\delta$. Thus this sequence approaches both $0$ and $\varepsilon$. Limits in this sense need not be unique (module `B.Ch18`, theorems `Pr.c0.zero`, `Pr.c0.eps`, and `Pr.ne`).
2. **Full precision.** Any positive element of the ordered field in question may serve as a tolerance. Given two distinct limits $x,y$, put $\delta=|x-y|/3$. For one and the same sufficiently late term $s_n$ we would have $|x-y|\le |x-s_n|+|s_n-y|<2\delta$, a contradiction. Thus a limit, if it exists, is unique. In `B.Ch18.Assm`, the theorem `Pr.uniq` considers two candidates for the limit of the same sequence in $\mathsf F_\varepsilon$. For each candidate we supply a procedure that takes a positive element and returns a stage from which the error stays below it.

The distinction also appears for $1/(n+1)$. Let a positive rational tolerance have denominator $m$. When $n\ge m$ we have $1/(n+1)<1/m$, so the sequence approaches $0$ at rational precision. At full precision it converges to no element. If it converged, any two sufficiently late consecutive terms would both be within $\varepsilon$ of the limit. Yet the difference between them, $1/((n+1)(n+2))$, is a positive rational and hence always exceeds $2\varepsilon$ (module `B.Ch18.Assm`, theorem `Pr.no.lim`).

Distinguish convergence of a sequence indexed by natural numbers from the choice of a step within the field. For a polynomial $P$, for instance, suppose we have a bound $|a|+1\le B$ with rational $B$. Put $C=(D^2|P|)(B)/2$. When $0<|h|\le1$, the difference quotient differs from $DP(a)$ in absolute value by at most $C|h|$ (`Ep.full`). For any positive $\delta\in\mathsf F_\varepsilon$, however small, choose
$$
h_0=\frac{\delta}{(C+1)(1+\delta)}
$$
Then $0<h_0<1$ and $Ch_0<\delta$. The theorem `Ep.full.h` verifies the error bound for this $h_0$. The same bound works for all $0<|h|\le h_0$.

For the reciprocal function $f(x)=1/x$ we need no rational upper bound. If $a\ne0$ and $0<|h|<|a|/2$ then $a+h\ne0$, and

$$
\left|\frac{\frac{1}{a+h}-\frac{1}{a}}{h} - \left(-\frac{1}{a^2}\right)\right| = \frac{|h|}{a^2 |a+h|}
$$

Since $|a+h|>|a|/2$, the condition $0<|h|<\min(|a|/2,\,|a|^3\delta/2)$ makes the error smaller than $\delta$ (`Rc.delta`). We need not restrict the step to $1/(n+1)$.

**Extension to general rational functions.** We give the remaining argument in prose. Let $f=P/Q$ with $Q(a)\ne0$. Subtract $Df(a)$ from the difference quotient and put the result over a common denominator to obtain
$$
\frac{f(a+h)-f(a)}h-Df(a)=\frac{hR(h)}{Q(a+h)Q(a)^2}
$$
Indeed, the constant term of $P(a+h)Q(a)-P(a)Q(a+h)$ vanishes, and the linear coefficient is $DP(a)Q(a)-P(a)DQ(a)$. After one factor of $h$ is canceled, subtracting the derivative again makes the constant term vanish, so we can factor out $h$ from what remains.

Write $Q(a+h)=Q(a)+hS(h)$. For $R,S$, let the sums of the absolute values of their coefficients be $A,B$ respectively. These bounds may themselves be elements of the field. For $0<|h|<1$ we have $|R(h)|\le A,\ |S(h)|\le B$. Require in addition that
$$
|h|<\min\left(\frac{|Q(a)|}{2(B+1)},\ \frac{\delta |Q(a)|^3}{2(A+1)}\right)
$$
Then $|Q(a+h)|>|Q(a)|/2$, and the error above is less than $\delta$. Thus we may prescribe any positive element as the tolerance.

### 18.2 Relating exact elements to approximations and bounding infinitesimal errors

We give two propositions relating elements constructed in exact types, such as the element of the extension $\mathsf{T}$ given by $\sigma=(0,1)$ with $\sigma^2=2$, to the rational interval approximations of Section 15.

**Proposition 18.1 (An exact element and a finite approximation).** Suppose the rationals $L,U$ satisfy $0\le L\le U$ and $L^2\le2\le U^2$. In the ordered extension $\mathsf T$ we have $\iota(L)\le\sigma\le\iota(U)$, and for the midpoint $m=(L+U)/2$ we have $|\iota(m)-\sigma|\le\iota((U-L)/2)$. Thus the intervals at every stage of bisection or Newton iteration bracket $\sigma$, and the midpoint error is at most half the width.

**Proof.** The field $\mathsf{T}$ is ordered and $\sigma>0,\;\iota(L)\ge 0$. If $\sigma < \iota(L)$, monotonicity of squaring on nonnegative elements would give $(2,0)=\sigma^2 < \iota(L)^2 = \iota(L^2)$, contradicting $L^2\le 2$. Hence $\iota(L)\le\sigma$, and similarly $\sigma\le\iota(U)$. The distance from either endpoint is therefore at most $\iota(U-L)$. Subtracting $\iota(m)$ throughout the two-sided inequality shows that the distance from the midpoint is at most half that bound (`Pr18.mid`). If the width is at most $2^{-p}$, the half-width is at most $2^{-(p+1)}$ (`Pr18.w`). □ (Stage 1, `S1.Ch18`. For Stage 2, see `B.Ch18` in Companion Paper II [2].)

**Proposition 18.2 (Infinitesimal error and rational precision).** For a rational $q\in\mathsf{Q}$, an integer $k\in\mathsf{Z}$, and a natural number $p\in\mathsf{N}$, in $\mathsf{F}_\varepsilon$ we always have $|(q+k\varepsilon) - q| = |k|\varepsilon < 2^{-p}$. Thus if all we need is an approximation to $q+k\varepsilon$ at rational precision $2^{-p}$, the rational $q$ meets the error bound for every $p$. But when $k\ne0$, the singleton interval $[q,q]$ does not contain $q+k\varepsilon$. To guarantee enclosure as well, we can use $[q-2^{-(p+1)},q+2^{-(p+1)}]$, whose width is $2^{-p}$.

**Proof.** When $k=0$, we have $0 < 2^{-p}$. When $k\ne 0$, we have $|k|\ge 1$, so taking the positive rational $r = 2^{-p}/|k| > 0$ in the inequality $\varepsilon < r$ of Theorem 12.3 gives $|k|\varepsilon < 2^{-p}$. □ (Stage 1, `S1.Ch18`. For Stage 2, see `B.Ch18` in Companion Paper II [2].)

The theorem `Pr18.keps` allows rational coefficients and any positive rational error bound. In the extension as well, if $|\iota(r)-\sigma|\le\iota(2^{-(p+1)})$ then $|\iota(r)-(\sigma+\iota(k\varepsilon))|<\iota(2^{-p})$ (`Pr18.2b`). Even though they can share approximations, $\sigma$ and $\sigma+\iota(\varepsilon)$ are distinct (`Pr18.2ne`).

### 18.3 Stage 1 definitions for Section 18 (`S1.Ch18`)

For the ordered extension $\mathsf{T}$ the absolute value function `TAbs` is the sole definition of the Stage 1 module `S1.Ch18`.

```text
use S1.Ch17;
TAbs = λa.a (λaa.λab.If (TLt (TP aa ab) TZero) (TNeg (TP aa ab)) (TP aa ab));
```

## 19. Repeating Decimals and Two Infinitesimals

The rational value of the repeating decimal record `0._9` is $1$. But suppose we write the digit $9$ exactly $n$ times and stop. How much must we add to reach $1$? The remainder is exactly $10^{-n}$. Choose this as the step size and we can follow the decimal calculation using linear expressions throughout.

### 19.1 Recording repeating digits, evaluating them, and generating lower and upper bounds

We represent a nonnegative repeating decimal (such as `0._3` or `0._9`) by a five-tuple. It contains the integer part $I$, the nonrepeating part $A$ with length $k\ge 0$ and $0\le A<10^k$, and the repeating block $B$ with length $m\ge 1$ and $0\le B < 10^m$. Keeping the lengths lets us distinguish, for example, a repeating block `03` from `3`. From one record we will obtain three quantities.
1. **Direct rational evaluation $\operatorname{val}$ (`DcVal`).** Use the following rational expression corresponding to the geometric series formula.

$$
\operatorname{val}(I,A,k,B,m) := I + \frac{A}{10^k} + \frac{B}{10^k(10^m - 1)} \in \mathsf{Q}.
$$

For `0._3` ($I=0,A=0,k=0,B=3,m=1$) we get $\operatorname{val}=3/9=1/3$, and for `0._9` ($B=9,m=1$) we get $\operatorname{val}=9/9=1$.

2. **Lower sequence of partial sums.** Write the repeating block $n$ times and denote the resulting terminating decimal by $D_n$. The function `DcGs` computes the sum of the repeating part.

$$
D_n=I+\frac{A}{10^k}+\sum_{j=1}^{n}\frac{B}{10^{k+mj}}.
$$

For `0._3` we have $D_n=\tfrac13(1-10^{-n})$ (`DcD`). For `0._9` we write $S_n=1-10^{-n}$ (`DcS`), to distinguish the two sequences.

3. **Upper sequence.** Add one unit in the last place, setting $U_n=D_n+10^{-k-mn}$. The function `DcU` computes this for `0._3`.

Since $0\le B\le 10^m-1$, the remainder satisfies

$$
0\le\operatorname{val}(I,A,k,B,m)-D_n
=\frac{B}{10^m-1}\,10^{-k-mn}\le 10^{-k-mn}
$$

The lower endpoint $D_n$ never decreases, and $U_n-U_{n+1}=(10^m-1-B)10^{-k-m(n+1)}\ge0$. Thus the intervals $[D_n,U_n]$ are nested and bracket the rational value. For `0._9` the upper endpoint stays at $1$ from the beginning. Only the lower endpoint moves.

The theorem `Dc.val.sum` verifies the finite geometric sum formula for a positive block length. The bounds on the digits above enter when we use the formula to bound the remainder. The strict increase and decrease proved by `Dc.d.inc` and `Dc.u.dec` apply to `0._3`.

### 19.2 Geometric generation records and the common ratio

For $G(q,b)$ in Section 10, the response at stage $n$ differed from $q$ by $b/(n+1)$. When we append a block of $m$ repeating digits at each step, the difference follows a geometric progression with common ratio $r=10^{-m}$ ($0<r<1$) and term $b\cdot r^n$. Define a **geometric generation record** $H(q,b,r)$ with constructor `HG q b r`. For rationals $q,b,r$ in normal form the condition $0<r<1$ is checked by `HGOk`. At stage $n$ the response (`HGX`) is defined as follows.

$$
X_{q,b,r}(0)=q+b,\qquad
X_{q,b,r}(n+1)=q+r\bigl(X_{q,b,r}(n)-q\bigr).
$$

Induction on $n$ gives the following expressions. Each use of the recurrence increases the exponent of the common ratio $r$ by one.

$$
X_{q,b,r}(n)=q+b\,r^n,\qquad
X_{q,b,r}(n+1)=q+b\,r^{n+1}.
$$

**Proposition 19.1 (Finite error guarantee for the geometric family).** Given a valid geometric generation record $H(q,b,r)$ with $0<r<1$ and any positive rational $\delta>0$, we can compute in finitely many steps a natural number $N$ such that for every $n\ge N$ we have $|X_{q,b,r}(n) - q| = |b|r^n < \delta$.

**Proof.** Set $\alpha=(1-r)/r>0$ and take
$$
N=\left\lceil\frac{|b|}{\alpha\delta}\right\rceil
$$
For $n\ge N$, Bernoulli’s inequality gives $r^{-n}=(1+\alpha)^n\ge 1+n\alpha>n\alpha\ge |b|/\delta$. Hence $|b|r^n<\delta$. When $b=0$, the same formula gives $N=0$. □ (Stage 1, `S1.Ch19`. For Stage 2, see Companion Paper II [2], module `B.Ch19`, theorems `Q.bern` and `HG.contract`.)

**Proposition 19.2 ($\varphi$ for a geometric step size).** Fix the common ratio $0<r<1$ of a valid geometric generation record and put $t_n=r^n$. Denote the symbol for this step size by $\varepsilon_r$. On geometric generation records the map of Section 12.3 gives

$$
\varphi_r\bigl(H(q,b,r)\bigr)=q+b\varepsilon_r
$$

Substituting $r^n$ in this expression recovers the response at stage $n$. When adding two records with the same $r$, we add constant terms together and linear coefficients together. A product may also have a quadratic term.

**Proof.** Take $q=0,b=1$ in Proposition 19.1. Then the step size $r^n$ satisfies the conditions of Section 12.3. In the response $q+b r^n$ replace $r^n$ by $\varepsilon_r$. The rest follows by adding and multiplying linear expressions. □ (`HG.phi.at`, `HG.phi.add`, `HG.phi.mul`)

At Stage 1, `HPhi (HG q b r)` returns `AtRate r (LinQ b q)`. We can read off the common ratio with `HRate` and the expression with `HBody`. Given rationals in normal form, `HCheck` checks $0<r<1$. The functions `HPhiAdd` and `HPhiMul` compute a sum and a product when the ratios agree, returning `PhiNone` if they differ. This check lets us compute with one indeterminate. Even when the ratios differ, it may be possible to put the two step sizes in a common field. Section 19.7 shows how.

**Building $H$ from a repeating decimal record.** Write the rational value from Section 19.1 as $q$ and set $c=B/(10^m-1)$. Then $0\le c\le1$. The formula for the remainder gives

$$
D_n=q-\frac{c}{10^k}(10^{-m})^n,\qquad
U_n=q+\frac{1-c}{10^k}(10^{-m})^n
$$

Thus the record generating the lower endpoint is $H(q,-c/10^k,10^{-m})$ (`DcH`), and the record generating the upper endpoint is $H(q,(1-c)/10^k,10^{-m})$.

Using the same step size for both endpoints gives, in lower-to-upper order,

$$
q-\frac{c}{10^k}\varepsilon_{10^{-m}},\qquad
q+\frac{1-c}{10^k}\varepsilon_{10^{-m}}
$$

The difference is $10^{-k}\varepsilon_{10^{-m}}$, independent of $c$. If $c=0$ the lower endpoint, and if $c=1$ the upper endpoint, equals $q$ from the start.

**One digit or one block.** When we read one decimal digit at a time, we denote the symbol for $10^{-n}$ by $\eta=\varepsilon_{1/10}$. Stage $n$ of a record that reads two digits at a time is stage $2n$ of the one-digit record. Since $(10^{-2})^n=(10^{-n})^2$, expressing both with the same stage index $n$ sends $\varepsilon_{1/100}$ to $\eta^2$. Similarly, grouping $m$ digits at a time sends $\varepsilon_{10^{-m}}$ to $\eta^m$. This conversion does more than test whether two common ratios agree.

### 19.3 The equality $0.999\ldots=1$ and computations with finite truncations

Write the digit $9$ after the decimal point $n$ times and call the result $S_n$. Writing the digit $3$ there $n$ times gives $D_n$. At $n=0$ we have yet to write a single digit.

| Digits $n$ | $D_n$ | $S_n$ | $1-S_n$ |
|---|---|---|---|
| $0$ | $0$ | $0$ | $1$ |
| $1$ | $0.3$ | $0.9$ | $0.1$ |
| $2$ | $0.33$ | $0.99$ | $0.01$ |
| $3$ | $0.333$ | $0.999$ | $0.001$ |

**Theorem 19.3 (Images of truncations and the factor of three).** For the sequences $S_n$ and $D_n$, denote their respective generation records by $S,D$. With the same one-digit step size we have

$$
\begin{aligned}
\varphi_{1/10}(S)&=1-\eta<1,\\
\varphi_{1/10}(D)&=\tfrac13-\tfrac13\eta,\\
3\varphi_{1/10}(D)&=\varphi_{1/10}(S).
\end{aligned}
$$

**Proof.** The finite geometric sum gives $S_n=1-10^{-n}$ and $D_n=(1-10^{-n})/3$. By Proposition 19.2 we may replace $10^{-n}$ by the same symbol $\eta$ in both expressions. Since $\eta>0$, we have $1-\eta<1$, and multiplying the second expression by three gives the first. □ (`Dc.s.cf`, `Dc.H.d`, `Dc.t193`, `Dc.t193.lt`, `Dc.three.d`, `Dc.phi.three`)

The equality $3D_n=S_n$ at each stage survives application of $\varphi$ intact. The rational evaluation $\operatorname{val}(0,0,0,9,1)=9/9=1$ and the ordinary real limit $\lim_{n\to\infty}S_n=1$ both agree with $\operatorname{st}(1-\eta)=1$. The familiar decimal equality $0.999\ldots=1$ holds in this sense. Writing $1-\eta$ retains one further piece of information. We can read off the shortfall after $n$ digits by substituting $\eta=10^{-n}$.

#### What happens to the digit count when we multiply by ten?

Multiplying $0.999$ by ten gives $9.99$. Remove the integer part $9$ and what remains is $0.99$, one digit shorter than the original decimal. For every $n\ge0$ we have

$$
10S_{n+1}=9+S_n
$$

To express $S_{n+1}$ and $S_n$ in terms of the same index $n$, use the step size $\eta/10$ on the left. Indeed,

$$
10(1-\eta/10)=9+(1-\eta).
$$

If instead we keep the same digit count, multiply by ten, and subtract the original number, we obtain $10S_n-S_n=9-9\cdot10^{-n}$. The corresponding identity is $10(1-\eta)-(1-\eta)=9-9\eta$. The two calculations use different indices. Taking standard parts in either gives the familiar textbook equation $10x-x=9$ (`Dc.phi.shift`, `Dc.phi.sub`).

If we choose to start at $n=0$ with $0.9$, the record returns $S_{n+1}$ and its image is $1-\eta/10$. Reading `0._99` one block at a time returns $S_{2n}$, with image $1-\eta^2$. Even for the same decimal, the expression depends on how many digits we read in a step.

### 19.4 Arithmetic with two step sizes

Triple $0.33$ and the result falls short of $1$ by $0.01$. What multiple of the step size used in Section 10 is this shortfall? At the two-digit stage our unit of comparison is $1/(2+1)=1/3$, so the answer is $0.03$ times that unit.

The factor varies with the number of digits. Write the two step sizes as

$$
t_n=\frac{1}{n+1},\qquad u_n=10^{-n}\qquad(n=0,1,2,\ldots)
$$

Since $1-3D_n=u_n$, the factor we seek is given in the last column below.

| $n$ | $t_n$ | $1-3D_n$ | $(1-3D_n)/t_n$ |
|---|---|---|---|
| $0$ | $1$ | $1$ | $1$ |
| $1$ | $1/2$ | $1/10$ | $2/10$ |
| $2$ | $1/3$ | $1/100$ | $3/100$ |
| $3$ | $1/4$ | $1/1000$ | $4/1000$ |

We want to read both sequences at the same stage and represent their quotient $u_n/t_n$ by a single expression $\eta/\varepsilon$. So we keep both symbols, one for $t_n$, namely $\varepsilon$, and one for $u_n$, namely $\eta$.

#### A polynomial in each coefficient

In Section 12 our coefficients were rational numbers. Now take polynomials in $\varepsilon$ as the coefficients of a polynomial in $\eta$. Consider, for example,

$$
(1+2\varepsilon)-\varepsilon\eta+3\eta^2
$$

Reading the coefficients from lowest degree to highest gives $[\,1+2\varepsilon,-\varepsilon,3\,]$. Reading each coefficient in the same order gives $[\,[1,2],[0,-1],[3]\,]$. We trim trailing zeros from both the inner and outer lists but retain internal zeros to mark positions. The empty list represents the zero polynomial.

Write a bivariate polynomial with rational coefficients as $P(X,Y)=\sum_j A_j(X)Y^j$. Substitute for $X,Y$ the symbols $\varepsilon,\eta$ respectively and form the following fractions.

$$
\mathsf F_{\varepsilon,\eta}
=\operatorname{Frac}\bigl((\mathbb Q[\varepsilon])[\eta]\bigr)
=\mathbb Q(\varepsilon,\eta),\qquad
\frac{P(\varepsilon,\eta)}{Q(\varepsilon,\eta)},\quad Q\ne0.
$$

Here $\operatorname{Frac}$ denotes the operation of passing from an integral domain to its field of fractions. The condition $Q\ne0$ means that at least one coefficient is nonzero. We treat denominators that vanish at a particular stage in Section 19.6.

**Theorem 19.4 (A field with two step sizes).** Define equality of fractions by $P/Q=R/S\iff PS=RQ$. Then the following rules for arithmetic make $\mathsf F_{\varepsilon,\eta}$ a field.

$$
\begin{aligned}
 \frac P Q\mathbin{\pm}\frac R S&=\frac{PS\pm RQ}{QS},\\
 \frac P Q\cdot\frac R S&=\frac{PR}{QS},\\
 \frac P Q\div\frac R S&=\frac{PS}{QR}\quad(R\ne0).
\end{aligned}
$$

Fractions in $\varepsilon$ alone and fractions in $\eta$ alone both embed in this field, preserving equality and all four operations.

**Proof.** Multiply two nonzero polynomials as polynomials in $\eta$. The leading coefficient is the product of their leading coefficients. Since the ring $\mathbb Q[\varepsilon]$ of Section 12 has no zero divisors, that product is nonzero. Thus the bivariate polynomial ring also has no zero divisors.

Reflexivity and symmetry of equality follow from the definition. From $PS=RQ$ and $RV=US$ we get $PSV=RQV=USQ$. Cancel the common factor, using $S\ne0$, to obtain $PV=UQ$. This proves transitivity.

Suppose $PQ'=P'Q$ and $RS'=R'S$. For addition, for example, we have

$$
(PS+RQ)Q'S'=(P'S'+R'Q')QS
$$

by expanding both sides. The same two identities work for subtraction and multiplication. If $R\ne0$, then $R'\ne0$ and the reciprocal fractions satisfy $SR'=S'R$. Hence the result is independent of the representations used. After clearing denominators, associativity, commutativity, and distributivity reduce to the polynomial laws. Zero and one are $0/1$ and $1/1$, the additive inverse is $-P/Q$, and the multiplicative inverse of a nonzero element is $Q/P$.

Embed a polynomial in $\varepsilon$ as a constant with respect to $\eta$. Embed a polynomial in $\eta$ by making each coefficient a constant with respect to $\varepsilon$. Either way, nonzero coefficients survive, and sums and products are computed as before. The difference of cross products becomes zero after the embedding if and only if it was zero to begin with. □

Allowing the coefficients in $\eta$ to be rational functions of $\varepsilon$ gives another presentation of the same field, $\mathbb Q(\varepsilon)(\eta)$. Clear all the denominators of the finitely many coefficients appearing in the numerator and denominator by multiplying through by their product. This recovers our nested coefficient lists.

#### Multiplying out and dividing back

$$
(\varepsilon+\eta)(\varepsilon-\eta)=\varepsilon^2-\eta^2,\qquad
\frac{\varepsilon^2-\eta^2}{\varepsilon-\eta}=\varepsilon+\eta.
$$

In the first identity the terms in $\varepsilon\eta$ cancel. Division in the second is possible because the two terms of $\varepsilon-\eta$ occupy different positions, so this polynomial is nonzero. We cannot divide by $\eta-\eta$.

### 19.5 Which is smaller?

At $n=1$ the value $u_1=1/10$ is greater than $t_1^4=1/16$. Yet at $n=4$ we have $1/10000<1/625$. Could the inequality reverse again later?

**Lemma 19.5 (A threshold from the degree).** Fix a positive integer $k$. If $n\ge k^2$ then

$$
(n+1)^k<10^n,\qquad 0<u_n<t_n^k.
$$

**Proof.** Divide to obtain $n=mk+r$ with $0\le r<k$. Then $m\ge k$. The inequality $m+1\le 2^m$ follows by induction starting at $m=0$, since $m+2\le 2(m+1)$. Consequently

$$
n+1\le(m+1)k<(m+1)^2\le 4^m\le10^m.
$$

Raising the two ends to the power $k$ gives $(n+1)^k<10^{mk}\le10^n$. □

The threshold need not be the least possible. For $k=4$ the lemma gives a guarantee from $n=16$ onward. In fact, for $n\ge4$ the ratio $u_n/t_n^4$ changes at each step by a factor of $((n+2)/(n+1))^4/10\le(6/5)^4/10<1$. Thus there is no further reversal from stage $4$ onward.

**Theorem 19.6 (Sign and order).** Consider the terms of a nonzero polynomial $P$. First collect the terms of least degree in $Y$. Among them take the term of least degree in $X$, say $aX^iY^j$. From the coefficient lists we can compute a natural number $N(P)$ such that for all $n\ge N(P)$ we have

$$
\operatorname{sgn} P(t_n,u_n)=\operatorname{sgn} a
$$

In particular, $P(t_n,u_n)$ is nonzero throughout this range.

**Proof.** Collect like monomials and discard zero terms. Separate the chosen term from the rest by writing

$$
P(X,Y)=Y^j\bigl(X^i a+X^{i+1}C(X)+YB(X,Y)\bigr).
$$

For $C$ and $B$, denote the sums of the absolute values of all their coefficients by $b,c$ respectively and put $M=b+c$. For either $C$ or $B$ that vanishes identically, take the corresponding sum to be $0$. Define the threshold by

$$
N(P)=\max\left\{(i+1)^2,\left\lceil\frac{M}{|a|}\right\rceil\right\}
$$

Take $n\ge N(P)$ and abbreviate $t=t_n,\ u=u_n$. Since $0<t,u\le1$, we have $|C(t)|\le b,\ |B(t,u)|\le c$. Applying Lemma 19.5 with $k=i+1$ gives $u<t^{i+1}$. Also, $n+1>M/|a|$ implies $Mt<|a|$. Hence

$$
\begin{aligned}
|t^{i+1}C(t)+uB(t,u)|
 &\le t^{i+1}b+uc\\
 &\le t^{i+1}(b+c)\\
 &=t^i Mt<t^i|a|.
\end{aligned}
$$

Even the sum of all the remaining terms cannot change the sign of $t^i a$. The factor $u^j$ taken outside is positive, so multiplying it back in preserves the sign. □

For the zero polynomial set $N(0)=0$. Its value is zero at every stage and we perform no division by $|a|$.

The function `BiRest` sums the absolute values of the coefficients after the selected term in the first nonzero row and all coefficients in later rows. With this sum as $M$, the function `BiTime` computes the maximum of the two numbers above.

Define the sign of a fraction as the product of the signs of its numerator and denominator, and write $x<y$ when $y-x$ is positive. Representations with equal cross products have the same sign. For the field operations of Section 19.4 this order satisfies trichotomy and transitivity and is preserved by addition and by multiplication by a positive element. These order laws follow in `B.Ch19` from arithmetic on coefficients. Theorem 19.8 in the next section connects them with rational comparisons at individual stages.

For instance, in $\varepsilon^{100}-\eta$ the only term of degree zero in $\eta$ is $\varepsilon^{100}$. Its coefficient is positive, so $\eta<\varepsilon^{100}$. More generally,

$$
0<\eta<\varepsilon^k\quad(k=0,1,2,\ldots).
$$

In fact, for every positive element $P(\varepsilon)/Q(\varepsilon)$ of $\mathsf F_\varepsilon$ we have

$$
\frac{P(\varepsilon)}{Q(\varepsilon)}-\eta
=\frac{P(\varepsilon)-\eta Q(\varepsilon)}{Q(\varepsilon)}>0.
$$

In the numerator the part of degree zero in $\eta$ is exactly $P$, so its sign is unchanged by the subtraction. Thus $\eta$ cannot be written as a rational expression in $\varepsilon$ alone.

### 19.6 A map that reads both steps at the same stage, and the standard part

**Proposition 19.7 ($\varphi$ for two step sizes).** Specify a numerator $P$ and a denominator $Q$ that is a nonzero polynomial. At stage $n$ let the record return $P(t_n,u_n)/Q(t_n,u_n)$, with no value at stages where the denominator vanishes. Denote this record by $r_{P,Q}$. Identify two records if, from some stage onward, both return a value at every stage and those values agree. Then the map

$$
\varphi_{t,u}([r_{P,Q}])
=\frac{P(\varepsilon,\eta)}{Q(\varepsilon,\eta)}
$$

is an isomorphism of ordered fields from the equivalence classes of these records onto $\mathsf F_{\varepsilon,\eta}$. We likewise order records by inequalities that hold at every stage from some point onward.

The key to this proposition is that we can actually specify “some stage.” For two representations we will give a simultaneous guarantee that the values are defined and that the comparison is correct.

#### From what stage can we compare two representations?

**Theorem 19.8 (A threshold guaranteeing agreement of comparisons).** Given any two valid fraction representations $x=P/Q,\ y=R/S$, we can compute a natural number $N(x,y)$. For every $n\ge N(x,y)$, both records have rational values $x_n,y_n$ and all three equivalences hold.

$$
\begin{aligned}
 x_n=y_n &\iff x=y,\\
 x_n<y_n &\iff x<y,\\
 x_n>y_n &\iff x>y.
\end{aligned}
$$

On the left we compare rational values at stage $n$. On the right we compare elements of $\mathsf F_{\varepsilon,\eta}$.

**Proof.** Since we test $x<y$ by the sign of $y-x$, take the difference of cross products in the order $D=RQ-PS$. Using the thresholds of Theorem 19.6, set

$$
N(x,y)=\max\{N(Q),N(S),N(D)\}
$$

Assume $n\ge N(x,y)$. Abbreviate $Q(t_n,u_n)$ as $Q_n$ and define $S_n,D_n$ similarly. Both $Q_n$ and $S_n$ are nonzero, and

$$
y_n-x_n=\frac{D_n}{S_nQ_n}
$$

If $D$ is the zero polynomial, then $D_n=0$. Otherwise $D_n$ is nonzero with the sign of the first nonzero coefficient of $D$. Applying the corresponding sign agreements to $Q_n,S_n$ gives

$$
\operatorname{sgn}(y_n-x_n)
=\operatorname{sgn}(D_n)\operatorname{sgn}(S_n)\operatorname{sgn}(Q_n)
=\operatorname{sgn}(y-x).
$$

Keeping both denominator signs accounts for the case in which exactly one denominator is negative. The three cases of a zero, positive, or negative difference give the conclusion. □

#### Proof of Proposition 19.7

**Equality and order.** If $x=y$ in the field, Theorem 19.8 gives equality of the values from stage $N(x,y)$ onward. Conversely, suppose the values agree at every stage starting at $m$. Choose a single stage that meets both requirements.

$$
n_*=\max\{m,N(x,y)\}.
$$

Since $n_*\ge m$ we have $x_{n_*}=y_{n_*}$, and since $n_*\ge N(x,y)$ we conclude $x=y$. Thus the map is well defined and injective. Reading at the same stage gives the converse implication for each strict inequality as well.

**Arithmetic.** Use the fraction formulas of Theorem 19.4 for sums, differences, and products. At every stage where both denominators are nonzero, performing the operation before substitution gives the same value as substituting first and then performing the rational operation. The quotient $x/y$ requires $y\ne0$. In this case $R$ is a nonzero polynomial, so we use

$$
N_{\mathrm{div}}(x,y)=\max\{N(Q),N(S),N(R)\}
$$

From this stage onward, both $x_n,y_n$ are defined and $y_n\ne0$. Thus the two ways of computing the quotient agree as well. For every operation, replacing the inputs by equivalent representations gives an equivalent output record.

**Inverse map.** From any valid representation $P/Q$ form $r_{P,Q}$ with the same coefficient lists. Applying $\varphi_{t,u}$ recovers the original fraction. Starting from a record likewise recovers the same generation rule. Our argument for equality shows that the two round trips work on equivalence classes as well. □

#### Reaching the same value and agreeing at the same stage

The value $10^{-n}$ occurs in the sequence $1/(n+1)$ as well. More precisely,

$$
u_n=t_{10^n-1}.
$$

For example, $u_2=t_{99}=1/100$. This identity tells us at which stage to read one of the sequences. Read both at stage $2$ instead, and $t_2=1/3$ differs from $u_2$.

Advancing both indices by one gives $t_{n+1}=t_n/(1+t_n)$ and $u_{n+1}=u_n/10$, so we make the following substitutions simultaneously in a single expression.

$$
\varepsilon\longmapsto\frac{\varepsilon}{1+\varepsilon},
\qquad \eta\longmapsto\frac{\eta}{10}
$$

Replacing $n$ by $2n+1$ gives the substitutions $\varepsilon\mapsto\varepsilon/2$ and $\eta\mapsto\eta^2/10$. Changing just one symbol would put the two terms at different stages.

#### Can we cancel before substituting?

In the field $(\varepsilon-\eta)/(\varepsilon-\eta)=1$. Yet $t_0=u_0=1$, so substituting $n=0$ into the original fraction gives $0/0$. The reduced form $1/1$ returns $1$ even at this stage. To determine whether the value was defined at a particular stage, we need the original representation.

#### Reading the standard part in two steps

Set the standard part of zero equal to zero. Write a nonzero fraction in the form

$$
x=\eta^{j-\ell}
\frac{A(\varepsilon)+\eta B(\varepsilon,\eta)}
     {C(\varepsilon)+\eta D(\varepsilon,\eta)},\qquad A,C\ne0
$$

Here $j,\ell$ are the least degrees in $\eta$ of the numerator and denominator respectively. If the absolute value of $x$ is less than some natural number, we call $x$ finite.

| Least degrees | Finiteness and standard part |
|---|---|
| $j>\ell$ | Finite with standard part $0$ |
| $j=\ell$ | Finite precisely when $A/C$ is finite in $\mathsf F_\varepsilon$, with standard part $\operatorname{st}(A/C)$ |
| $j<\ell$ | Greater in absolute value than every natural number, with no standard part |

In the first row, for any positive rational $r$ the signs of both $r+x$ and $r-x$ are positive by comparison of the least degrees in $\eta$. For the third row, apply the first to the reciprocal. For the second row, put $x-A/C$ over a common denominator. The constant term of the numerator cancels, so the difference is zero or falls under the first row. Thus we can use the finiteness and standard part of $A/C$ directly. The theorems `K.fin.eqv` and `K.st.eqv` verify that this test and, in the finite case, the standard part are independent of the valid representation chosen. The argument above relates the test to boundedness by a natural number.

Let us return to our opening question. The ratio $\eta/\varepsilon$ falls in the first row. Its standard part is zero, yet multiplying back by $\varepsilon$ recovers exactly the shortfall $\eta$ left after tripling the decimal. The reciprocal ratio $\varepsilon/\eta$ falls in the third row.

### 19.7 Stage 1 definitions for Section 19 (`S1.Ch19`)

Module `S1.Ch19` contains 120 definitions, including rational evaluation and partial sums of repeating decimals, geometric generation records, arithmetic with two step sizes, and the procedure for computing a comparison threshold. For nested coefficient lists we write `BiNil` for the empty list. With first entry $a$ and tail $r$ we write `BiC a r`. The function `BiCons a r` returns the empty list if the tail `r` is empty and `a` is zero. Otherwise it puts `a` first. In this way we build lists in normal form from the end back to the beginning. A fraction is represented by `KPair p q`.

| Computation | Stage 1 expression | Input and result |
|---|---|---|
| Use both step sizes | `KEps`, `KEta` | $\varepsilon$ and $\eta$ respectively |
| Embed a univariate fraction | `KOfF x`, `KOfEta x` | In a valid `F p q`, interpret the variable as $\varepsilon$ or $\eta$ respectively |
| Check a representation | `KOk x` | Returns `N0` if the numerator and denominator lists are in normal form and the denominator is nonzero |
| Compare values | `KEqv x y`, `KLt x y` | Test $x=y$ and $x<y$ for valid fractions |
| Form sums, differences, and products | `KAdd`, `KSub`, `KMul` | Take two valid fractions and return a valid fraction |
| Compute reciprocals and quotients | `KInv x`, `KDiv x y` | Return `PhiNone` for an invalid representation or division by zero and `PhiSome` on success |
| Read a particular stage | `KStage x n` | Check the representation and substitute. Return `PhiNone` if the denominator vanishes |
| Compute the standard part | `KSt x` | Return a rational wrapped in `PhiSome` only for a valid representation of a finite element |

The operation `KSwap y` interchanges numerator and denominator, and `KQuot x y` multiplies `x` by `KSwap y`. Neither operation checks its input. For direct input use `KInv` and `KDiv`, which include checks. The operation `KBind` applies the next function only if a value is available. For example, `KBind (KDiv KEta KEps) KSt` returns `PhiSome QRnZero`.

The expression `KPhi (G q b)` constructs $q+b\varepsilon$. Given rationals $q,b,r$ in normal form, `KAtRate m (HPhi (HG q b r))` checks $m>0$ and $r=10^{-m}$. On success it returns $q+b\eta^m$ wrapped in `PhiSome`, and on failure it returns `PhiNone`. The function `KTen` covers the case $m=1$. Here the argument is a linear expression carrying a common ratio. For a product, transfer each factor first and then use `KMul`.

#### Reading thresholds and comparisons

For the following computations, supply representations satisfying `KOk`, denoted by $x,y$. The threshold depends on the representations. Using a different denominator for the same number can introduce additional stages at which substitution is undefined.

| Computation | Stage 1 expression | Input and result |
|---|---|---|
| Find a sign threshold | `BiCut p` | For a polynomial $P$ in normal form, return $N(P)$. For the zero polynomial return `N0` |
| Find a threshold for a nonvanishing denominator | `KReady x` | For denominator $Q$ return $N(Q)$ |
| Start comparing two representations | `KStart x y` | The threshold $N(x,y)$ of Theorem 19.8 |
| Compare in the field | `KCompare x y` | `N0` for equal, `N1` for left smaller, `N2` for left larger |
| Compare at a given stage | `KStageCmp x y n` | Wrap the rational comparison in `PhiSome`. Return `PhiNone` if either value is missing |
| Start reading a quotient | `KDivideAt x y` | When $y\ne0$, a stage from which both values exist and $y_n\ne0$ |

The tests `KStageEq` and `KStageLt` decide respectively whether the two values are equal and whether the left is smaller than the right. They return `PhiSome N0` for true and `PhiSome N1` for false. If either denominator is zero, they return `PhiNone`. The internal expression `KValue` is used after checking that the denominator does not vanish.

The record `KRecord x` retains the representation $x$. The expression `KRead r n` computes its response, and `KPhiTU r` extracts the representation used in the field. Both `KRecEq r s` and `KRecLt r s` actually read two records at a common threshold and compare the resulting rationals. The expression `KAfter r s m` returns the larger of the specified $m$ and the common threshold.

**Scope of verification.** The module `B.Ch19` covers the laws of the field and its order, the two embeddings, $\eta<\varepsilon^k$, and independence of the standard part from the representation. The theorem `K.stage.eqv` gives agreement at any stage where neither denominator vanishes. Following Lemma 19.5, which uses natural number exponentiation `NPw`, we verify three further results in `B.Ch20`.

- For Theorem 19.6, `Bi.stage.sign` gives agreement of signs and `Bi.stage.nz` gives nonvanishing.
- For Theorem 19.8, `K.stage.left` and `K.stage.right` give existence of both values, and `K.stage.compare` gives agreement of comparison results.
- For Proposition 19.7, `K.record.agree` and `K.record.reflect` give the two directions for equality. By `K.after.left` and `K.after.right` both values exist at the stage used in the converse direction. The theorem `K.phi.lt` covers order, and the formulas from `K.record.add` through `K.record.div` cover compatibility of arithmetic with responses. The two round trips are `K.phi.record` and `K.record.phi`.

None of these proofs uses additional assumptions. The inductive relation `KRec` admits only records whose representations satisfy `KOk` and whose constructor is `KRecord`. The procedure does not extend to comparing the output sequences of arbitrary programs.

```text
use S1.Ch18;
QTn = Y (λq.λa.a (Q (I Pos N1) (I Pos N1)) (λap.QMul (q ap) (Q (I Pos N1) (I Pos N10))));
QTen = Y (λq.λa.a (Q (I Pos N1) (I Pos N1)) (λap.QMul (q ap) (Q (I Pos N10) (I Pos N1))));
DcVal = λa.λb.λc.λd.λe.QAdd (QAdd a (QDiv b (QTen c))) (QDiv d (QMul (QTen c) (QSub (QTen e) (Q (I Pos N1) (I Pos N1)))));
DcGs = Y (λq.λa.λb.λc.λd.d (Q (I Pos N0) (I Pos N1)) (λdp.QAdd (q a b c dp) (QDiv a (QTen (NAdd b (NMul c (S dp)))))));
DcD = Y (λq.λa.a (Q (I Pos N0) (I Pos N1)) (λap.QAdd (q ap) (QMul (Q (I Pos N3) (I Pos N1)) (QTn (S ap)))));
DcU = λa.QAdd (DcD a) (QTn a);
HG = λa.λb.λc.λk0.k0 a b c;
HGX = Y (λq.λa.λb.a (λaa.λab.λac.b (QAdd aa ab) (λbp.QAdd aa (QMul ac (QSub (q (HG aa ab ac) bp) aa)))));
QPw = Y (λq.λa.λb.b (Q (I Pos N1) (I Pos N1)) (λbp.QMul (q a bp) a));
AtRate = λr.λx.λk.k r x;
HPhi = λh.h (λq.λb.λr.AtRate r (Phi (G q b)));
HRate = λx.x (λr.λp.r);
HBody = λx.x (λr.λp.p);
HSame = λx.λy.QEqv (HRate x) (HRate y);
HPhiAdd = λx.λy.If (HSame x y) (PhiSome (AtRate (HRate x) (PAdd (HBody x) (HBody y)))) PhiNone;
HPhiMul = λx.λy.If (HSame x y) (PhiSome (AtRate (HRate x) (PhiMul (HBody x) (HBody y)))) PhiNone;
HGOk = λa.a (λaa.λab.λac.NAdd (QLt (Q (I Pos N0) (I Pos N1)) ac) (QLt ac (Q (I Pos N1) (I Pos N1))));
NP10 = Y (λq.λa.a N1 (λap.NMul (q ap) N10));
DcS = Y (λq.λa.a (Q (I Pos N0) (I Pos N1)) (λap.QAdd (q ap) (QMul (Q (I Pos N9) (I Pos N1)) (QTn (S ap)))));
DcH = λa.λb.λc.λd.λe.HG (DcVal a b c d e) (QNeg (QDiv d (QMul (QTen c) (QSub (QTen e) (Q (I Pos N1) (I Pos N1)))))) (QTn e);
HCheck = λh.If (HGOk h) (PhiSome (HPhi h)) PhiNone;
BiLeadLt = λa.λb.QLt (MC0 a) (MC0 b);
BiLeadSign = λa.QSgn (MC0 a);
BiNil = λk0.λk1.k0;
BiC = λa.λb.λk0.λk1.k1 a b;
BiCons = λa.λb.b (If (MEq a QN) BiNil (BiC a BiNil)) (λba.λbb.BiC a (BiC ba bb));
BiIsnf = Y (λq.λa.a N0 (λaa.λab.ab (NAdd (MIsnf aa) (NSub N1 (MEq aa QN))) (λaba.λabb.NAdd (MIsnf aa) (q (BiC aba abb)))));
BiAdd = Y (λq.λa.λb.a b (λaa.λab.b (BiC aa ab) (λba.λbb.BiCons (MAdd aa ba) (q ab bb))));
BiSmul = Y (λq.λa.λb.b BiNil (λba.λbb.BiCons (MMul a ba) (q a bb)));
BiShift = λa.a BiNil (λaa.λab.BiC QN (BiC aa ab));
BiMul = Y (λq.λa.λb.a BiNil (λaa.λab.BiAdd (BiSmul aa b) (BiShift (q ab b))));
BiPnZero = BiNil;
BiPnOne = BiC QLnOne BiNil;
SBiPnGet = Y (λq.λr.λi.r BiPnZero (λa.λs.i a (λk.q s k)));
SBiPnEvM = Y (λq.λr.λm.m BiPnOne (λi.λx.BiMul (SBiPnGet r i) (q r x)));
SBiPnEvP = Y (λq.λr.λp.p BiPnZero (λm.λx.BiAdd (SBiPnEvM r m) (q r x)));
SBiPnEval = Y (λq.λr.λe.e (λi.SBiPnGet r i) (λa.λb.BiAdd (q r a) (q r b)) (λa.λb.BiMul (q r a) (q r b)) BiPnZero BiPnOne);
BiEq = Y (λq.λa.λb.a (b N0 (λba.λbb.N1)) (λaa.λab.b N1 (λba.λbb.If (MEq aa ba) (q ab bb) N1)));
BiCoef = Y (λq.λa.λb.a QN (λaa.λab.b aa (λbp.q ab bp)));
KPair = λa.λb.λk0.k0 a b;
KEqv = λa.λb.a (λaa.λab.b (λba.λbb.BiEq (BiMul aa bb) (BiMul ba ab)));
KMul = λa.λb.a (λaa.λab.b (λba.λbb.KPair (BiMul aa ba) (BiMul ab bb)));
BiNeg = Y (λq.λa.a BiNil (λaa.λab.BiC (MNeg aa) (q ab)));
BiSub = λa.λb.BiAdd a (BiNeg b);
BiD = λa.λb.BiAdd a (BiNeg b);
BiPnPos = λx.x;
BiPnNeg = λx.BiPnZero;
CBiPnGetR = Y (λq.λr.λi.r BiPnZero (λa.λs.i a (λk.q s k)));
CBiPnEvalR = Y (λq.λr.λe.e (λi.CBiPnGetR r i) (λa.λb.BiAdd (q r a) (q r b)) (λa.λb.BiMul (q r a) (q r b)) (λa.BiNeg (q r a)) BiPnZero BiPnOne);
CBiPnSpl = Y (λq.λr.r Nil (λa.λs.Cons (BiPnPos a) (Cons (BiPnNeg a) (q s))));
BiLen = Y (λq.λa.a N0 (λaa.λab.S (q ab)));
BiLc = Y (λq.λa.a QN (λaa.λab.ab aa (λaba.λabb.q (BiC aba abb))));
BiDeg = λa.NPred (BiLen a);
KOk = λa.a (λaa.λab.NAdd (NAdd (BiIsnf aa) (BiIsnf ab)) (NSub N1 (BiEq ab BiNil)));
KAdd = λa.λb.a (λaa.λab.b (λba.λbb.KPair (BiAdd (BiMul aa bb) (BiMul ba ab)) (BiMul ab bb)));
KNeg = λa.a (λaa.λab.KPair (BiNeg aa) ab);
KSwap = λa.a (λaa.λab.KPair ab aa);
KSub = λa.λb.KAdd a (KNeg b);
KQuot = λa.λb.KMul a (KSwap b);
BiOfM = λa.BiCons a BiNil;
KNum = λa.a (λaa.λab.aa);
KDen = λa.a (λaa.λab.ab);
BiNu = Y (λq.λa.a N0 (λaa.λab.If (MEq aa QN) (S (q ab)) N0));
BiC0 = Y (λq.λa.a QN (λaa.λab.If (MEq aa QN) (q ab) aa));
KSgn = λa.a (λaa.λab.ZMul (BiLeadSign (BiC0 aa)) (BiLeadSign (BiC0 ab)));
KLt = λa.λb.ZEq (KSgn (KSub b a)) (I Pos N1);
KFix = λa.a (λaa.λab.If (BiLeadLt QN (BiC0 ab)) (KPair aa ab) (KPair (BiNeg aa) (BiNeg ab)));
KZero = KPair BiNil BiPnOne;
KOne = KPair BiPnOne BiPnOne;
KEps = KPair (BiOfM (MShift QLnOne)) BiPnOne;
KEta = KPair (BiShift BiPnOne) BiPnOne;
KOfQ = λq.KPair (BiOfM (MOfQ q)) BiPnOne;
KOfF = λx.x (λp.λq.KPair (BiOfM p) (BiOfM q));
BiLift = Y (λg.λp.p BiNil (λa.λr.BiCons (MOfQ a) (g r)));
KOfEta = λx.x (λp.λq.KPair (BiLift p) (BiLift q));
KCheck = λx.If (KOk x) (PhiSome x) PhiNone;
KInv = λx.If (KOk x) (If (BiEq (KNum x) BiNil) PhiNone (PhiSome (KSwap x))) PhiNone;
KDiv = λx.λy.If (KOk x) (If (KOk y) (If (BiEq (KNum y) BiNil) PhiNone (PhiSome (KQuot x y))) PhiNone) PhiNone;
KBind = λopt.λf.opt PhiNone f;
KPow = Y (λg.λx.λn.n KOne (λk.KMul (g x k) x));
KPhi = λg.KOfF (F (PhiPoly (Phi g)) QLnOne);
KRateTerm = λq.λb.λm.KAdd (KOfQ q) (KMul (KOfQ b) (KPow KEta m));
KRateOk = λq.λb.λr.NAdd (QIsnf q) (NAdd (QIsnf b) (QIsnf r));
KRateTry = λq.λb.λr.λm.If (KRateOk q b r) (If (QEqv r (QTn m)) (KCheck (KRateTerm q b m)) PhiNone) PhiNone;
KAtRate = λm.λx.m PhiNone (λk.KRateTry (PhiSt (HBody x)) (PhiCoeff (HBody x)) (HRate x) m);
KTen = KAtRate N1;
BiVal = Y (λg.λp.λt.λu.p QRnZero (λa.λr.QAdd (MVl a t) (QMul u (g r t u))));
KAt = λx.λt.λu.x (λp.λq.If (KOk x) (If (QEqv (BiVal q t u) QRnZero) PhiNone (PhiSome (QDiv (BiVal p t u) (BiVal q t u)))) PhiNone);
KStage = λx.λn.KAt x (QDiv QRnOne (QOfN (S n))) (QTn n);
KLead = λx.x (λp.λq.F (BiC0 p) (BiC0 q));
KFinite = λx.x (λp.λq.If (BiEq p BiNil) N0 (If (NLt (BiNu q) (BiNu p)) N0 (If (NLt (BiNu p) (BiNu q)) N1 (FFin (KLead x)))));
KSt = λx.x (λp.λq.If (KOk x) (If (KFinite x) (PhiSome (If (BiEq p BiNil) QRnZero (If (NLt (BiNu q) (BiNu p)) QRnZero (FSt (KLead x))))) PhiNone) PhiNone);
KNextEps = KDiv KEps (KAdd KOne KEps);
KNextEta = KMul KEta (KOfQ (QTn N1));
MTail = λp.MDrop (S (MNu p)) p;
BiWeight = Y (λg.λp.p QRnZero (λa.λr.QAdd (MHs a) (g r)));
BiRest = Y (λg.λp.p QRnZero (λa.λr.If (MEq a QN) (g r) (QAdd (MHs (MTail a)) (BiWeight r))));
BiTime = λi.λm.λa.NMax (NMul (S i) (S i)) (GN m (QAbs a));
BiCut = λp.If (BiEq p BiNil) N0 (BiTime (MNu (BiC0 p)) (BiRest p) (MC0 (BiC0 p)));
BiAt = λp.λn.BiVal p (QDiv QRnOne (QOfN (S n))) (QTn n);
KReady = λx.BiCut (KDen x);
KStart = λx.λy.NMax (NMax (KReady x) (KReady y)) (BiCut (KNum (KSub y x)));
KValue = λx.λn.QDiv (BiAt (KNum x) n) (BiAt (KDen x) n);
KStageEq = λx.λy.λn.KBind (KStage x n) (λa.KBind (KStage y n) (λb.PhiSome (QEqv a b)));
KStageLt = λx.λy.λn.KBind (KStage x n) (λa.KBind (KStage y n) (λb.PhiSome (QLt a b)));
KCompare = λx.λy.If (KEqv x y) N0 (If (KLt x y) N1 N2);
KStageCmp = λx.λy.λn.KBind (KStage x n) (λa.KBind (KStage y n) (λb.PhiSome (If (QEqv a b) N0 (If (QLt a b) N1 N2))));
KDivideAt = λx.λy.NMax (NMax (KReady x) (KReady y)) (BiCut (KNum y));
KRecord = λx.λf.f x;
KRead = λr.λn.r (λx.KStage x n);
KPhiTU = λr.r (λx.x);
KObserve = λr.λs.λf.λn.KBind (KRead r n) (λa.KBind (KRead s n) (λb.PhiSome (f a b)));
KRecStart = λr.λs.KStart (KPhiTU r) (KPhiTU s);
KAfter = λr.λs.λm.NMax m (KRecStart r s);
KRecEq = λr.λs.KObserve r s QEqv (KRecStart r s);
KRecLt = λr.λs.KObserve r s QLt (KRecStart r s);
KRecAdd = λr.λs.KRecord (KAdd (KPhiTU r) (KPhiTU s));
KRecSub = λr.λs.KRecord (KSub (KPhiTU r) (KPhiTU s));
KRecMul = λr.λs.KRecord (KMul (KPhiTU r) (KPhiTU s));
KRecDiv = λr.λs.KBind (KDiv (KPhiTU r) (KPhiTU s)) (λx.PhiSome (KRecord x));
```

## 20. The Menger Sponge

Divide a unit cube into $3\times3\times3=27$ smaller cubes. Remove seven, one at the center and one at the center of each face. Repeating the operation on the 20 remaining cubes gives the **Menger sponge**. At stage $n$ its volume is $V_n=(20/27)^n$. The limiting figure has ordinary three-dimensional Lebesgue measure $0$. Here we record the change in volume at finite stages and examine self-similarity and dimension.

### 20.1 The volume step and the condition for self-similarity

To generate $V_n$ take the record $V=H(0,1,20/27)$. Setting $\xi=\varepsilon_{20/27}$ gives

$$
\varphi_{20/27}(V)=\xi,\qquad
\varphi_{20/27}(2V)=2\xi,\qquad \operatorname{st}(\xi)=0.
$$

For example, if we start the same construction simultaneously on two disjoint unit cubes, the volume is doubled at every stage. The coefficient $2$ keeps this fact in the expression. Advancing one more stage gives $V_{n+1}=(20/27)V_n$, so the expression becomes $(20/27)\xi$ (`Mg.V.rec`, `Mg.phi`, `Mg.dbl2`).

At stage $n$ of the Cantor set construction the total length of the remaining intervals is $(2/3)^n$. The symbols $\varepsilon_{2/3}$ and $\xi$ represent step sizes with different common ratios. Indeed, comparing the two contraction factors raised to the same power $n$ gives $(2/3)^n/(20/27)^n=(9/10)^n$. Identifying the two symbols without first relating the step sizes loses this ratio. The check `Mg.rates` detects an attempt to add inputs with different common ratios.

The number $20/27$ cannot be written, for any positive integer $m$, in the form $10^{-m}$. Thus the Section 19 function `KAtRate` does not send this ratio to $\eta^m$. We consider the conditions for working with $\xi$ alongside $\varepsilon,\eta$ in Section 32.1.

The expression $\xi$ records volumes at finite stages. The next proposition asks a separate question about assigning a volume to the limiting figure itself.

Can we assign the sponge a value in $\mathsf{F}_\varepsilon$ with $v\ne 0$ while preserving the self-similarity law that the volume equals the sum of the volumes of 20 copies scaled by $1/3$? When lengths are scaled by $1/3$, what must the volume factor $\lambda\in\mathsf{F}_\varepsilon$ satisfy?

**Proposition 20.1 (When a self-similar decomposition permits nonzero volume).** In $\mathsf{F}_\varepsilon$ take a value $v\ne 0$ and a scaling factor $\lambda\in\mathsf{F}_\varepsilon$. The equation saying that the 20 scaled copies add up to the original value, $20\,\lambda\,v = v$, holds if and only if $\lambda = 1/20$. In particular, the usual three-dimensional volume factor $\lambda = (1/3)^3 = 1/27$ is incompatible with $v\ne 0$.

**Proof.** Since $\mathsf{F}_\varepsilon$ is a field, $v\ne 0$, and $20\ne 0$, we have $20\lambda v = v \Longleftrightarrow (20\lambda - 1)v = 0 \Longleftrightarrow 20\lambda = 1 \Longleftrightarrow \lambda = 1/20$. So far we have used only cancellation in a field. The specific case verified directly by `Mg.p201` is $\lambda=1/27$. Here $(20/27 - 1)v = (-7/27)v = 0$ forces $v=0$. □ (Stage 1, `S1.Ch20`. For Stage 2, see `B.Ch20` in Companion Paper II [2].)

### 20.2 Constructing the dimension $\log_3 20$ of the sponge as a rational cut

We can pin down the usual Hausdorff dimension $\log 20 / \log 3$ uniquely without introducing logarithm functions or the real field. For a positive rational $p/q$ with $p,q>0$, it suffices to decide whether $3^p < 20^q$ or $20^q < 3^p$ by **comparing powers of natural numbers alone**. Place all negative rationals and zero on the lower side. For a positive rational $r=p/q$ with $p,q>0$, define

$$
L_d(p/q) :\Longleftrightarrow 3^p < 20^q,\qquad
U_d(p/q) :\Longleftrightarrow 20^q < 3^p
$$

The Stage 1 predicates are `MdL, MdU`. For example, when $p=2, q=1$ we have $3^2=9 < 20^1=20$ and therefore $2\in L_d$. When $p=3, q=1$ we have $20^1=20 < 27=3^3$ and therefore $3\in U_d$. Moreover, for all positive integers $p,q\ge 1$, the number $3^p$ is odd while $20^q$ is even, so $3^p = 20^q$ is impossible.

**Proposition 20.2 (A rational cut for the dimension of the Menger sponge).** The pair of predicates $d_{\mathrm{cut}}=(L_d, U_d)$ gives answers independent of the fraction used to represent a rational. The sides are nonempty ($2\in L_d,\;3\in U_d$), disjoint ($L_d(r)$ and $U_d(r)$ cannot both hold), and correctly ordered ($r\in L_d \land s\in U_d \Rightarrow r<s$). They are rounded, or open, in the sense that $r\in L_d \Rightarrow \exists r'>r,\;r'\in L_d$ and dually for the upper side. They satisfy trichotomy on positive rationals, since every $r>0$ lies in exactly one of $L_d$ and $U_d$.

**Proof.** If positive fractions $p/q$ and $p'/q'$ have the same value then $pq'=p'q$. Thus $(3^p)^{q'}=(3^{p'})^q$ and $(20^q)^{q'}=(20^{q'})^q$. Raising positive numbers to a positive integer power preserves their order, so the decisions are independent of the representations. After bringing the fractions to a common denominator with `Md.L.rep` and `Md.U.rep`, we can apply `Md.sep` and `Md.gap` for equal denominators. Indeed, if $p/q$ lies on the lower side and $p'/q'$ on the upper side, then $3^{pq'}<20^{qq'}<3^{p'q}$, whence $p/q<p'/q'$. Downward and upward closure follow similarly. Disjointness and trichotomy on positive rationals follow from the parity argument above.

For a positive fraction $p/q$ on the lower side put $A=3^p<B=20^q$. Use `MdKk` to compute $k=1+\lceil 2/(B/A-1)\rceil$. Bernoulli’s inequality gives $(B/A)^k\ge 1+k(B/A-1)>3$. Thus $3^{kp+1}<20^{kq}$, so $(kp+1)/(kq)$ is larger than the original fraction and still lies on the lower side. For any nonpositive rational we can use the lower-side element $2$.

On the upper side take $A=20^q<B=3^p$ and use the same procedure. Since $3\cdot20^{kq}<3^{kp}$, we have $20^{kq}<3^{kp-1}$. Thus $(kp-1)/(kq)$ is smaller than the original fraction and still on the upper side. This proves roundedness on both sides. □ (Stage 1, `S1.Ch20`. For Stage 2, see `B.Ch20` in Companion Paper II [2].)

### 20.3 Stage 1 definitions for Section 20 (`S1.Ch20`)

Natural number exponentiation `NPw`, the parity test `NPar`, the lower and upper predicates for the dimension cut `MdL, MdU`, and the witness constructor for roundedness `MdKk` are the five definitions in the Stage 1 module `S1.Ch20`.

```text
use S1.Ch19;
NPw = Y (λq.λa.λb.b N1 (λbp.NMul (q a bp) a));
NPar = Y (λq.λa.a N0 (λap.NSub N1 (q ap)));
MdL = λa.λb.a (λaa.λab.aa (NLt (NPw N3 ab) (NPw N20 b)) N0);
MdU = λa.λb.a (λaa.λab.aa (NLt (NPw N20 b) (NPw N3 ab)) N1);
MdKk = λa.λb.S (QCeil (QDiv (Q (I Pos N2) (I Pos N1)) (QSub (QDiv (QOfN b) (QOfN a)) (Q (I Pos N1) (I Pos N1)))));
```

### 20.4 Comparing powers and choosing a threshold

In comparing $3^p$ with $20^q$, we needed only to decide their order for the given natural numbers $p,q$. In Lemma 19.5 we fixed $k$ and found a threshold such that for every $n$ at or beyond it we have $(n+1)^k<10^n$. Let us use `NPw` to examine this difference.

In module `B.Ch20`, the theorem `Rate.cutoff.pos` assumes $0<k$ and $k^2\le n$ and concludes

```text
NLt (NPw (S n) k) (NPw N10 n) = N0
```

Could one threshold work for every $k$ at once? Given any proposed threshold, take an $n\ge1$ at or beyond it and now choose $k=4n$. Then

$$
(n+1)^{4n}\ge 2^{4n}=16^n>10^n
$$

The inequality is reversed. We verified this in `Rate.diagonal`. Section 28 returns to the question of what a threshold may depend on.

The theorem `Rate.rational` turns the comparison of natural number powers into the rational bound $u_n\le t_n^k$. Taking $k=i+1$ gives the application in `Bi.row.stage`. However many zero rows precede the first nonzero row in the coefficient lists, removing one row factors out one positive $u_n$. Using this induction, `Bi.stage.sign` proves the sign agreement in Theorem 19.6.

## 21. Comparison with the Surreal Numbers

Here we compare our construction with mathematics outside the system. Conway’s **surreal numbers** $\mathbf{No}$ form an ordered field containing real numbers, infinite elements, and infinitesimals (Conway 1976). Knuth introduced the construction in the form of a story (Knuth 1974). Inside this field we can find a copy of our $\mathsf{F}_\varepsilon$.

### 21.1 How the constructions differ

Surreal numbers are generated by transfinite induction. Take two sets $L, R$ of numbers already constructed such that for any $x_L\in L, x_R\in R$ we have $x_L < x_R$. The pair is written $\{L\mid R\}$. Examples include $0=\{\emptyset\mid\emptyset\}$, $1=\{0\mid\emptyset\}$, $\omega=\{0,1,2,\ldots\mid\emptyset\}$, and the positive infinitesimal $\frac{1}{\omega} = \{0 \mid 1, \frac{1}{2}, \frac{1}{4}, \ldots\}$.

Consider four aspects of the two constructions.
1. **Data for the construction.** In the display above, the left side of $\omega$ lists every natural number and the right side of $1/\omega$ lists $1,1/2,1/4,\ldots$. To specify $\varepsilon$ here, a single finite string suffices.
2. **Computation.** We represent an element of $\mathsf{F}_\varepsilon$ by two coprime polynomials over the rationals, with monic denominator. Equality and order tests and all four arithmetic operations (excluding division by zero) take finitely many steps.
3. **Square roots.** The field $\mathbf{No}$ is real closed and contains both $\sqrt{2}$ and $\sqrt{1/\omega}$ (Costin, Ehrlich, and Friedman 2015). In $\mathsf{F}_\varepsilon$ neither $x^2=2$ nor $x^2=\varepsilon$ has a solution. We obtain a solution of the former equation in the extension $\mathsf{T}$.
4. **Coefficients and products.** Sending $\varepsilon$ to $1/\omega$ sends $\varphi(G(q,b))$ to $q+b/\omega$. Both $\varepsilon+\varepsilon=2\varepsilon$ and $\varepsilon^2>0$ are preserved. This correspondence concerns the rational function field for a single chosen step size.

### 21.2 An ordered field embedding of $\mathsf{F}_\varepsilon$ into the surreal numbers $\mathbf{No}$

**Proposition 21.1 (External comparison — embedding $\mathsf{F}_\varepsilon$ into the surreals).** In the ordered field $\mathbf{No}$ of surreal numbers, sending $\varepsilon$ to $1/\omega = \{0 \mid 1, 1/2, 1/4, \ldots\}$ determines a unique injective field homomorphism $\mathsf{F}_\varepsilon \hookrightarrow \mathbf{No}$ preserving the four arithmetic operations and order.

**Proof.** The element $e=1/\omega$ is positive and smaller than every positive rational. The estimate for the lowest-degree term in the proof of Theorem 13.1 uses only this inequality and the ordered field laws. Thus for a nonzero polynomial $P$ over the rationals, $P(e)$ has the sign of the nonzero coefficient of lowest degree. In particular, $P(e)\ne0$.

Send $P(\varepsilon)/Q(\varepsilon)$ to $P(e)/Q(e)$. The denominator stays nonzero, and equality of cross products is preserved, so the image is independent of the representation. Substitution preserves arithmetic and, by the sign test above, strict order. Hence it is injective. The images of the rationals and of $\varepsilon$ determine the image of every rational expression, proving uniqueness. □

This comparison concerns the subfield generated by the rationals and $1/\omega$ under arithmetic. We have used no finite procedure for deciding equality or order throughout the surreal numbers.

## 22. An Exact Construction of Pi

In Section 15 we built a label that responds to a precision request $p$ with a rational interval bracketing pi. We now go a step further. We define an exact type, that of **rational cut descriptions** $\mathsf{Cut}_{\mathsf{Q}}$, to identify pi itself uniquely. We establish uniqueness (Proposition 22.3), agreement with the classical $\pi$ (Proposition 22.4), and the effect of a positive affine transformation (Proposition 22.5).

### 22.1 Rational cut descriptions $\mathsf{Cut}_{\mathsf{Q}}$ by finite rules

In set theory one usually defines a Dedekind cut by a pair $(L,U)$ of infinite subsets of the rationals. Here we represent a cut by **rules that test a rational $q$ together with a natural number $m$ as a witness**. More precisely, we interpret the lower and upper evidence tests $R_L(q,m)$ and $R_U(q,m)$ as follows.

$$
L(q) :\Longleftrightarrow \exists m\in\mathsf{N},\; R_L(q,m)=0,\qquad
U(q) :\Longleftrightarrow \exists m\in\mathsf{N},\; R_U(q,m)=0
$$

A description $C=(R_L, R_U)$ is a **rational cut description** (of type $\mathsf{Cut}_{\mathsf{Q}}$) if it satisfies the following five conditions.
1. **Nonemptiness.** For some $q_1, q_2\in\mathsf{Q}$ there are explicit witnesses for $L(q_1)$ and $U(q_2)$.
2. **Disjointness and order compatibility.** If $L(q)$ and $U(r)$ then necessarily $q < r$. In particular, the same $q$ cannot lie on both sides.
3. **Downward and upward closure.** We require $q'<q \land L(q) \Rightarrow L(q')$ and $U(r) \land r<r' \Rightarrow U(r')$.
4. **Roundedness (openness).** We require $L(q) \Rightarrow \exists q'>q,\;L(q')$ and $U(r) \Rightarrow \exists r'<r,\;U(r')$. Thus the lower side has no greatest element and the upper side has no least element.
5. **Locatedness.** Given any rationals $q<r$, for at least one of $L(q)$ and $U(r)$ we can compute a witness $m$ in finitely many steps. Both may hold.

### 22.2 The rational cut $\pi_{\mathrm{cut}}$ for pi and its uniqueness

Use the lower and upper bounds $B_m = 4 S_{2m+1}$ and $A_m = 4 S_{2m}$ from the Leibniz partial sums in Section 15.3 to define

$$
R_L^{\pi}(q,m) := (q < B_m),\qquad R_U^{\pi}(q,m) := (A_m < q)
$$

The Stage 1 tests are `PcRL, PcRU`. Denote the pair by $\pi_{\mathrm{cut}}$.

**Proposition 22.1 (Finite recursion and nested bounds).** For every natural number $m\ge 0$ we have

$$
2 < B_0=\frac83 \le B_m < B_{m+1} < A_{m+1} < A_m \le A_0=4,
\qquad A_m-B_m=\frac{4}{4m+3}.
$$

Consequently if $m\ge 1$ then $A_m-B_m<1/m$. More generally, for any positive rational $\delta$ satisfying $m\delta\ge 1$, we have $A_m-B_m<\delta$.

**Proof.** The initial values are $B_0=4(1-1/3)=8/3$ and $A_0=4$, with width $4/3$. Subtracting neighboring partial sums gives

$$
\begin{aligned}
A_m-A_{m+1}&=\frac{8}{(4m+3)(4m+5)},\\
B_{m+1}-B_m&=\frac{8}{(4m+5)(4m+7)},\\
A_m-B_m&=\frac{4}{4m+3}.
\end{aligned}
$$

All three differences are positive, so the endpoints move monotonically inward. For $m\ge1$ we have $4/(4m+3)<4/(4m)=1/m$. If $m\delta\ge1$, then $(4m+3)\delta\ge4+3\delta>4$, giving the required width estimate. □ (Stage 1, `S1.Ch15`. For Stage 2, see `B.Ch15` and `B.Ch22` in Companion Paper II [2].)

**Proposition 22.2 (Formation conditions for $\pi_{\mathrm{cut}}$).** The pair $\pi_{\mathrm{cut}}=(R_L^{\pi}, R_U^{\pi})$ satisfies all five conditions for a rational cut description.

**Proof.** At $m=0$ we have $B_0 = 8/3$ and $A_0 = 4$. Thus $2 < B_0$ (giving $L_\pi(2)$) and $A_0 < 5$ (giving $U_\pi(5)$), proving nonemptiness. If $q < B_m$ and $A_n < r$, take $k=\max(m,n)$. Proposition 22.1 gives $q < B_m \le B_k < A_k \le A_n < r$, proving order compatibility. Downward and upward closure follow by weakening the respective inequalities with the same witnesses. For roundedness, when $q < B_m$ the midpoint $q'=(q+B_m)/2$ satisfies $q < q' < B_m$, so we can keep the witness $m$. On the upper side, given $A_m<r$ take the midpoint $(A_m+r)/2$. Finally, for locatedness, given $q<r$ put $\delta = r-q > 0$. To ensure $A_m - B_m < \delta$, compute an appropriate $m$. The proof `Pc.loc` uses $m=\lceil 2/\delta\rceil$, though `Pc.stage` and `Pc.wlt` show that $m=\lceil 1/\delta\rceil$ suffices. If both $B_m \le q$ and $r \le A_m$ held, we would have $r-q \le A_m - B_m < \delta$, a contradiction. Thus a direct comparison always yields at least one of $q < B_m$ or $A_m < r$ with witness $m$. □ (Stage 1, `S1.Ch22`. For Stage 2, see `B.Ch22` in Companion Paper II [2].)

For two rational cut descriptions $C_1, C_2$, we define equality $C_1 \equiv_{\mathrm{Cut}} C_2$ to mean that for every rational $q$ we have both $L_1(q)\Leftrightarrow L_2(q)$ and $U_1(q)\Leftrightarrow U_2(q)$.

**Proposition 22.3 (Uniqueness as a rational cut).** Suppose a rational cut description $C=(L,U)$ satisfies, for every natural number $m$, both $L(B_m)$ and $U(A_m)$. Then $C \equiv_{\mathrm{Cut}} \pi_{\mathrm{cut}}$. Thus a rational cut consistent with the same bracketing sequence is unique up to equality of cuts.

**Proof.** For $\pi_{\mathrm{cut}}$ itself, since $B_m<B_{m+1}$ and $A_{m+1}<A_m$, the two assertions $L_\pi(B_m)$ and $U_\pi(A_m)$ both have witness $m+1$. Now compare with any $C$ satisfying the hypotheses. If $L_\pi(q)$, then for some $m$ we have $q < B_m$. The hypothesis $L(B_m)$ and downward closure of $C$ yield $L(q)$. Conversely, suppose $L(q)$. By roundedness of $C$ we can find $q'>q$ with $L(q')$. Given $\delta = q'-q > 0$, to ensure $A_m - B_m < \delta$ choose a suitable $m$. The hypothesis $U(A_m)$ and order compatibility of $C$ give $q' < A_m$. Hence $q = q' - \delta < A_m - (A_m - B_m) = B_m$, that is, $L_\pi(q)$. The proof of the upper-side equivalence $U(q)\Leftrightarrow U_\pi(q)$ is exactly dual. □ (Stage 1, `S1.Ch22`. For Stage 2, see `B.Ch22.Assm1` in Companion Paper II [2].)

### 22.3 Agreement with classical pi and positive affine transformations

**Proposition 22.4 (External comparison — identification with classical $\pi\in\mathbb{R}$).** In classical real analysis take $\pi = 4\int_0^1 \frac{dt}{1+t^2}$. Then for every $q\in\mathbb{Q}$ we have $L_\pi(q) \Longleftrightarrow q < \pi$ and $U_\pi(q) \Longleftrightarrow \pi < q$.

**Proof.** Integrate the geometric sum identity $\frac{1}{1+t^2} = \sum_{j=0}^{k}(-1)^j t^{2j} + \frac{(-1)^{k+1} t^{2k+2}}{1+t^2}$ over $[0,1]$. For $k=2m+1$ the integrated remainder is positive, giving $B_m < \pi$. For $k=2m$ it is negative, giving $\pi < A_m$. Combining this with $A_m - B_m \to 0$, by the Archimedean property of $\mathbb{R}$, yields $q<\pi \Longleftrightarrow \exists m,\;q<B_m$ and $\pi<q \Longleftrightarrow \exists m,\;A_m<q$. □ (External comparison. See NIST DLMF 3.12.2.)

**Proposition 22.5 (Positive affine transformations).** Given a rational cut description $C=(L,U)$ and rationals $a>0,\;b\in\mathsf{Q}$, put $L_{aC+b}(q) :\Longleftrightarrow L\bigl((q-b)/a\bigr)$ and $U_{aC+b}(q) :\Longleftrightarrow U\bigl((q-b)/a\bigr)$. The transformed cut $aC+b$ again satisfies the five conditions for a rational cut description. For rationals $a'>0$ and $b'$ we also have the composition law $a'(aC+b)+b' \equiv_{\mathrm{Cut}} (a'a)C + (a'b+b')$ and the identity law $1\cdot C + 0 \equiv_{\mathrm{Cut}} C$.

**Proof.** The order isomorphism $q\mapsto(q-b)/a$ of the rationals has inverse $x\mapsto ax+b$. Apply the inverse to the rationals witnessing nonemptiness and roundedness to obtain witnesses after transformation. Check order compatibility, downward and upward closure, and locatedness by carrying the rationals in the comparison back to the original cut. Pass the witness returned by the original rule directly to the transformed test. Rules for closure or roundedness may produce a new witness. The formal expressions write the map in the order $x\mapsto a+bx$, so `AfA` corresponds to the offset $b$ in the text, and `AfB` to the positive multiplier $a$. For composition use the identity

$$
\frac{(q-b')/a'-b}{a}=\frac{q-(a'b+b')}{a'a}
$$

in the lower and upper rules. When $a=1,\ b=0$, the argument $q$ is unchanged. □ (Stage 1, `S1.Ch22`. For Stage 2, see `B.Ch22` and `B.Ch22.Assm2` in Companion Paper II [2].)

This lets us calculate quantities such as $2\pi_{\mathrm{cut}}$ and $\frac{1}{2}\pi_{\mathrm{cut}} + 1$ as exact cut descriptions without substituting approximations. We have treated positive affine transformations with rational coefficients. Sums and products of two arbitrary cuts and the field laws for cuts in general require separate constructions and proofs.

### 22.4 Stage 1 definitions for Section 22 (`S1.Ch22`)

The lower and upper tests for the rational cut for pi, `PcRL, PcRU`, are the two definitions in the Stage 1 module `S1.Ch22`.

```text
use S1.Ch20;
PcRL = λa.λb.QLt a (PiB b);
PcRU = λa.λb.QLt (PiA b) a;
```

## 23. The λ-Calculus Interpreter v1.9.4.5 and Stage 1 Verification

We use the accompanying interpreter to examine how a computation proceeds. We begin by inspecting one reduction at a time and then turn to examples in which propositions and proofs themselves are the objects of computation.

### 23.1 Two stages in one environment

Repository  https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/ Choose **Code**, then **Download ZIP**, and extract the archive. Open `interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html` in a browser. The two stages share the **Input** box. Choose **Evaluate / Verify** and the declarations determine which procedure runs. In the same folder, `lambda_interpreter_v1.9.4.5_library.js` contains all 84 modules and `lambda_interpreter_v1.9.4.5_reference_guide.html` gives instructions in English and Japanese.

If the standard library is missing when you open the local HTML file, a message appears on screen. The interpreter makes no attempt to find a replacement on the network. You can still verify inputs that do not refer to standard modules. The specification begins in Section 23.5. Section 24.9 lists the files and calling conventions.

1. **Stage 1 (λ-reduction and computational equality `==`).** Use pure λ-definitions `Name = term;`, load definition modules with `use S1.ChXX;`, compute the normal form of a single expression, or check a computational equation `lhs == rhs;`. The interpreter performs leftmost-outermost δ- and β-reduction. A separate trace verifier checks the entire resulting trace one step at a time.
2. **Stage 2 (the `use` macro for verified components and the verifier for inference and induction).** Import Stage 1 modules and previously proved Stage 2 modules with `use S1.ChXX, B.ChYY;`. Just ten kernel rules verify the theorems, including inductive proofs, in all 55 modules of Companion Paper II [2] (4,936 theorems).
3. **Book modules.** Select **Verify all book modules**. A Web Worker verifies all 84 standard library modules independently of the input box. The results show the total number of theorems, the breakdown into core and conditional modules, and the theorem count, elapsed time, and number of assumptions used for each module.

**Two infinitesimals.** Open **Arithmetic with ε and η** and try entering `(eps+eta)*(eps-eta)`. Choose **Calculate & verify**. The input helper prepares a candidate fraction and a Stage 2 check. The usual verifier checks that the translated expression gives a valid value and that its cross products agree with those of the candidate. For division by zero, it checks that no value is returned. Open **Stage 2 input** to read the formulas used for the check.

The short input syntax allows integers, parentheses, the four arithmetic operations, and integer exponents from 0 through 12. Products and quotients associate to the left. For example, write $1/(2\varepsilon)$ as `1/(2*eps)`. The helper simplifies the displayed fraction within a computational budget, so common factors may remain. It retains the original expression for checking. If you exceed a limit such as input length or degree, write the check directly in **Input** using the definitions of Section 19.

**Matrices.** Open **Matrix rank and agreement thresholds**. With the initial matrix, choose **Calculate & verify**. The rank over the field is $2$ and the rank of the standard part is $1$. Now enter just `eps - 1/3`. At stage $0$ the rank is $1$. At stage $2$ it drops to $0$ and from stage $3$ on it is back to $1$. The least agreement threshold is $3$. Section 35.4 proves how to find it.

Use a new line for each row and commas between entries. The helper accepts up to $3$ rows and $3$ columns. From the translated expressions it checks the validity of each entry and the dimensions of the matrix, then computes candidate values. It starts a fresh Stage 2 verifier to check every equality for the displayed values. It retains the denominators in the fraction representations. For example, reading `(1-eps)/(1-eps)` at stage $0$ gives an undefined value because the denominator vanishes. The limits on matrix size and reduction steps impose no hypotheses on the general proof.

### 23.2 Stage 1 syntax, internal representation, reduction, and independent verification

For a Stage 1 computation enter the following three kinds of statements in the shared input box, separated by semicolons `;`.
- **Loading a module.** `use S1.Ch09;` loads the definitions of the requested section together with all definitions they reference.
- **Named definition.** `Name = λx. ...;` binds a λ-term to a name. Place a referenced definition before its use. Section 24.9 lists the characters allowed in names.
- **Computation and equality checks.** Enter a single term `term;` to reduce it to normal form. Enter `lhs == rhs;` to reduce both sides to normal form and compare the de Bruijn representations of those forms for identity (α-equivalence).

Internally the interpreter converts bound variables to de Bruijn indices. It uses just two computation rules, always choosing the **leftmost outermost** redex. This is the first redex found when traversing the syntax tree from the root and visiting the function side of an application first.
- **δ-rule.** Replace a defined name `Name` by the term on the right side of its definition.
- **β-rule.** Replace the application $(\lambda x.\,M)\,N$ by the capture-avoiding substitution $M[x:=N]$.

**Independent Trace Re-verifier.** Alongside the normal form, the interpreter generates a **computation trace**. At step $i$ it records where in the term the rule was applied (function, argument, or λ-body) and which rule produced the next term (δ with a particular name, or β). The re-verifier locates the next redex by its own procedure and checks that the position and rule agree with the record. It then reproduces the step and compares the resulting syntax tree with that of the recorded next term in de Bruijn notation. It does this at every step.

### 23.3 Checking propositions as types — the Curry–Howard correspondence (Proposition 23.1)

As stated in Section 2, we assume no separate logical axiom system. We define proof checking as a Stage 1 λ-function and verify its correspondence with natural deduction at Stage 2. In intuitionistic propositional logic we use variables `PV`, conjunction $A\land B$ (`PAnd`), disjunction $A\lor B$ (`POr`), implication $A\to B$ (`PImp`), and falsity $\bot$ (`PBot`). Negation $\neg A$ abbreviates $A\to\bot$. For this language we implemented the natural deduction derivation checker `PcDchk` and a **bidirectional type checker** `PcChk` based on the Curry–Howard correspondence. Its checking mode `PcF N0` and inference mode `PcF N1` are mutually recursive. Both checkers are in `S1.Ch23`.

Proof terms have constructors for bound variables `Tv`, free variables `Tfr` (rejected by the checker to exclude unexplained assumptions), application `Tap`, λ-abstraction `Tlm`, pairs `Tpr`, projections `Tfs, Tsn`, left and right injections `Tnl, Tnr`, case analysis `Tcs`, elimination of falsity `Tab`, and type annotation `Tan`. For instance, if the function in an application is a λ-abstraction, use `Tan` to annotate that abstraction with a proposition so that inference mode can read it. The function `PcAnn` inserts annotations according to the form of the term. Here `PcChk` and `PcDchk` encode acceptance as `N1` and rejection as `N0`.

**Proposition 23.1 (Termination, soundness, and completeness of proof term checking).** Given a finite context $\Gamma$, proof term $t$, and proposition $A$ built using the constructors, the checking function $\operatorname{PcChk}(\Gamma,t,A)$ always halts after finitely many steps. The following hold.
1. **Soundness.** If $\operatorname{PcChk}(\Gamma,t,A)$ returns true, then from $t$ we can construct a valid natural deduction tree $d=\operatorname{PcD}(0,\Gamma,t,A)$ for which $\operatorname{PcDchk}(\Gamma,d,A)$ returns true.
2. **Completeness.** Conversely, whenever $\operatorname{PcDchk}(\Gamma,d,A)$ returns true for a natural deduction tree $d$, we can construct a proof term $t=\operatorname{PcTm}(\Gamma,d,A)$ annotated where necessary, for which $\operatorname{PcChk}(\Gamma,t,A)$ returns true.

**Proof.** In either mode, each recursive call of `PcF` moves to a proper subterm of the proof term. Context lookup and comparison of propositions also terminate because they traverse finite lists and trees. The formal statements `Pc.F.in` and `Pc.chk.in` establish membership of the results in the specified types. This does not guarantee that the implementation can process every input within its step limit.

For soundness, induct on the proof term $t$ simultaneously in both modes and check the derivation produced on success (`Pc.snd`). For completeness, induct on the derivation tree $d$. Insert the necessary annotations in the major premise of each elimination rule using `PcAnn`. Inference mode then returns the corresponding proposition (`Pc.ann.rd`). Passing the term thus constructed to `PcF` in checking mode gives `RYes` (`Pc.cmpl`). The function `PcChk` translates this into `N1`. Completeness here means that a given derivation can be turned into a proof term. □ (Stage 1, `S1.Ch23`. For Stage 2, see `B.Ch23` in Companion Paper II [2].)

In addition to the general proof of Proposition 23.1, Companion Paper II [2], module `B.Ch23`, verifies acceptance of proof terms for the following propositions. They are identity $A\to A$ (T1), composition of implications $(A\to B)\to(B\to C)\to A\to C$ (T2), commutation of conjunction $A\land B\to B\land A$ (T3), commutation of disjunction $A\lor B\to B\lor A$ (T4), $(A\lor B\to C)\to(A\to C)\land(B\to C)$ (T5), double negation introduction $A\to\neg\neg A$ (T6), triple negation reduction $\neg\neg\neg A\to\neg A$ (T7), contraposition $(A\to B)\to\neg B\to\neg A$ (T8), one direction of De Morgan’s law $\neg(A\lor B)\to\neg A\land\neg B$ (T9), and double negation of the law of excluded middle $\neg\neg(A\lor\neg A)$ (T10). There are also examples of individual proof terms being rejected, including a candidate (R2) for double negation elimination $\neg\neg A\to A$.

### 23.4 Stage 1 definitions for Section 23 (`S1.Ch23`)

The 65 definitions in `S1.Ch23` cover propositional logic and the proof term checker (`PV` through `PcSg`) and functions for examining reduction paths while distinguishing the presence of a value from its absence (`LN` through `LTrlo`).

```text
use S1.Ch22;
PV = λa.λk0.λk1.λk2.λk3.λk4.k0 a;
PAnd = λa.λb.λk0.λk1.λk2.λk3.λk4.k1 a b;
POr = λa.λb.λk0.λk1.λk2.λk3.λk4.k2 a b;
PImp = λa.λb.λk0.λk1.λk2.λk3.λk4.k3 a b;
PBot = λk0.λk1.λk2.λk3.λk4.k4;
PNil = λk0.λk1.k0;
PCons = λa.λb.λk0.λk1.k1 a b;
PrTag = λa.a (λap.N0) (λaa.λab.N1) (λaa.λab.N2) (λaa.λab.N3) N4;
PrTg = λa.λb.NSub N1 (NEq (PrTag a) b);
PrL2 = λa.a (λap.PBot) (λaa.λab.aa) (λaa.λab.aa) (λaa.λab.aa) PBot;
PrR = λa.a (λap.PBot) (λaa.λab.ab) (λaa.λab.ab) (λaa.λab.ab) PBot;
PrVn = λa.a (λap.ap) (λaa.λab.N0) (λaa.λab.N0) (λaa.λab.N0) N0;
PrEqb = Y (λq.λa.λb.a (λap.If (NSub N1 (PrTg b N0)) (NSub N1 (NEq ap (PrVn b))) N0) (λaa.λab.If (NSub N1 (PrTg b N1)) (NMul (q aa (PrL2 b)) (q ab (PrR b))) N0) (λaa.λab.If (NSub N1 (PrTg b N2)) (NMul (q aa (PrL2 b)) (q ab (PrR b))) N0) (λaa.λab.If (NSub N1 (PrTg b N3)) (NMul (q aa (PrL2 b)) (q ab (PrR b))) N0) (PrTg b N4));
Dhyp = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.k0 a;
DimpI = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.k1 a;
DimpE = λa.λb.λc.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.k2 a b c;
DandI = λa.λb.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.k3 a b;
DandE1 = λa.λb.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.k4 a b;
DandE2 = λa.λb.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.k5 a b;
DorI1 = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.k6 a;
DorI2 = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.k7 a;
DorE = λa.λb.λc.λd.λe.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.k8 a b c d e;
DbotE = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.k9 a;
RNo = λk0.λk1.λk2.k0;
RYes = λk0.λk1.λk2.k1;
RPr = λa.λk0.λk1.λk2.k2 a;
PcNth = Y (λq.λa.λb.a RNo (λaa.λab.b (RPr aa) (λbp.q ab bp)));
PcHyp = λa.λb.a N0 N0 (λap.PrEqb ap b);
PcDchk = Y (λq.λa.λb.λc.b (λbp.PcHyp (PcNth a bp) c) (λbp.If (NSub N1 (PrTg c N3)) (q (PCons (PrL2 c) a) bp (PrR c)) N0) (λba.λbb.λbc.NMul (q a bb (PImp ba c)) (q a bc ba)) (λba.λbb.If (NSub N1 (PrTg c N1)) (NMul (q a ba (PrL2 c)) (q a bb (PrR c))) N0) (λba.λbb.q a bb (PAnd c ba)) (λba.λbb.q a bb (PAnd ba c)) (λbp.If (NSub N1 (PrTg c N2)) (q a bp (PrL2 c)) N0) (λbp.If (NSub N1 (PrTg c N2)) (q a bp (PrR c)) N0) (λba.λbb.λbc.λbd.λbe.NMul (NMul (q a bc (POr ba bb)) (q (PCons ba a) bd c)) (q (PCons bb a) be c)) (λbp.q a bp PBot));
Tv = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k0 a;
Tfr = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k1 a;
Tap = λa.λb.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k2 a b;
Tlm = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k3 a;
Tpr = λa.λb.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k4 a b;
Tfs = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k5 a;
Tsn = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k6 a;
Tnl = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k7 a;
Tnr = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k8 a;
Tcs = λa.λb.λc.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k9 a b c;
Tab = λa.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k10 a;
Tan = λa.λb.λk0.λk1.λk2.λk3.λk4.λk5.λk6.λk7.λk8.λk9.λk10.λk11.k11 a b;
PcIsY = λa.a N0 N1 (λap.N0);
PcProp = λa.a PBot PBot (λap.ap);
PcCmp = λa.λb.a RNo RNo (λap.If (NSub N1 (PrEqb ap b)) RYes RNo);
PcAn = λa.λb.a RNo (RPr b) (λap.RNo);
PcApp = λa.λb.a RNo RNo (λap.ap (λapp.RNo) (λapa.λapb.RNo) (λapa.λapb.RNo) (λapa.λapb.PcAn b apb) RNo);
PcFs = λa.a RNo RNo (λap.ap (λapp.RNo) (λapa.λapb.RPr apa) (λapa.λapb.RNo) (λapa.λapb.RNo) RNo);
PcSn = λa.a RNo RNo (λap.ap (λapp.RNo) (λapa.λapb.RPr apb) (λapa.λapb.RNo) (λapa.λapb.RNo) RNo);
PcBoth = λa.λb.a RNo (b RNo RYes (λbp.RNo)) (λap.RNo);
PcCs = λa.λb.λc.a RNo RNo (λap.ap (λapp.RNo) (λapa.λapb.RNo) (λapa.λapb.PcBoth b c) (λapa.λapb.RNo) RNo);
PcF = Y (λq.λa.λb.λc.λd.a (c (λcp.PcCmp (PcNth b cp) d) (λcp.RNo) (λca.λcb.PcCmp (PcApp (q N1 b ca PBot) (q N0 b cb (PrL2 (PcProp (q N1 b ca PBot))))) d) (λcp.If (NSub N1 (PrTg d N3)) (q N0 (PCons (PrL2 d) b) cp (PrR d)) RNo) (λca.λcb.If (NSub N1 (PrTg d N1)) (PcBoth (q N0 b ca (PrL2 d)) (q N0 b cb (PrR d))) RNo) (λcp.PcCmp (PcFs (q N1 b cp PBot)) d) (λcp.PcCmp (PcSn (q N1 b cp PBot)) d) (λcp.If (NSub N1 (PrTg d N2)) (q N0 b cp (PrL2 d)) RNo) (λcp.If (NSub N1 (PrTg d N2)) (q N0 b cp (PrR d)) RNo) (λca.λcb.λcc.PcCs (q N1 b ca PBot) (q N0 (PCons (PrL2 (PcProp (q N1 b ca PBot))) b) cb d) (q N0 (PCons (PrR (PcProp (q N1 b ca PBot))) b) cc d)) (λcp.q N0 b cp PBot) (λca.λcb.PcCmp (PcAn (q N0 b ca cb) cb) d)) (λap.c (λcp.PcNth b cp) (λcp.RNo) (λca.λcb.PcApp (q N1 b ca PBot) (q N0 b cb (PrL2 (PcProp (q N1 b ca PBot))))) (λcp.RNo) (λca.λcb.RNo) (λcp.PcFs (q N1 b cp PBot)) (λcp.PcSn (q N1 b cp PBot)) (λcp.RNo) (λcp.RNo) (λca.λcb.λcc.RNo) (λcp.RNo) (λca.λcb.PcAn (q N0 b ca cb) cb)));
PcChk = λa.λb.λc.PcIsY (PcF N0 a b c);
PcD = Y (λq.λa.λb.λc.λd.a (c (λcp.Dhyp cp) (λcp.Dhyp N0) (λca.λcb.DimpE (PrL2 (PcProp (PcF N1 b ca PBot))) (q N1 b ca PBot) (q N0 b cb (PrL2 (PcProp (PcF N1 b ca PBot))))) (λcp.DimpI (q N0 (PCons (PrL2 d) b) cp (PrR d))) (λca.λcb.DandI (q N0 b ca (PrL2 d)) (q N0 b cb (PrR d))) (λcp.DandE1 (PrR (PcProp (PcF N1 b cp PBot))) (q N1 b cp PBot)) (λcp.DandE2 (PrL2 (PcProp (PcF N1 b cp PBot))) (q N1 b cp PBot)) (λcp.DorI1 (q N0 b cp (PrL2 d))) (λcp.DorI2 (q N0 b cp (PrR d))) (λca.λcb.λcc.DorE (PrL2 (PcProp (PcF N1 b ca PBot))) (PrR (PcProp (PcF N1 b ca PBot))) (q N1 b ca PBot) (q N0 (PCons (PrL2 (PcProp (PcF N1 b ca PBot))) b) cb d) (q N0 (PCons (PrR (PcProp (PcF N1 b ca PBot))) b) cc d)) (λcp.DbotE (q N0 b cp PBot)) (λca.λcb.q N0 b ca cb)) (λap.c (λcp.Dhyp cp) (λcp.Dhyp N0) (λca.λcb.DimpE (PrL2 (PcProp (PcF N1 b ca PBot))) (q N1 b ca PBot) (q N0 b cb (PrL2 (PcProp (PcF N1 b ca PBot))))) (λcp.Dhyp N0) (λca.λcb.Dhyp N0) (λcp.DandE1 (PrR (PcProp (PcF N1 b cp PBot))) (q N1 b cp PBot)) (λcp.DandE2 (PrL2 (PcProp (PcF N1 b cp PBot))) (q N1 b cp PBot)) (λcp.Dhyp N0) (λcp.Dhyp N0) (λca.λcb.λcc.Dhyp N0) (λcp.Dhyp N0) (λca.λcb.q N0 b ca cb)));
PcAnn = λa.λb.a (λap.Tv ap) (λap.Tan (Tfr ap) b) (λaa.λab.Tap aa ab) (λap.Tan (Tlm ap) b) (λaa.λab.Tan (Tpr aa ab) b) (λap.Tfs ap) (λap.Tsn ap) (λap.Tan (Tnl ap) b) (λap.Tan (Tnr ap) b) (λaa.λab.λac.Tan (Tcs aa ab ac) b) (λap.Tan (Tab ap) b) (λaa.λab.Tan aa ab);
PcTm = Y (λq.λa.λb.λc.b (λbp.Tv bp) (λbp.Tlm (q (PCons (PrL2 c) a) bp (PrR c))) (λba.λbb.λbc.Tap (PcAnn (q a bb (PImp ba c)) (PImp ba c)) (q a bc ba)) (λba.λbb.Tpr (q a ba (PrL2 c)) (q a bb (PrR c))) (λba.λbb.Tfs (PcAnn (q a bb (PAnd c ba)) (PAnd c ba))) (λba.λbb.Tsn (PcAnn (q a bb (PAnd ba c)) (PAnd ba c))) (λbp.Tnl (q a bp (PrL2 c))) (λbp.Tnr (q a bp (PrR c))) (λba.λbb.λbc.λbd.λbe.Tcs (PcAnn (q a bc (POr ba bb)) (POr ba bb)) (q (PCons ba a) bd c) (q (PCons bb a) be c)) (λbp.Tab (q a bp PBot)));
PcIsP = λa.a N0 N0 (λap.N1);
PcSg = λa.λb.λc.λd.λe.a (If (NSub N1 (PcIsY b)) (NSub N1 (PcDchk c d e)) N0) (λap.If (NSub N1 (PcIsP b)) (NSub N1 (PcDchk c d (PcProp b))) N0);
LN = λa.LL (LL (LIt (LB N1) a (LB N0)));
PoNo = λk0.λk1.k0;
PoSome = λa.λk0.λk1.k1 a;
POPre = λa.λb.b PoNo (λbp.PoSome (PhC a bp));
POOr = λa.λb.a b (λap.PoSome ap);
LLo = Y (λq.λa.a (λap.PoNo) (λap.PoNo) (λaa.λab.If (LIsab aa) (PoSome Ph0) (POOr (POPre Dfn (q aa)) (POPre Darg (q ab)))) (λap.POPre Dbody (q ap)));
LTrlo2 = Y (λq.λa.λb.λc.a Tr0 (λap.b Tr0 (λbp.TrC ap (q (LLo (LAt ap c)) bp (LAt ap c)))));
LTrlo = λa.λb.LTrlo2 (LLo b) a b;
```

### 23.5 Reading the same input

Two interpreters can return the same answer for different reasons. For `I = λu.u; I z == z;` we want to know both that the answer is `z` and that the left side first unfolds `I` and then substitutes the argument.

**Implementation target.** Implement a verifier that takes input text and module sources independently of any display. Stage 1 returns a result and a replayable trace for each expression. Stage 2 returns the name and statement of each theorem checked and the names of the explicit assumptions it used. Both input aids must expose the text submitted for verification. Whenever a decision cannot be reached, preserve the reason with the result.

**Distribution folder.** The following folder contains the implementation, standard library and bilingual guide. Section 24.9 lists the files and explains how to call the interpreter.

https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/interpreter_v1.9.4.5

#### Selecting a stage for the entire input

In each line remove everything from the first `--` or `//` to the end of that line. Split at semicolons, trim each item and drop empty items. A final semicolon is optional. Select a stage once, before expanding modules, using the following tests in order.

1. Choose Stage 2 if any item starts with `rel`, `relparam`, `rule`, `theorem`, `assume`, `param`, `auto`, `ring` or `cring` followed by whitespace. Include items inside local modules.
2. Also choose Stage 2 for a nonempty list consisting solely of `use` items if a requested name consists of `B.Ch` and one or more decimal digits, optionally followed by `.Assm` and zero or more digits.
3. Otherwise choose Stage 1. A failure does not trigger a retry in the other stage. Thus `use S1.Ch02;` selects Stage 1, while `use S1.Ch02, B.Ch02;` selects Stage 2.

#### Stage 1 terms and the scope of definitions

In this grammar quotes mark literal tokens, brackets mark optional text and braces indicate zero or more repetitions. A backslash may replace `λ`. A `name` matches `[A-Za-z_][A-Za-z0-9_]*` or `[0-9]+`. Reject a run of digits immediately followed by a letter or underscore, as in `2a` or `2_b`. A name made of digits has no intrinsic numerical value.

```text
item = "use" modules | name "=" term | term [ "==" term ]
term = "λ" name "." term | atom { atom }
atom = name | "(" term ")"
```

Application associates to the left. The body of an abstraction extends as far to the right as possible. Stage 1 requires the parentheses in `f (λx.x)`. Replace each bound occurrence by the zero-based index of its nearest matching binder, counting outward from the innermost binder. Preserve free names as strings. Reject any unread suffix.

A `modules` list contains one or more module names separated by commas or whitespace. Store the body of `module M; … endmodule;` and expand it at `use M;`. Search the local dictionary first and expand dependencies in written order. Report an unknown module, re-entry into an active expansion, or a missing terminator as an error.

After expansion, parse the right sides of all definitions. For each expression save the most recent preceding definition of each name. Resolve free names in those definitions against this same snapshot. If following references from the expression reaches a name first defined below it, report an error for that expression. A name with no definition anywhere is free. Reject reachable cycles before reduction.

For example, `A = B; B = p; A; B = q; A;` yields `p` and then `q`. In `A = B; A; B = p;` the middle `A` has a forward reference. For definitions alone return the number of active names.

### 23.6 Recording and replaying a computation

#### Selecting and performing one step

Visit the root first. Unfold a free name with a definition by δ, or contract an application whose function is an abstraction by β. Otherwise visit the function before the argument of an application, or descend into the body of an abstraction. Change only the first redex and restart at the root. Do not expand all definitions in advance.

To remove a binder by β, enter its body at depth `d = 0` and increase `d` under each inner abstraction. Keep indices `i < d` and decrement indices `i > d`. At `i = d` insert the argument, increasing only its references to outer binders by `d`. Preserve bindings internal to the argument and all free names.

Print every application and abstraction in parentheses. Name binders `x0`, `x1` and so on by depth, appending underscores until the name is distinct from every free name and active binder. Compare tree shape, indices and free names independently of printed binder names.

#### Trace data

Represent one trace by a JSON object with the following fields. An equality requires one trace per side.

- **Format.** Set `schema` to `lambda-trace/1`, `version` to `1.9.4.5` and `strategy` to `leftmost-outermost-interleaved`. Section 24.9 lists the accepted earlier versions.
- **Start.** Use `source` for the input term as text, `definitions` for an array of records with distinct `name` values and right sides in `source`, `maxSteps` for the limit and `initial` for the printed input term.
- **Steps.** In order, each entry of `steps` gives a consecutive `index` starting at 1, a `rule` of `delta` or `beta`, a `path` from the root, and the entire term as text `before` and `after` the step. For δ also record the expanded name in `definition`. The root path is the empty array. Edge labels are `fn`, `arg` and `body`.
- **Milestones.** Record in `expandedStart` the first printed term with no free occurrence of a defined name. Include the initial term as a candidate and use `null` if no such term was reached. Record the last completed term in `final` and the terminal state in `status`.

For the opening example `I z`, start with `(I z)`. Step 1 uses `delta` at `["fn"]` with `I` and gives `((λx0.x0) z)`. This is `expandedStart`. Step 2 uses `beta` at `[]` and gives `z`. The right side takes zero steps.

#### What replay establishes

At each state check for cancellation, absence of a redex, then exhaustion of the step budget, in that order. Return `stopped`, `normal-form` or `step-limit` respectively. Otherwise take one step. A normal form reached exactly at the limit counts as success. On a failure after the trace starts, set `status` to `error` and provide a nonempty `error` message. A failure before the start has no trace.

Replay starts from the input and definitions. Find the next redex independently with a stack and reproduce β by direct binder removal. Check rule, path, index and definition name. Reparse the before and after terms and the milestones and check them up to α-equivalence. Reject traces longer than the limit. Require no next step for a normal form, and exactly the allowed number of steps with one still possible for a limit. For a stop or error only the finite prefix is certified.

For `==` give each side its own copy of the same budget. Set `ok` to true exactly when both traces pass replay, both end with `normal-form` and their final terms agree up to α-equivalence. Distinguish two different normal forms from an unfinished computation.

### 23.7 Conditions for accepting a proof

#### From declarations to clauses

Each Stage 2 verifier takes one block. Convert CRLF to LF and tabs, nonbreaking spaces and ideographic spaces to ordinary spaces. Remove line comments. Accept only printable ASCII, LF and `λ` in what remains. Drop lines consisting solely of decimal digits and surrounding whitespace as page numbers, counting them in `skipped`. Collapse whitespace within items.

A constant, relation or term variable begins with a letter followed by zero or more letters or digits. Case matters. In `F = term;` only previously declared constants may occur free on the right. Declare an uninterpreted constant with `param A;` and an abstract binary relation with `relparam R 2;`. Use `rel R 2;` for an inductive relation to which rules may be added. Definitions, relations, rules, assumptions and theorems share a namespace.

An atom is an equation `s = t` or a declared relation applied to exactly its arity of arguments. Enclose a compound relation argument in parentheses. A clause consists of an ordered list of universally quantified variables, a list of premise atoms and one conclusion atom. Apart from their names, the next two declarations yield the same clause.

```text
rel P 1;
theorem keep.a (x : P) : P x by compute;
theorem keep.b (x) : P x => P x by compute;
```

The binder `(x y)` introduces variables. For unary `P`, `(x y : P)` also adds `P x` and `P y`. The binder `(h : P x)` names a premise about an existing `x`. Append the comma-separated premises before `=>` in order. With `by compute` no additional reason is supplied. The search still has access to contextual premises and registered rules.

#### Conversion and the inference kernel

Use β-reduction and definition unfolding for conversion. Do not add η-conversion or extensionality. Succeed immediately on identical terms, then try head reduction. For the same defined head compare corresponding arguments first and unfold both sides if that fails. For different defined heads unfold the more recent definition first. Open two abstractions with the same fresh free variable. For applications that cannot unfold, require the same head and arity and compare arguments in pairs.

Fixed points require care. If the definition of `Y` is `λf.(λx.f (x x)) (λx.f (x x))` up to binder names, `F = Y g;` may unfold to `g F`. Inspect the definition of the head constant. The name `Y` alone does not suffice. The default `conv` budget is 200,000, with a separate allowance of twenty times that amount for reusing known unfoldings. Exhaustion supplies no evidence of inequality.

A kernel proof carries its conclusion clause, the set of undischarged local hypotheses and the set of explicit assumption names on which it depends. Combine the two sets separately by union when using several proofs. Discharging hypotheses never erases explicit assumption names. An externally supplied record of the same shape is not a kernel proof.

- **`refl`, `sym`, `trans`.** Prove equality of convertible terms, reverse an equality, or compose two equalities with convertible middle terms.
- **`app`, `lam`, `rewrite`.** Combine equalities of functions and arguments by application. Abstract both sides over a variable not free in any undischarged hypothesis. Given a relation proof, supply one equality per argument with that argument on the left and derive the same relation on the right sides.
- **`assume`, `use`, `gen`.** Introduce a local hypothesis. Instantiate a clause in variable order and supply one matching proof per premise to obtain its conclusion. Discharge the specified premises and generalize variables absent from the remaining hypotheses. The separate input declaration `assume H …;` records the explicit dependency `H`.
- **`induct`.** Induct over derivations of a relation, checking every branch as described below.

**Sharing computations.** Compute a function on a common prefix of its arguments once, then apply the remaining arguments. For example, `(F x) a` and `(F x) b` may share the computation of `F x` if definitions and variable bindings agree. Spelling alone does not identify a variable. Revisiting a pending comparison proves nothing. Reuse only completed results.

The Stage 1 tree depth limit does not apply to Stage 2. In `Nw.ex.u3` the numerator of $577/408$ has 537 occurrences of `S` around `N40`. An explicit stack of argument comparisons avoids the same depth of nested calls in the host language.

### 23.8 Induction, proof search and modules

#### Closing the branches of an induction

The conclusion of `rule R.name …;` must be an atom of `R`. Suppose an inductive relation has at least one rule. We want to prove `C(x,y)` from a derivation of `R x` and side conditions `H(x,y)`. Here `x` and `y` are lists of variables, with `y` generalized by `generalizing`.

1. Require one branch per rule. Reject unknown, repeated or missing branches. Give the rule variables fresh names. For a rule concluding `R a` the branch goal is `C(a,y)`.
2. Make the rule premises and `H(a,y)` available. For each recursive premise `R b`, supply the induction hypothesis that `H(b,y)` implies `C(b,y)` for every `y`. The `cases` command supplies no induction hypotheses.
3. Match each branch conclusion to its goal and discharge the hypotheses licensed in that branch. Reject any remaining hypothesis with a free induction variable, generalized variable or eigenvariable of the branch. Carry forward all other open hypotheses and explicit dependencies.

The next input proves that rebuilding a natural number returns the original number. In the successor branch, `ih` is the induction hypothesis for `n`. The branches correspond to the last rule in the derivation of `N x`. No inspection of a host-language representation of a natural number is needed.

```text
Y = λf.(λx.f (x x)) (λx.f (x x));
Z = λz.λs.z;
S = λn.λz.λs.s n;
Copy = Y (λr.λx.x Z (λm.S (r m)));
rel N 1;
rule N.Z : N Z;
rule N.S (n : N) : N (S n);
theorem copy.id (x : N) : Copy x = x;
  induction x;
  case N.Z by compute;
  case N.S n as ih by ih;
qed;
```

#### Branch boundaries and names

Read one `case` per rule of the current induction or case split. In a nested split, finish the inner rules before returning to the next outer branch. There is no `qed` per branch. For example, `case N.Z;` can replace `case N.Z by compute;` above. An empty branch still requires a proof. Search for it without supplied reasons. Removing `by ih` from the successor branch makes that search fail.

Name the rule premises `p1`, `p2`, and so on. Use `ih` for a single induction hypothesis, or `ih1`, `ih2`, and so on in recursive premise order. The `as` clause can assign aliases. In a `have` proof an earlier binding of the same name is still visible. The new binding starts after the proof and lasts to the end of its scope.

For `cases t : R` first obtain evidence for `R t`. Take a fresh `z` and add `t = z` as a premise of the original goal before splitting on `z`. In a branch concluding `R a`, the equation `t = a` is available as `e` or under the name given by `as`. Finally put `t` for `z` and supply reflexivity. With `cases x` on evidence for a variable, substitute for `x` in both the goal and the premises that depend on it. Apply this substitution to outer induction hypotheses too, leaving their bound variables untouched.

In `LeM.bool`, a branch of `cases LeI i j : Bool` contains a second split, `cases LeI j i : Bool`. The inner branch `case Bool.t as d by e, d` uses two equations. The outer comparison supplies `e` and the inner one supplies `d`. With `as d`, bind the inner equation only to `d`, leaving the outer `e` in scope. If the alias is omitted, `e` denotes the inner equation within that branch. Restore the outer binding on leaving the branch.

#### Proof text and search

Use `theorem name … : goal by reasons;` for a short proof. Otherwise terminate the declaration with `;` and the proof with `qed;`. Add a local lemma introduced by `have` to the context only after proving it. Without `by`, its proof runs through a nested `qed;`. Require the atom after `show` to agree with the current goal by conversion. In a chain of `= t by reasons;` items, prove each link from the left side of the goal and check that the last term agrees with the right side.

Split reasons at top-level commas. Use `<- h` for the reverse direction, `h*` for repetition, `h{x:=t}` to specify a substitution and `h[p|q]` to supply reasons for premises. Supply as many groups as there are premises, or as many as there are equation premises alone. Infer omitted terms by matching and prove the required premises recursively. Abandon a branch that revisits a pending goal. For `absurd` construct a term separating the two sides of the contradictory equation and derive the goal by application.

The `auto` command registers existing facts for search. The `ring` and `cring` commands associate operations, zero, one and other data with a previously proved comparison theorem `p.same`. Reify both sides as polynomial expressions in a shared variable table. Check that evaluation recovers the original terms, prove each premise of the comparison theorem and apply it. A search or normalization result that cannot be derived by kernel rules supplies no proof.

Register a theorem only after consuming the proof, matching the generalized clause to the declaration and checking that no local hypotheses remain open. A failed block must not supply premises for later input.

#### Recovering omitted arguments

When deriving `a < c` from `a < b` and `b < c` by transitivity, matching the conclusion alone cannot determine `b`. First fix values given by `{x := t}` and match the conclusion against the goal. Then match the conclusion of each supplied premise justification against that premise. Do this before searching slots marked `compute`. In `Bi.isnf.hd[K.ok.den[o]]`, for instance, `o` determines the denominator. Its head and tail become arguments of the outer theorem.

A later argument may determine a substitution when the first arguments have different forms. In `K.after.left`, applying `K.after.start` requires comparing `KRecStart r s` with `KStart (KPhiTU r) (KPhiTU s)` in the first argument of `NLe`. Defer this comparison. Match the second argument `KAfter r s m` to determine `r, s, m`. Now return to the first argument and unfold `KRecStart` to check agreement. Collect the bindings visible throughout the atom, check every deferred comparison and prove every premise. On failure undo the bindings made for that candidate.

If one side of an equation premise is known, compute it to match the other side. Matching `S j` against `N1` can thus propose `N0` for `j`. Keep even a variable occurring only in a membership premise. Try a local variable of the same name or a term with evidence of the required membership. Subsequent occurrences of a variable must agree by conversion. Discard the bindings of a failed candidate.

Instantiate every premise with the proposed substitution and prove them from the outside in, including membership premises. For instance, to derive `R b` from `R a` and `a = b`, orient the equation and pass both proofs to `rewrite`. Both contribute their explicit dependencies.

#### Importing verified components

Check a local Stage 2 module in isolation when it is declared. On `use` verify dependencies first, rejecting a return to an active module. Import checked definitions, rules, theorems, dependencies and search registrations in order. When a shared dependency supplies the same registration key twice, import it once. An imported inductive relation cannot acquire new rules.

Within a verification session the results of checked standard modules may be reused. Input text cannot designate itself as verified. After changing a module source, create a fresh suite for rechecking so that no cached dependent retains an earlier result.

### 23.9 Arithmetic and matrix input aids

#### Expressions in two infinitesimals

The input aid constructs a candidate value together with a Stage 2 block that checks it. Treat `ε`, `ϵ`, `eps` and `epsilon` alike, and likewise `η` and `eta`. Ignore case in letter names. Convert superscript digits to `^` followed by decimal digits. Accept `−`, `×` and `÷` for subtraction, multiplication and division.

Atoms are nonnegative integers, either infinitesimal and parenthesized expressions. Allow one integer exponent from 0 to 12 per atom. Apply prefix signs next, products and quotients next, then sums and differences. Associate binary operations of equal precedence to the left. Before an infinitesimal or opening parenthesis, multiplication may be implicit. Thus `1/2eps` means `(1/2)*eps` and `-eps^2` means `-(eps^2)`.

Use pairs of bivariate integer polynomials for candidates, storing each monomial by its two exponents and nonzero coefficient. A zero denominator yields an undefined value that propagates through later operations. Even a zeroth power requires a defined base. Preserve the original operation tree for verification when cancelling factors for display.

Import `S1.Ch19`. Translate integers with `QOfN` and `KOfQ` and the two steps with `KEps` and `KEta`, wrapping values in `PhiSome`. Compose subcomputations with `KBind`. Wrap the results of `KNeg`, `KPow`, `KAdd`, `KSub` and `KMul`. Division by `KDiv` already returns an optional value. Build the candidate with `KPair`. For each polynomial, list rows by increasing degree in η, each row in increasing degree in ε, starting at degree zero.

Encode a positive coefficient `n` by `QOfN n`, its negative by `Q (I Neg n) (I Pos N1)`, and zero by `QOfN N0`. Build a row with `QC` and `QN`, and the sequence of rows with `BiC` and `BiNil`. Remove all trailing zeros in each row and all trailing empty rows. Interior zeros and empty rows carry degree information. For instance, the numerator of $\varepsilon+\eta^2$ is

```text
BiC (QC (QOfN N0) (QC (QOfN N1) QN))
  (BiC QN (BiC (QC (QOfN N1) QN) BiNil))
```

For subcomputations `U` and `V`, form a sum by `KBind U (λx.KBind V (λy.PhiSome (KAdd x y)))`. For a quotient change the inner function to `λy.KDiv x y`. The power operation takes its arguments in the order `KPow x n`. Choose fresh binders to avoid capturing free variables. Enclose a denominator that is a product, sum or difference in parentheses. For instance, print `1/(2*eps)` as `1/(2ε)`. Omitting the parentheses gives `1/2ε`, which means `ε/2`.

Let `MixedTerm` be the original computation and `MixedAnswer` the candidate. Prove both equations below for a defined result. The first checks the candidate. The second checks success of the computation, validity of its result and equality of cross products. To report an undefined result prove `MixedTerm = PhiNone`.

```text
theorem mixed.formed : KOk MixedAnswer = N0 by compute;
theorem mixed.value :
  KBind MixedTerm (λz.PhiSome
    (NAdd (KOk z) (KEqv z MixedAnswer)))
  = PhiSome N0 by compute;
```

The aid allows 200 characters and 84 tokens per expression. Integer literals and the magnitudes of coefficients emitted for verification are at most 10,000. Report a shortcut limit if multiplication exceeds degree 24 in either variable, or polynomial addition exceeds 80 terms, coefficient magnitude 1,000,000 or a cumulative 12,000 coefficient updates. Keep this outcome distinct from division by zero.

#### Matrices and agreement thresholds

Separate rows by line breaks and entries by `,`, `，` or `、`. Reject missing entries, ragged rows and dimensions greater than three. Translate entries in row-major order, preserving computations with their original denominators. For the first undefined entry verify `PhiNone` and return its one-based row and column.

Import `S1.Ch35`. Check `KOk` for each entry and `MxShape` for the matrix. Require the field rank `MxRank`. Keep separate results for `MxRankAt` at stage zero, finiteness and standard part, rows and columns of a nonzero minor, the bound `MxRankStart` for all signs, the rank bound `MxWitnessStart` and the least permanent threshold `MxRankFirst`. A denominator vanishing at stage zero is distinct from division by zero in the field.

For the original entry computation `U` put `X = U KZero (λx.x);`. Check both `U = PhiSome X` and `KOk X = N0`. Omitting the first check would admit the fallback zero for an undefined entry. Replacing `(1-eps)/(1-eps)` by `1` in advance would also erase the hole at stage zero.

Build each row with `MxCons` and `MxNil`, then build the matrix `A` as a list of these rows. For `m` rows and `n` columns verify `MxShape m n A = N0`. Pass those three arguments in that order to the rank, both bounds and the least threshold. The value of `MxRankAt m n A N0` is `PhiNone` or `PhiSome r`. In particular, `PhiSome N0` is a defined rank of zero. The success value of `MxFinite A` is `N0`, and `MxSt A` returns an optional rational matrix. Indices in `MxChosenRows m n A` and `MxChosenCols m n A` start at zero. Add one only for display.

After reading candidate results, check a block containing the reported equations in a fresh verifier. Reject a mismatch in declaration counts, skipped digit lines, additional constant or relation parameters, explicit assumptions or dependencies on them. If an optional check costs too much, drop optional fields and recheck the shorter block. If the minimum is unavailable, never display an upper bound as the minimum.

### 23.10 Acceptance tests for an implementation

Start each test in a fresh environment. Error wording and execution time may vary. Require agreement on the decisions, terms, rule order and dependency names specified here.

1. **Binding.** In `(λx.λy.x) y;` one β step at the root produces `(λx0.y)`. The `y` remains free. With `(λx.λy.x) x0;` expect `(λx0_.x0)`.
2. **Order.** In `A = z; (λx.p) A;` one root β step gives `p` without unfolding `A`. In contrast, `A = A; (λx.p) A;` fails the cycle check before reduction.
3. **Limit and replay.** Run `I z == z` from Section 23.6 with a limit of 1. The left side ends at `step-limit` and the right at `normal-form`, leaving equality undecided. With a limit of 2 it succeeds. Change only the first `path` of that left trace to `["arg"]`. Replay must fail even though the final term is correct.
4. **Assumptions.** In the input below only `back` depends on `bridge`. Remove the assumption declaration. The proof of `self` still succeeds, but `back` fails.

```text
param A B;
assume bridge : A = B;
theorem self : A = A by compute;
theorem back : B = A by bridge;
```

5. **Induction.** Verify `copy.id` in Section 23.8 without additional assumptions. Separately remove the successor branch, replace `by ih` there by `by compute`, or append `rule N.More (n) : N n;` after the proof. Each change must cause rejection.
6. **Partial computations.** In arithmetic, `(eps+eta)*(eps-eta)` equals $\varepsilon^2-\eta^2$ and `1/(eps-eps)` is undefined. As a matrix, `(1-eps)/(1-eps)` has field rank 1, is undefined at stage zero and has least threshold 1. For `eps-1/3` the rank at stage zero is 1 but the least threshold is 3.

Finally check all 84 modules from the library sources. Stage 1 has 29 modules and 1,006 definitions. Stage 2 has 30 core modules with 4,526 theorems and 25 conditional modules with 410. Compare names, declarations including premises and explicit dependencies per module as well as totals. Any local declaration of `param`, `relparam` or `assume` in the core, or any core dependence on an explicit assumption, invalidates the comparison.

#### Two proofs of the same theorem

Identify a declaration by its module and theorem name together. Among the 4,936 declarations some names recur in other modules. Compare the premises in order and then the conclusion, allowing a consistent renaming of bound variables in λ terms. Separately compare the sets of explicit assumptions used for each theorem.

The latter sets can depend on how a proof is found. Consider one step of `E.ev.cons` in `B.Ch13.Assm`. Here write $J$ for `EJ`, $0_{\mathrm q}$ for rational zero, $0_{\mathrm E}$ for `EZero` and $e$ for `EE`. The equation is

```text
EZero = EAdd (EJ (Q (I Pos N0) (I Pos N1)))
              (EMul EE EZero)
```

The assumption `E.j.zero` states that $J(0_{\mathrm q})=0_{\mathrm E}$. Replace $0_{\mathrm E}$ on the left by $J(0_{\mathrm q})$ before using `ring`. Putting this term in the variable table requires `E.j.in`. Instead replace $J(0_{\mathrm q})$ on the right by zero first. The equation becomes $0_{\mathrm E}=0_{\mathrm E}+e\cdot 0_{\mathrm E}$, and this route needs no `E.j.in`.

Checking the two proofs separately gives 15 and 14 explicit assumptions, respectively, for the theorem as a whole. Each record tells us which assumptions that proof used. Whether 14 is the minimum is a separate question.

## 24. Turning a Proof in Prose into a Machine-Checkable Proof

This section sets out a systematic procedure for translating mathematical proofs in words and formulas into formal proof terms for the Stage 2 verifier. Section 24.1 gives the theoretical and computational reasons for separating Stage 1 (reduction) from Stage 2 (the inference kernel). Section 24.2 gives the **five steps of the translation** and the syntax rules used in the examples. Sections 24.3–24.7 work through **five representative examples** of different kinds from this paper, going step by step from the original proofs to machine-checkable inputs. Examples starting with `use` can be checked in the **Input** box of the companion interpreter. Syntax templates, excerpts from definitions, and examples for Node.js are indicated separately.

### 24.1 Why two stages?

Even with the same definitions, computing a value and establishing a general law call for different procedures. Consider two examples.

1. **Using what we have proved.** Recomputing numerators and denominators and reducing fractions from scratch every time we regroup a sum takes work. Once we have proved associativity of addition, we can check that the hypotheses hold and apply the lemma.
2. **Working with variables.** For a natural number $a$, unfolding the definition suffices to check $a+0=a$. Put the same $0$ on the left, as in $0+a=a$, and the definition of addition branches on the second argument. Until we know the form of $a$, we cannot choose a branch. We therefore split $a$ into the zero and successor cases and use the induction hypothesis in the successor case.

Our unified verification method divides this work between two stages.
- **Stage 1 (`S1.ChXX` in the text).** Give all constructors and recursive operations as pure λ-definitions `Name = term;` and check small computational equations by reduction.
- **Stage 2 (`B.ChXX` in Companion Paper II [2]).** The macro `use S1.ChXX, B.ChYY;` loads the Stage 1 definitions and previously proved theorems. We verify general theorems using only the **ten kernel rules** of Section 6.3, covering reflexivity (including Stage 1 computational equivalence), symmetry, transitivity, congruence, rewriting arguments of a relation, assumptions, theorem use, generalization, and induction.

### 24.2 Five steps from prose to a machine-checkable proof

In the examples below we turn a theorem and its proof in prose into machine-checkable formulas in **five steps**.

#### Step 1. Fix the types and formation conditions
Use two devices to express descriptions such as “a natural number $a$,” “an integer $x$,” and “a rational $q$ in normal form.”
- For a **type determined by constructors alone**, declare an inductive relation with `rel` and `rule` and write, for instance, `(a : Nat)` in the theorem header.

```text
rel Nat 1;
rule Nat.Z : Nat N0;
rule Nat.S (a : Nat) : Nat (S a);
```

- For a **type with computational conditions** such as a nonzero denominator, lowest terms, or normal form, give the constructor relation `(q : QR)` plus an equational premise saying that a Stage 1 test returns true (`N0`), for example `(qq : QIsnf q = N0)`.

#### Step 2. Express the claim as an equation or relation with premises
For an equational conclusion, use the following pattern.

```text
theorem Name (variables and relations) (premise : lhs = rhs) ... : leftConclusion = rightConclusion;
```

A relation can also be the conclusion. For example, `Pc.chk.in` concludes `Nat (PcChk a b c)`, saying that the check returns a natural number. To state that the input is accepted, we must also specify the value returned.

The table lists some common claims. The examples in Section 28 show how to check that the formulas retain the order of quantifiers and both directions of an equivalence.

| Logical expression in prose | Machine-checkable form | Example |
|---|---|---|
| For all $a,b\in\mathsf{N}$ we have $E_1 = E_2$ | `(a b : Nat) : E1 = E2` | `N.add.comm` |
| If $P$ then $Q$ | Add the premise `(h : P_lhs = P_rhs)` as an argument and use `Q_lhs = Q_rhs` as the conclusion | `Z.D.eq.inv` |
| Prove $P$ and $Q$ | Prove two theorems (`thm.1` and `thm.2`) separately, or, if both tests use `N0` for true, sum the test values as in `NAdd p q = N0` | Lemma 7.1, Theorem 9.1 |
| $a < b$, $a \le b$ (decidable relations) | Use the Stage 1 tests `NLt a b = N0` and `NLe a b = N0` (for false use `= N1`) | Proposition 10.1, Theorem 19.3 |
| $A \ne B$ (inequality) | Assume `(h : A = B)`, set the conclusion to `: N1 = N0`, and use `absurd` in the proof | `Dc.t193.ne.demo` in Section 24.5 |
| $P \Longleftrightarrow Q$ (equivalence) | Give separate theorems for $(\Rightarrow)$ and $(\Leftarrow)$ | Lemma 8.1, Theorem 9.1 |
| Some $y$ satisfies $P(x,y)$ | **First define a witness function `W = λx. ...;` at Stage 1**, then establish `P(x, W x)` as an equational theorem at Stage 2 | `GN` in Proposition 10.1 |

#### Step 3. Choose one of four proof patterns
First locate the points in the argument that require computation, rewriting, case analysis, or induction.
1. **“The two sides agree by unfolding and computing.”** $\longrightarrow$ `by compute;`. The kernel’s reflexivity rule `refl` checks agreement by Stage 1 δ- and β-reduction.
2. **“Transforming the expression one step at a time…”** $\longrightarrow$ Use a chain of equalities. Start at the left side of the conclusion, write lines of the form `= intermediateTerm by lemma;`, and finish at the right side. Write `by <- lemma` for a rewrite from right to left.
3. **“Distinguish cases according to whether…”** $\longrightarrow$ To split on the constructor of a variable, write `cases x;`. To split on a computed result (for example, whether $b\le a$), write `cases NLe b a : Nat;`. In the branch `case Nat.Z as g1;` the result is `N0`, meaning true, and we get the equation `g1 : NLe b a = N0` automatically. The branch `case Nat.S k as g2;` covers the false case.
4. **“Prove by induction on $b$.”** $\longrightarrow$ Write `induction b;`. If another variable $a$ must be open to fresh instantiation in the induction hypothesis, write `induction b generalizing a;`. Within each relevant `case`, apply the induction hypothesis using `ih`.

#### Step 4. Isolate intermediate claims (`have`) and reuse components (`use`, `auto`, `ring`)
When a proof in words introduces an intermediate claim, isolate it as a local lemma within the proof using `have Name : lhs = rhs ... qed;`. We also show how to use lemmas from other sections.
- If a lemma `L` requires premise equations $H_1, H_2$, supply their evidence in square brackets, `L[h1 | h2]`. To specify a substitution explicitly, use braces, `L{x := term}`.
- Register a lemma that preserves normal form (for example `Q.isnf.add`) with `auto lemma;`. The search procedure then constructs proofs of the normal form premises automatically and passes them to the kernel.
- Write `by ring;` to verify a polynomial identity in a semiring or ring with a single line of proof. This uses the theorems for the normalizers employed in proof by reflection, including `Norm`, constructed in Sections 3, 9, 12, 13, and 14.

#### Step 5. Check the proof with the ten kernel rules and test rejection
The elaborator expands `have`, chains of equalities, and `ring` into steps using the **ten kernel rules** of Section 6.3. The kernel also checks proofs found by `auto` one step at a time.

### 24.3 Example 1 — where computation ends and induction begins in natural number addition

For our first example take natural number addition `NAdd = Y (λq.λa.λb.b a (λbp.S (q a bp)));`. Compare zero on the right $a+0=a$, zero on the left $0+a=a$, and commutativity $a+b=b+a$.

**Why does Stage 1 suffice for $a+0=a$ while $0+a=a$ needs Stage 2?**
The function `NAdd` branches on its second argument `b`, as seen in `b a (λbp. ...)`. Thus substituting $b=\mathtt{N0}=\lambda k_0.\lambda k_1.\,k_0$ allows the following reduction even when $a$ remains free on the left.

$$
\mathtt{NAdd}\;a\;\mathtt{N0} \longrightarrow_{\delta,\beta} \mathtt{N0}\;a\;(\lambda b'.\,\dots) \longrightarrow_\beta a
$$

Reduction alone reaches $a$. To check this at Stage 1, enter the following in the interpreter’s **Input** box.

```text
use S1.Ch02;
λa.NAdd a N0 == λa.a;
```

Reversing the order of the summands gives $0+a=a$. Examine its left side, `NAdd N0 a`. Unfolding brings the variable `a` to the front, giving $a\;\mathtt{N0}\;(\lambda b'.\,\dots)$. The expression alone does not determine which argument `a` will select. We need the information that $a$ is a natural number. At Stage 2 we declare this with `(a : Nat)` and start induction with `induction a;`.

**The proof in prose (Lemma 7.1 and commutativity in Theorem 7.2)**
> Prove $0+a=a$ by induction on $a$. For $a=0$ it follows by computation. For $a=S(k)$ we have $0+S(k)=S(0+k)$, which by the induction hypothesis $0+k=k$ becomes $S(k)$. Similarly, prove $S(a)+b=S(a+b)$ by induction on $b$. Now $a+b=b+a$ follows by induction on $b$. When $b=0$ we have $a+0=a=0+a$, and when $b=S(k)$ we have $a+S(k)=S(a+k)=S(k+a)=S(k)+a$.

**Machine-checkable form (excerpt from `B.Ch02`, ready to run at Stage 2)**

```text
use S1.Ch02;

rel Nat 1;
rule Nat.Z : Nat N0;
rule Nat.S (a : Nat) : Nat (S a);

theorem N.add.zero.l (a : Nat) : NAdd N0 a = a;
  induction a;
  case Nat.Z;
    by compute;
  case Nat.S k;
    = S (NAdd N0 k);
    = S k by ih;
qed;

theorem N.add.succ.l (a b : Nat) : NAdd (S a) b = S (NAdd a b);
  induction b;
  case Nat.Z;
    by compute;
  case Nat.S k;
    = S (NAdd (S a) k);
    = S (S (NAdd a k)) by ih;
    = S (NAdd a (S k));
qed;

theorem N.add.comm (a b : Nat) : NAdd a b = NAdd b a;
  induction b;
  case Nat.Z;
    = a;
    = NAdd N0 a by N.add.zero.l;
  case Nat.S k;
    = S (NAdd a k);
    = S (NAdd k a) by ih;
    = NAdd (S k) a by N.add.succ.l;
qed;
```

**What to look for**
- A line without a reason, such as `= S (NAdd N0 k);` or `= a;`, asserts equality with the previous expression by δ- and β-computation alone (kernel rule `refl`). In $\mathtt{NAdd}\;\mathtt{N0}\;(\mathtt{S}\;k)$, the moment the second argument has constructor form $\mathtt{S}\;k$, computation alone unfolds one recursive step to give $\mathtt{S}\;(\mathtt{NAdd}\;\mathtt{N0}\;k)$.
- At the end of the base case of `N.add.comm` we move from $a$ to $0+a$. The cited lemma `N.add.zero.l` states the equation in the direction $0+a=a$. Here the verifier matches the two sides and allows the lemma to be used in reverse.

### 24.4 Example 2 — case analysis and constructor clashes (integer differences in Lemma 8.1)

For proofs about functions containing the conditional `If`, we need to translate **case analysis on a computed value** (`cases` and `case ... as g`) and **elimination of contradictory branches** (`absurd`). Take the first direction of Lemma 8.1, $D(a,b)=D(c,d) \Longrightarrow a+d = c+b$.

The Stage 1 definition in `S1.Ch08` was `ZD = λa.λb.If (NLe b a) (I Pos (NSub a b)) (I Neg (NSub b a));`.

**The proof in prose**
> Split into four cases according to whether $b\le a$ and whether $d\le c$.
> (1) Suppose $b\le a$ and $d\le c$. Then $D(a,b)=I(\mathtt{Pos},a\mathbin{\dot{-}}b)$ and $D(c,d)=I(\mathtt{Pos},c\mathbin{\dot{-}}d)$. Comparing magnitudes with `ZMag` gives $a\mathbin{\dot{-}}b = c\mathbin{\dot{-}}d$. Using $b+(a\mathbin{\dot{-}}b)=a$ and $d+(c\mathbin{\dot{-}}d)=c$ we obtain $a+d = b+(a\mathbin{\dot{-}}b)+d = b+(c\mathbin{\dot{-}}d)+d = (d+(c\mathbin{\dot{-}}d))+b = c+b$.
> (2) Suppose $b\le a$ and $c<d$. The left side becomes $I(\mathtt{Pos},\dots)$ and the right side $I(\mathtt{Neg},\dots)$. The signs `Pos` and `Neg` clash, so this case is impossible.
> (3) The case $a<b$ and $d\le c$ gives a similar clash. (4) When $a<b$ and $c<d$ the recovery identities for positive differences again give $a+d=c+b$.

**Machine-checkable form.** In module `B.Ch08` the theorem is called `Z.D.eq.inv`. Here we name it `Z.D.eq.inv.demo`. We first supply two lemmas. The lemma `N.le.false.lt` says that if $b\le a$ is false then $a<b$. The lemma `N.lt.sub.pos` says that if $a<b$ then the difference $b-a$ can be written as a successor.

```text
use S1.Ch08, B.Ch07;

theorem N.le.false.lt (a b k : Nat) (h : NLe b a = S k) : NLt a b = N0;
  induction a generalizing b;
  case Nat.Z;
  cases b;
  case Nat.Z;
  absurd h;
  case Nat.S j;
  by compute;
  case Nat.S i;
  cases b;
  case Nat.Z;
  absurd h;
  case Nat.S j;
  have h1 : NLe j i = S k by h;
  = NLt i j;
  = N0 by ih;
qed;
theorem N.lt.sub.pos (a b : Nat) (h : NLt a b = N0) : NSub b a = S (NSub b (S a));
  induction a generalizing b;
  case Nat.Z;
  cases b;
  case Nat.Z;
  absurd h;
  case Nat.S j;
  by compute;
  case Nat.S k;
  cases b;
  case Nat.Z;
  absurd h;
  case Nat.S j;
  have h1 : NLt k j = N0 by h;
  = NSub j k;
  = S (NSub j (S k)) by ih;
  = S (NSub (S j) (S (S k)));
qed;

theorem Z.D.eq.inv.demo (a b c d : Nat) (h : ZD a b = ZD c d) : NAdd a d = NAdd c b;
  cases NLe b a : Nat;
  case Nat.Z as g1;
    have ea : NAdd b (NSub a b) = a by N.le.sub[g1];
    cases NLe d c : Nat;
    case Nat.Z as g2;
      have ec : NAdd d (NSub c d) = c by N.le.sub[g2];
      have r : NSub a b = NSub c d;
        = ZMag (ZD a b) by g1;
        = ZMag (ZD c d) by h;
        = NSub c d by g2;
      qed;
      = NAdd (NAdd b (NSub a b)) d by <- ea;
      = NAdd (NAdd b (NSub c d)) d by r;
      = NAdd (NAdd d (NSub c d)) b by ring;
      = NAdd c b by ec;
    case Nat.S k as g2;
      have z : I Pos (NSub a b) = I Neg (NSub d c);
        = ZD a b by g1;
        = ZD c d by h;
        = I Neg (NSub d c) by g2;
      qed;
      absurd z;
  case Nat.S k as g1;
    have hl : NLt a b = N0 by N.le.false.lt[g1];
    have eb : NAdd a (S (NSub b (S a))) = b by N.lt.sub[hl];
    have pa : NSub b a = S (NSub b (S a)) by N.lt.sub.pos[hl];
    cases NLe d c : Nat;
    case Nat.Z as g2;
      have z : I Neg (NSub b a) = I Pos (NSub c d);
        = ZD a b by g1;
        = ZD c d by h;
        = I Pos (NSub c d) by g2;
      qed;
      absurd z;
    case Nat.S l as g2;
      have hm : NLt c d = N0 by N.le.false.lt[g2];
      have ed : NAdd c (S (NSub d (S c))) = d by N.lt.sub[hm];
      have pc : NSub d c = S (NSub d (S c)) by N.lt.sub.pos[hm];
      have r : NSub b a = NSub d c;
        = ZMag (ZD a b) by g1;
        = ZMag (ZD c d) by h;
        = NSub d c by g2;
      qed;
      have r2 : S (NSub b (S a)) = S (NSub d (S c));
        = NSub b a by <- pa;
        = NSub d c by r;
        = S (NSub d (S c)) by pc;
      qed;
      = NAdd a (NAdd c (S (NSub d (S c)))) by <- ed;
      = NAdd c (NAdd a (S (NSub d (S c)))) by ring;
      = NAdd c (NAdd a (S (NSub b (S a)))) by <- r2;
      = NAdd c b by eb;
qed;
```

**What to look for**
- The opening `use S1.Ch08, B.Ch07;` loads the integer definitions and natural number lemmas including `N.le.sub` and `N.lt.sub`. This input verifies three new declarations, the two added lemmas and the main result.
- In `ZD a b`, to unfold `If (NLe b a) ...` we must know whether `NLe b a` is `N0` or `S k`. Writing `cases NLe b a : Nat;` gives the equation `g1 : NLe b a = N0` in the first branch. As soon as we rewrite with `by g1`, computation alone reduces `If N0 (I Pos ...) ...` to `I Pos (NSub a b)`.
- In a branch with opposite signs, derive the equation `z : I Pos (...) = I Neg (...)` using `have` and write `absurd z;`. Projecting the first component exposes $\mathtt{Pos}=\mathtt{Neg}$, a clash of constructors, and closes the branch.

### 24.5 Example 3 — witness functions and negative statements (Proposition 10.1 and Theorems 19.3 and 19.8)

We now translate the existential statement “there exists an $N$” and the negative statement following from Theorem 19.3 that the image of the truncations $1-\eta$ differs from $1$.

#### (A) Translating existence (the finite error guarantee in Proposition 10.1)
Consider the claim “for every $\delta>0$ there is a natural number $N$ such that for all $n\ge N$ we have $|Q_{q,b}(n)-q| < \delta$.” Following the table in Section 24.2, **first define a formula computing the witness $N$ as the Stage 1 function `GN`**.

```text
-- Witness function already defined in S1.Ch10, with N = ceil(|b| / d)
GN = λa.λb.a (λaa.λab.b (λba.λbb.
  NDiv (NAdd (NMul (ZMag aa) (ZMag bb))
             (NSub (NMul (ZMag ab) (ZMag ba)) N1))
       (NMul (ZMag ab) (ZMag ba))));
```

Then at Stage 2 (`B.Ch10`), prove a **purely universal equational theorem**. For arbitrary $n$ satisfying $\operatorname{GN}(b,\delta)\le n$ (that is, `NLe (GN b d) n = N0`), the error is less than $\delta$ (`QLt (QAbs (QSub (GResp (G q b) n) q)) d = N0`). This avoids adding a special inference rule for the existential quantifier $\exists$ to the kernel and gives us an executable algorithm `GN` along with the proof.

#### (B) Translating a negative statement ($1-\eta\ne1$ in Theorem 19.3)

With one digit read per step, the image of the truncations differs from the constant $1$. The difference lies in the linear coefficient. Here is how to verify the essential argument of `B.Ch19`.

```text
use S1.Ch19;

theorem Dc.t193.demo :
  HPhi (DcH (QOfN N0) (QOfN N0) N0 (QOfN N9) N1)
  = AtRate (Q (I Pos N1) (I Pos N10))
      (LinQ (Q (I Neg N1) (I Pos N1)) (QOfN N1))
  by compute;

theorem Dc.t193.ne.demo
  (h : LinQ (Q (I Neg N1) (I Pos N1)) (Q (I Pos N1) (I Pos N1))
     = LinQ (Q (I Pos N0) (I Pos N1)) (Q (I Pos N1) (I Pos N1)))
  : N1 = N0;
  absurd h;
qed;

theorem Dc.t193.lt.demo :
  PLt (LinQ (QNeg (QOfN N1)) (QOfN N1))
      (LinQ (QOfN N0) (QOfN N1)) = N0 by compute;

theorem Dc.t193.three.demo :
  PScale (QOfN N3)
    (HBody (HPhi (DcH (QOfN N0) (QOfN N0) N0 (QOfN N3) N1)))
  = HBody (HPhi (DcH (QOfN N0) (QOfN N0) N0 (QOfN N9) N1))
  by compute;
```

In Companion Paper II [2], `Dc.t193.ne` computes that the equality test `PEq` for linear expressions returns `N1`. The example `Dc.t193.ne.demo` above assumes the two linear expressions are equal and tests for a clash of constructors with `absurd h;`. The constant terms are both $1$, but the linear coefficients in lowest terms, $-1$ and $0$, differ. The theorem `Dc.t193.three.demo` extracts linear expressions from two records with the same common ratio and checks the tripling identity by computation.

#### (C) A witness returning one stage and a proof valid at every subsequent stage

Fix the inputs of Theorem 19.8 to be two fraction representations $x,y$. The function `KStart` returning the threshold takes no argument $n$. Only in the proof do we take an arbitrary $n$ and add the condition `NLe (KStart x y) n = N0`.

```text
use B.Ch20;

theorem compare.after (x y : KR) (n : Nat)
  (ox : KOk x = N0) (oy : KOk y = N0)
  (h : NLe (KStart x y) n = N0) :
  KStageCmp x y n = PhiSome (KCompare x y)
  by K.stage.compare[ox | oy | h];
```

Notice `PhiSome` on the right. The operation `KStageCmp` returns `PhiNone` if even one value is missing. This single equation therefore states both that the two values exist and that the comparison is correct.

Next consider the direction of Proposition 19.7 that infers equality in the field from agreement at every stage from some point onward. Given a proposed starting stage $m$, the proof needs just one stage, `KAfter r s m`.

```text
use B.Ch20;

theorem record.test (r s : KRec) (m : Nat)
  (e : KRead r (KAfter r s m) = KRead s (KAfter r s m)) :
  KEqv (KPhiTU r) (KPhiTU s) = N0
  by K.record.reflect[e];
```

The theorem `K.after.request` proves that this stage is at least $m$. The theorem `K.after.start` proves that we have reached the threshold guaranteeing comparison. In the other direction, for any $n$ at or beyond the threshold, `K.record.agree` derives agreement from equality in the field. This separates the two directions of the eventual agreement statement into forms the verifier can read.

### 24.6 Example 4 — breaking an argument in algebra and analysis into lemmas (Theorem 17.2)

Consider the case of Theorem 17.2 where the evaluation point $a$ is rational. In module `B.Ch17`, the theorem `Ep.poly` says that the standard part of the polynomial difference quotient is $DP(a)$. We can follow the proof in four steps.

1. **Taylor identity `M.tay`.** Prove $P(x+h) = P(x) + DP(x)h + h^2 R_P(x,h)$ by structural induction on the polynomial list $P$, using the ring laws of $\mathsf{FN}$ via `by ring`.
2. **Finiteness of the remainder `M.rF.fin`.** Show by induction that $x,h\in\mathsf{O}_\varepsilon$ implies $R_P(x,h)\in\mathsf{O}_\varepsilon$.
3. **Division by a nonzero $h$ and the difference quotient identity `M.dq`.** Derive $(P(x+h)-P(x))\cdot h^{-1} = DP(x) + h\,R_P(x,h)$ by a chain of equalities using `M.tay`, the inverse law `FN.mul.inv.r`, and `by ring`.
4. **Apply the standard part.** Use steps 2 and 3 with the lemma `FN.st.qh`, which specializes Theorem 12.4 to computation with normal forms in Section 17. Its statement is $c\in\mathsf{Q},\;h,w\in\mathsf{O}_\varepsilon,\;\operatorname{st}(h)=0 \Rightarrow \operatorname{st}(c+hw)=c$.

In particular, the code deriving step 3 from the expansion in step 1 (a runnable example using lemmas from `B.Ch17`) shows how the calculations in the proof in prose carry over directly to a chain of equalities.

```text
use S1.Ch17, B.Ch17;

theorem M.dq.demo (p : QL) (x h : FN)
  (hp : MIsnf p = N0) (hx : FNNf x = N0) (hh : FNNf h = N0)
  (nh : FNEq h FNZero = N1) :
  FNMul (FNSub (MVF p (FNAdd x h)) (MVF p x)) (FNInv h)
  = FNAdd (MVF (MDer p) x) (FNMul h (MRF p x h));
  have hi : FNNf (FNInv h) = N0 by FN.nf.inv[hh | nh];
  = FNMul (FNSub (FNAdd (FNAdd (MVF p x) (FNMul (MVF (MDer p) x) h))
                        (FNMul (FNMul h h) (MRF p x h)))
                 (MVF p x))
          (FNInv h) by M.tay[hp | hx | hh];
  = FNMul (FNAdd (MVF (MDer p) x) (FNMul h (MRF p x h)))
          (FNMul h (FNInv h)) by ring;
  = FNMul (FNAdd (MVF (MDer p) x) (FNMul h (MRF p x h))) FNOne
    by FN.mul.inv.r[hh | nh];
  = FNAdd (MVF (MDer p) x) (FNMul h (MRF p x h)) by ring;
qed;
```

The opening declarations `hp`, `hx`, and `hh` assert that the representations of $P,x,h$ respectively are in normal form, and `nh` means $h\ne0$. Expand with `M.tay` and rearrange with `by ring` to place $h$ and $h^{-1}$ next to each other. Now `FN.mul.inv.r` lets us replace their product by $1$. This completes step 3. The infinitesimal hypothesis enters later, when we take standard parts.

### 24.7 Example 5 — making abstract axioms and external theorems explicit (`param` and `assume`)

Suppose we want to go beyond the particular type $\mathsf{Z}$ and prove cancellation $x+z=y+z \Rightarrow x=y$ in **any structure** with associative addition, a right identity, and right inverses. Or suppose we want to verify the value functor (Proposition 25.1) assuming the Church–Rosser theorem. Use `relparam` for abstract relations, `param` for abstract constants and functions, and `assume` for assumed laws. Here is the entire module `B.Ch24.Assm` from Companion Paper II [2], ready to run at Stage 2.

```text
use S1.Ch23, B.Ch24;
-- Section 24.7 (cancellation of addition, agreement of left and right
-- inverse arrows).
relparam Gt 1;
param GpAdd;
assume Gp.add.in (a : Gt) (b : Gt) : Gt (GpAdd a b);
param GpNeg;
assume Gp.neg.in (a : Gt) : Gt (GpNeg a);
param GpZero;
assume Gp.zero.in : Gt GpZero;
assume Gp.assoc (x y z : Gt) : GpAdd (GpAdd x y) z = GpAdd x (GpAdd y z);
assume Gp.inv.r (x : Gt) : GpAdd x (GpNeg x) = GpZero;
assume Gp.unit.r (x : Gt) : GpAdd x GpZero = x;
theorem Gp.cancel1 (c u : Gt) : GpAdd (GpAdd c u) (GpNeg u) = c;
  = GpAdd c (GpAdd u (GpNeg u)) by Gp.assoc;
  = GpAdd c GpZero by Gp.inv.r;
  = c by Gp.unit.r;
qed;
theorem Gp.cancel (c d u : Gt) (h : GpAdd c u = GpAdd d u) : c = d;
  = GpAdd (GpAdd c u) (GpNeg u) by <- Gp.cancel1;
  = GpAdd (GpAdd d u) (GpNeg u) by h;
  = d by Gp.cancel1;
qed;
relparam Mo 1;
param CtCmp;
assume Ct.cmp.in (a : Mo) (b : Mo) : Mo (CtCmp a b);
param CtF;
assume Ct.f.in : Mo CtF;
param CtG;
assume Ct.g.in : Mo CtG;
param CtH;
assume Ct.h.in : Mo CtH;
param CtIA;
assume Ct.iA.in : Mo CtIA;
param CtIB;
assume Ct.iB.in : Mo CtIB;
assume Ct.assoc (x y z : Mo) : CtCmp (CtCmp x y) z = CtCmp x (CtCmp y z);
assume Ct.id.r : CtCmp CtG CtIB = CtG;
assume Ct.id.l : CtCmp CtIA CtH = CtH;
assume Ct.gf : CtCmp CtG CtF = CtIA;
assume Ct.fh : CtCmp CtF CtH = CtIB;
theorem Ct.inv.eq : CtG = CtH;
  = CtCmp CtG CtIB by <- Ct.id.r;
  = CtCmp CtG (CtCmp CtF CtH) by <- Ct.fh;
  = CtCmp (CtCmp CtG CtF) CtH by <- Ct.assoc;
  = CtCmp CtIA CtH by Ct.gf;
  = CtH by Ct.id.l;
qed;
```

The kernel records which `assume` declarations each theorem depends on. In the core modules `B.Ch02` through `B.Ch35` all 4,526 theorems have **zero** such dependencies. We declare external assumptions and abstract parameters in modules marked `.Assm`.

In the second half, `Ct.inv.eq` specifies an operation playing the role of composition, together with associativity, two identity laws, and equations for a left and a right inverse. These alone force the left and right inverses to agree. The proof needs no general mechanism for determining every morphism’s source and target or deciding composability.

### 24.8 The boundary of trust

When reading a verification result, separate two questions.
1. **Which procedures do we trust?** These include the parser that reads the input as formulas, the Stage 1 reducer and trace re-verifier, the Stage 2 LCF kernel, and the JavaScript runtime that executes them. If you use the input helper for the two step sizes, you can inspect the translation of the displayed expression into the formula actually checked under **Stage 2 input**.
2. **Which claim did we check?** For an equation accepted by the verifier, examine the formation conditions on the inputs, the definitions unfolded, and the assumptions used. Section 28 asks in particular whether the conclusion distinguishes the absence of a value from a successful test of a returned value.

### 24.9 Reference for the interpreter and two-stage verifier

This reference connects the specification in Sections 23.5–23.10 to the distribution files, input syntax and callable interfaces. The bilingual guide includes examples of interactive use.

#### Files and storage of the standard module dictionary

The three browser files are in [interpreter_v1.9.4.5](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/interpreter_v1.9.4.5). Keep them in the same folder after extraction. The interpreter alone suffices for inputs that use no standard modules. All three files work offline.

| File | Role |
|---|---|
| `lambda_interpreter_v1.9.4.5.html` | Stage 1 interpreter and Stage 2 proof verifier. It also works on its own for expressions that reference no external modules. |
| `lambda_interpreter_v1.9.4.5_library.js` | Plain-text source dictionary for the paper’s v1.9.4.5 Stage 1 modules (29 modules, 1,006 definitions) and Stage 2 modules (55 modules, 4,936 theorems). Loads automatically from the interpreter’s folder. |
| `lambda_interpreter_v1.9.4.5_reference_guide.html` | Reference guide with English and Japanese views in the browser. |

The standard modules hold the definitions and proof inputs in plain text. At Stage 1, `use S1.ChXX;` expands definitions. At Stage 2, `use` checks the requested modules before passing on their results. Within the same verification run, checked contents are reused in immutable form.

#### Building local modules with `module ... endmodule;` and closing relations automatically

You can write your own logical modules (macros) in the input box and reuse them with `use` farther down in the same input. The syntax `module Name; ... endmodule;` works both at Stage 1 for groups of pure λ-definitions and at Stage 2 for groups of λ-definitions, inductive relations, theorems, and registrations for `auto` and `ring`.

```text
module MyBase;
  N0 = λk0.λk1.k0;
  S  = λa.λk0.λk1.k1 a;
  rel Nat 1;
  rule Nat.Z : Nat N0;
  rule Nat.S (a : Nat) : Nat (S a);
endmodule;

use MyBase;
theorem zero.is.nat : Nat N0 by Nat.Z;
```

At Stage 2, `rel R k;` declares a `k`-argument inductive relation `R`. For that relation `R`, the first invocation of `induction` or `cases` **closes the relation automatically**. Importing it across the boundary of a local module `module ... endmodule;` or a section module using `use` also closes it (`closed = true`). Once the relation is closed, no further `rule` can be added, so a later rule cannot invalidate a completed proof by structural induction.

#### Names, symbols, stage selection, and the 26 reserved words

The two stages follow these conventions for syntax, automatic stage selection, and reserved words.

- **Characters allowed in names**
  - **Common form.** Begin an identifier with a letter (`A-Z`, `a-z`), then use letters and digits (`A-Z`, `a-z`, `0-9`). Module names and Stage 2 names for theorems, rules, assumptions, and `have` statements can also be dot-separated, as in `N.add.comm`, `Nat.S`, and `S1.Ch03`. Names beginning with a digit and containing a letter, such as `2a`, are invalid, as are apostrophes `'`.
  - **Stage 1 permissions and Stage 2 restrictions.** Stage 1 on its own also accepts underscores `_` in names and purely numerical definition names (for example `2 = Succ (Succ Zero);`). Stage 2 reserves `_` for internally generated variables and skips digit-only lines as page numbers when pasting from a PDF. Use alphanumeric names beginning with a letter, preferably uppercase, for definitions to be used at Stage 2. Defining the same name twice in one Stage 2 block is an error (`name in use`).
- **Abstraction, application, comments, and delimiters.** Write a λ-abstraction as `λx.M` or `\x.M`, with one variable per `λ`. Application uses spaces and associates to the left (`f a b` means `(f a) b`). For portability between stages, parenthesize an abstraction passed as an argument, as in `f (λx.x)`. Syntax symbols (`λ` `\` `.` `(` `)` `;` `=` `==` `=>` `:` `:=` `<-` `*` `[` `]` `{` `}` `|` `,`) cannot occur in names. A comment begins with `--` or `//` and runs to the end of the line. Separate statements with a semicolon `;`.
- **Automatic routing.** Apply the tests in Section 23.5 to the entire input. Even `use B.Ch02;` on its own selects Stage 2. Inserting `==` in a proof block does not switch stages.
- **Reserved words.** The verifier reserves the following **26 lowercase words**. At Stage 2 they cannot be used as definition names (`Name = term;`), λ-bound variables (`λx.`), or names of theorems, rules, relations, assumptions, parameters, or modules. Attempting to do so produces an error of the form `a reserved word: word`. The same check applies when Stage 2 loads a Stage 1 module with `use`, so avoid these words for Stage 1 definitions and variables too. Names are case-sensitive. Capitalized forms such as `If`, `Use`, `Ring`, `Auto`, `Case`, and `Module` remain available for definitions.

| Category | Reserved words (26 in all) | How the stages treat them |
|---|---|---|
| **Modules and templates (5)** | `use`, `module`, `endmodule`, `template`, `endtemplate` | `use`, `module`, and `endmodule` are module commands at both stages, including at the start of a Stage 1 statement. The Stage 2 parser also reserves `template` and `endtemplate`. |
| **Stage 2 declarations and automation (9)** | `rel`, `relparam`, `rule`, `param`, `assume`, `theorem`, `auto`, `ring`, `cring` | These top-level keywords trigger Stage 2. One followed by whitespace at the start of a statement, as in `theorem = λx.x;`, sends that input to Stage 2 and produces an error in this example. |
| **Proof steps, induction, and cases (9)** | `induction`, `cases`, `case`, `as`, `using`, `generalizing`, `have`, `show`, `absurd` | Stage 2 proof and branching syntax. Unavailable as names of definitions, variables, or declarations at Stage 2. |
| **Justifications and proof termination (3)** | `by`, `compute`, `qed` | Stage 2 keywords for reasons and the end of multiline proofs. Unavailable as names of definitions, variables, or declarations at Stage 2. |

#### Forms of proof input

In the following grammar, brackets mark optional parts and braces mark repetition. A `name` is a Stage 2 name, `names` is a nonempty list of names separated by spaces, and `atom` is as in Section 23.7. Track the nesting depth of parentheses, brackets and braces. Within an item read separators at depth zero. Distinguish equality `=`, implication `=>` and assignment `:=`.

In Stage 2 definitions require spaces on both sides of `=`. Stage 1 accepts `I=λz.z;`. Appending `theorem id : I = I by compute;` sends the whole input to Stage 2, where the first item fails. Write `I = λz.z;` for this block. Write the arity of a relation as a positive decimal integer with no leading zero. A rule name must start with the relation in its conclusion followed by a period.

```text
stmt   = name { binder } ":" [ premises "=>" ] atom
binder = "(" names [ ":" ( unaryRelation | atom ) ] ")"
premises = atom { "," atom }
proof  = "theorem" stmt ( "by" shortProof ";"
        | ";" { step ";" } "qed" ";" )
step   = "by" shortProof | "=" term [ "by" reasons ]
       | "show" atom | "absurd" evidence
       | "have" stmt [ "by" shortProof ]
       | ( "induction" | "cases" ) subject
         [ "generalizing" names ]
       | "case" ruleName [ names ] [ "as" names ]
         [ "by" shortProof ]
shortProof = reasons
           | ("induction" | "cases") subject
             [ "generalizing" names ]
             [ "using" reasons ]
           | "absurd" evidence
reasons = reason { "," reason }
reason  = "compute" | "ring"
        | [ "<-" ] name [ "*" ]
          [ "{" subst { "," subst } "}" ]
          [ "[" reasons { "|" reasons } "]" ]
subst   = name ":=" term
```

Close a nested proof of `have` without `by` with its own `qed`. The `subject` is a variable with a known relation, a named proof, a relation atom or `t : R`. A `case` names the rule and may supply its variable names in order. Use `as` to name induction hypotheses. Give `absurd` a local proof name or an equation with its justification.

Use `shortProof` after `by` to prove a theorem, a `have` or a `case`. In `by induction m` and `by cases x`, omitting `using` leaves the list of additional reasons empty in each branch. Every branch must still close. In `case Nat.Z by absurd h`, derive the goal of that branch from the contradiction witnessed by `h`. Use `reasons` for individual steps in an equational chain, after `using` and for each premise inside square brackets.

Register search hints with `auto fact …;`, `ring p add mul zero one;` or `cring p add mul neg zero one;`. Either ring declaration may append the name of a successor function. The prefix `p` identifies the comparison theorem. Process top-level items including definitions and assumptions in order. On an unrecognized item, report that item and the reason for failure.

Only the first component of a dotted name must start with a letter. Require one or more letters or digits after each dot. Thus `N.sum3.1` and `Pr.err.2eps` are valid, and `N..sum` is invalid. The declaration `param A B;` introduces two constants from left to right.

**Premise search.** For a relation atom try the supplied facts first. If equations are supplied, rewrite the arguments and retain equalities leading back to the goal. Ordinary search first tries available evidence with identical arguments, then with convertible ones. Next try local clauses, registered clauses whose conclusion arguments match in head and arity, and the remaining introduction rules. A pattern variable can match any term. If needed, compute a closed argument to a constructor head, then try unfolding an argument head by one step. Start ordinary recursive search at depth 14 and decrement on clause application or one-step unfolding.

**Search registrations.** Register previously proved clauses and explicit assumptions with a relation conclusion when a conclusion argument has a constant head. Also register membership conversions if every variable occurs in the conclusion and the premises contain neither equations nor the conclusion relation. Use `auto` to register equations for automatic search. Among specific heads try clauses without equation premises first. Try patterns consisting entirely of variables later. Registration alone creates no dependency.

**Counting depth.** At depth zero, available evidence and introduction rules with no premises remain usable. For a closed constructor spine whose rule premises are all membership conditions on immediate arguments, read the constructors and assemble the derivation from the leaves up. This pass is separate from ordinary search. Check every rule application.

The induction step of `Q.tn.add` also requires evidence that the denominator `N10` is a natural number. Its definition gives `S N9`. Follow the remaining abbreviations, start with the rule for zero and apply the successor rule at each step. Finally check that the resulting term converts to the original abbreviation. The spelling `N10` alone gives no evidence of its type.

**Equality search.** For ordinary equations try identity, then conversion. The conversion budget here is 2,000,000 without reasons and 3,000 with reasons. Remove `compute` from the list of reasons. With reasons, try the entire equation, corresponding subterms and head unfoldings in that order. Limit this recursive phase to depth 60 and a budget of 4,000 nodes that conversion did not close. If it fails, try successive rewrites from either side, considering permutations of at most three reasons. These bounds govern the search.

**Scope of rewriting.** Unfold definitions as needed and compare corresponding arguments on both sides. One reason may apply once in each of several arguments. With `h*` it may also apply again to the result. Retry other starred reasons enabled by a rewrite. Start each link of an equation chain from the preceding written right side. When combining an equation with `ring`, reproduce the reference dependencies by trying an equation on the entire left side in either direction before rewriting subterms.

In `Mt.fuse` and `Mt.repeat.by`, trying the reasons in the given order at visible occurrences can avoid unfolding unused arguments. In `Mx.best.columns`, rewrite within the third argument of `MSelect` using `Mx.best.right[e]`. The first argument, `MxCons j s`, is needed in that form to match `MSelect.take` next. Pass unchanged arguments to the next step in their original form, even if search unfolded them while looking for a match. Every search order must supply the premises of each step and connect the equations back to the original goal.

**Polynomial comparison.** For `by ring` try the most recently registered operations first. Encode variables, sums, products, zero and one as `EV`, `EP`, `ET`, `EZ` and `EO` for a semiring. For a commutative ring use `RV`, `RP`, `RT`, `RZ` and `RO`, and `RM` for negation. Translate successor to addition of one. Read the left and then the right side. Number unrecognized subterms from zero in order of first occurrence, reusing an index for convertible terms. Build an environment `r` in that order with `Cons` and `Nil`. Append `Eval` or `EvalR` to the prefix `p` for the evaluator and pass it `r` and each expression. Instantiate `p.same` in Section 23.8 with this environment and the two expressions.

First read visible registered operations. Keep a product intact on the first attempt even if the entire product converts to one. On failure try exposing operations by unfolding, as when expressing subtraction by addition and negation. The evaluator may recover the original term one operation at a time, joining the equations with `app` and `trans`. Start each premise of `p.same` at depth 14.

The choice of occurrences affects which operations `ring` can see. In `Pr.inv.gap`, apply `Q.ofN.succ` only to the first argument of `QSub (QOfN (S (S n))) (QOfN (S n))`. Writing `a` for `QOfN (S n)` gives `(a + 1) − a`. Rewriting both arguments hides the common term. In the local lemma `vv` of `Nw.inv2v`, it helps to use `Q.c2` on both sides to express the rational number 2 as `1 + 1`. Keep a rewrite that exposes an operation even when the two forms are convertible.

To shorten the search, one may assign the same integer to corresponding variables on both sides of a polynomial comparison and discard a candidate if the values differ. Agreement supplies no proof. Check that both evaluations recover the original terms, prove every premise of `p.same` and join the resulting equations in the kernel.

#### Results and resource limits

**Stage 1.** `LambdaCore.readInput(text)` returns `expressions` and `definitionCount`. Each item has a `kind` of `expression` or `equality`. Provide `source`, `definitions`, the list of redefined names `redefined` and a forward-reference diagnostic `error`. Include `lhs` and `rhs` for an equality. The caller first checks the diagnostic for each item.

Pass the item's `definitions` to `evaluate(source, options)`. Other options are `maxSteps`, a per-step callback `onStep` and a cancellation `signal`. Await the result with `status`, `term` and `trace`. Inspect `error` on failure. The call `checkEquality(lhs, rhs, options)` returns `ok` and the side results. On a successful replay inspect `bothNormal` and `same` as well.

Stage 1 allows 300,000 UTF-16 code units for the input and for each printed term, 5,000 active definitions per expression and 80,000 nodes per term. Depth, starting at zero, must be below 512. When rereading printed terms allow syntactic nesting below 1,024 to accommodate parentheses, retaining the original tree limit. The default step budget is 5,000. Accept integer limits from 0 through 100,000.

**History.** `verifyTrace(trace)` returns `valid` and, on success, the terminal state, total steps, β and δ counts and `normalForm` determined by looking for a next step. On failure return the reason. Save history with `schema` set to `lambda-trace-bundle/1` and `version` to `1.9.4.5`. Separate the `traces` array from `failures`, an array of pre-start errors whose `status` is `error` and whose `source` and `error` are strings.

Accept a single trace or a bundle on import. Limit the file to 20 MiB and each array to 1,000 entries. If any trace fails replay, append nothing to history. Check the version and strategy of each trace.

- Pair `8.0.0` with `leftmost-outermost`. Find the first δ anywhere in the term and use the first β only if there is no δ.
- For `8.0.1`, `8.0.4`, `8.1.0`, `8.1.1`, `1.5.20.0`, `1.6.0.0`, `1.6.0.1`, `1.6.0.2`, `1.6.0.3`, `1.6.1.0`, `1.7.0.0`, `1.8.0.0`, `1.8.1.0`, `1.9.0.0`, `1.9.1.1`, `1.9.1.2`, `1.9.2.0`, `1.9.3.0`, `1.9.4.0`, `1.9.4.1`, `1.9.4.2`, `1.9.4.3`, `1.9.4.4` and `1.9.4.5` use `leftmost-outermost-interleaved` in the order of Section 23.6.

#### Stage 2 checks and external calls

**Stage 2.** Pass a dictionary of module names and sources to `createProofSuite(sources)`. Use the suite's `makeVerifier()` to create a verifier `V`. The call `V.check(text)` throws on failure. On success `V.theorems` lists the names proved in this block. For each name `n` retrieve the proof with `V.kernel.facts.get(n)`. Pass its `clause` to `V.showClause` for the statement and the proof itself to `V.kernel.usesOf` for dependency names.

The fields `params`, `relparams` and `assumes` of `V.ownDecls` separate the block's own declarations. For a full run call `ensureModule(name)` in `BOOK_LIBRARY_V810.order` using one suite and aggregate the returned `meta` records. Imports do not add to the theorem count. An interrupted run cannot certify the whole library.

**Input aid calls.** `InputAids.arithmetic(text, sources)` returns `defined` and `value`. `InputAids.matrix(text, sources)` returns `rank` and other fields. Both set `verified` to true after successful checking and return the complete checked block in `program`. For matrices use `rankAtZero` for stage zero, `standardRank` for the rank of the standard part, `start` for the bound on all signs, `witness` for the rank bound and `first` for the least threshold. A `null` value of `rankAtZero` means undefined. Fields named in `skipped` are undecided.

After confirming finiteness, check `MxQRank m n (MxStData A)` for the rank of the standard part. When direct computation of the least threshold is too expensive for the examples $C,U$ in Section 35, `InputAids.certifiedFirst` first proves equality of the input matrix with `MxCross` or `MxPole`. It then verifies `B.Ch35` and checks the threshold using `Mx.ex.cross.first` or `Mx.ex.pole.first`, respectively. Agreement of dimensions alone is insufficient.

**Example call.** In Node.js use trusted copies of the distribution files. Load the library followed by the HTML scripts `lambda-core` and `proof-verifier` in the same context. Read `use S1.Ch06; NAdd N2 N3 == N5;` with `LambdaCore.readInput`. Pass the first item's two sides and definitions to `LambdaCore.checkEquality` and expect `ok` to be true.

Pass the following input as one string to `check` on a fresh `V`. Confirm that `V.theorems` contains only `demo` and its dependency list is empty. The distributed reference guide includes a short calling program.

```text
use S1.Ch08, B.Ch07;
theorem demo (a b : Nat) :
  NAdd a b = NAdd b a by N.add.comm;
```

## 25. The Category of Computation Traces and the Map $\varphi$

When two computations arrive at the same answer, in what sense are they the same? If we take histories of computation as arrows, we can describe two operations as functors. One extracts the answer, the other the number of steps. The only histories with inverses are empty histories, in which nothing happens. In the second half of this section we compare two more functors. One represents a generation record by a linear expression, and the other extracts the constant term of that expression.

### 25.1 Categories, functors, and the category of computation traces

A **category** has objects $x,y,\dots$ and arrows $h:x\to y$. Each object $x$ has an identity arrow $\mathrm{id}_x:x\to x$. Arrows $h:x\to y,\;k:y\to z$ whose endpoints match in this order have a composite $k\circ h:x\to z$. These operations satisfy the identity laws ($\mathrm{id}_y\circ h = h = h\circ\mathrm{id}_x$) and associativity ($(l\circ k)\circ h = l\circ(k\circ h)$). A **functor** assigns objects and arrows of one category to objects and arrows of another, preserving sources, targets, identities, and composition.

In a term of `S1.Ch05`, specify a position and perform one step of $\beta$-reduction. Take the terms as objects. Given a starting term $s$ and a finite list $tr$ of valid steps, take the pair $H(s,tr)$, with endpoint obtained by running $tr$ in order, namely $t=\operatorname{LRun}(tr,s)$, and validity condition $\operatorname{HsOk}=0$, as an arrow $s\to t$. Take the empty history $H(s,[])$ as the identity and compose $H(s,tr_1):s\to t$ with $H(t,tr_2):t\to u$ by concatenating the lists to form $H(s, tr_1 \mathbin{+\!\!+} tr_2)$. The identity laws and associativity for list concatenation, together with the composition law for the evaluator, $\operatorname{LRun}(tr_1\mathbin{+\!\!+}tr_2, s) = \operatorname{LRun}(tr_2, \operatorname{LRun}(tr_1, s))$, give the **category of computation traces**.

For example, let $I=\lambda z.\,z$. In $I\,(I\,x)$, reducing the outer $I$ first or the inner $I$ first gives $I\,x$ in one step. The source and target are the same in both cases. The record retains the position of the reduction, so these steps are **distinct arrows**.

### 25.2 The value and length functors

Restrict the objects to terms that have a normal form. Also consider the **discrete category** of all normal forms, whose only arrows are identities.

**Proposition 25.1 (The value functor).** Suppose that for any two valid traces starting from the same term we can give valid traces from their respective endpoints to a common term. Under this confluence hypothesis, sending a term $s$ that has a normal form to its unique normal form $\operatorname{nf}(s)$ and each computation trace $h:s\to t$ to the identity $\mathrm{id}_{\operatorname{nf}(s)}$ defines a functor from the category of computation traces to the discrete category. In particular, if there is an arrow $h:s\to t$, then $\operatorname{nf}(s)=\operatorname{nf}(t)$.

**Proof.** Suppose $s\twoheadrightarrow n$ with the endpoint in normal form, and $s\twoheadrightarrow t$. By hypothesis, $n$ and $t$ reduce to a common term $w$. No step is possible from the normal form $n$, so $w=n$ and hence $t\twoheadrightarrow n$. Applying the same argument to two normal forms gives uniqueness. Thus $\operatorname{nf}(t)=\operatorname{nf}(s)$. This is the content of `Vf.reach`, `Vf.reach.ok`, `Vf.uniq`, and `Vf.end`. In the discrete category the only arrow out of this object is the identity, so the assignment preserves identities and composition. □ (Stage 1, `S1.Ch25`. For Stage 2, see `B.Ch25.Assm1` in Companion Paper II [2].)

**Proposition 25.2 (The length functor and the absence of inverses).** Sending a computation trace $h=H(s,tr)$ to its step count $\ell(h)=\operatorname{TrLen}(tr)\in\mathsf{N}$ defines a functor from the category of computation traces to the one-object category of the additive monoid $(\mathsf{N},+,0)$. If a trace $h$ has an inverse then $\ell(h)=0$, so the trace is an identity. A trace with one or more steps can never have an inverse.

**Proof.** The equations $\ell(k\circ h)=\ell(h)+\ell(k)$ and $\ell(\mathrm{id}_s)=0$ make $\ell$ a functor. If $k\circ h = \mathrm{id}_s$, then $\ell(h)+\ell(k)=0$. Two natural numbers sum to $0$ only when $\ell(h)=\ell(k)=0$. □ (Stage 1, `S1.Ch25`. For Stage 2, see `B.Ch25` in Companion Paper II [2].)

### 25.3 Categories of translations and additivity of $\varphi$

Consider three categories whose arrows are translations by a rational number $s$.

| Objects | Arrow translating by $s$ |
|---|---|
| Generation records | $G(q,b)\to G(q+s,b)$ |
| Linear expressions in $\mathsf{L}_{\mathsf Q}$ | $q+b\varepsilon\to(q+s)+b\varepsilon$ |
| Rational numbers | $q\to q+s$ |

In each category translation by zero is the identity. Composing translations by $s$ and $u$ in that order gives translation by $s+u$. The inverse translates by $-s$.

**Proposition 25.3 (Standard part and limit).** The maps $\varphi$, $\operatorname{st}$, and $\lim$ are functors that preserve the translations above, and $\operatorname{st}\circ\varphi=\lim$. We cannot recover $\varphi$ from the value of $\lim$ alone.

**Proof.** Replacing $q$ by $q+s$ in the generation record increases the response at each stage by $s$ (see `B.Ch24`, theorem `G.resp.shift`). The functor $\varphi$ sends $G(q,b)$ to $q+b\varepsilon$. Translating by $s$ before applying the functor gives $(q+s)+b\varepsilon$, the same result as applying the functor and then translating by $s$. Both $\operatorname{st}$ and $\lim$ also preserve the amount of translation, so all three preserve identities and composition. The composite $\operatorname{st}\circ\varphi$ and the functor $\lim$ both send the object to $q$ and leave the amount of translation unchanged. Yet $G(q,0)$ and $G(q,1)$ have the same limit $q$ and distinct images $q$ and $q+\varepsilon$. □ (`P253.phi.arr`, `P253.st.phi`, `P253.no`, `Fun.arr.commute`)

**Proposition 25.4 (Linearity at a fixed step size and changes of step size).** Let $U=G(q,b)$ and $V=G(r,c)$. When the responses use the same step size $t_n=1/(n+1)$, for every rational $s$ we have

$$
\varphi(U+V)=\varphi(U)+\varphi(V),\qquad
\varphi(sU)=s\varphi(U)
$$

If instead we take $s>0$ and change the step size to $s t_n$, expressing the result in terms of the original step gives $q+(bs)\varepsilon$.

**Proof.** On either side of the first equation, the pair consisting of the constant term and the linear coefficient is $(q+r,b+c)$. In the second it is $(sq,sb)$. For a change in step size alone, use $q+b(s t_n)=q+(bs)t_n$. □ (`P254.phi`, `P254.scale`, `P254.rebase`, `P254.at`)

We have checked preservation of translations and preservation of addition separately. In the first case we add a rational number to one expression. In the second we also add the two linear coefficients. The identity $B_{2n+1}=A_n$ in Section 10 further requires a change of step size with $s=1/2$.

### 25.4 Stage 1 definitions for Section 25 (`S1.Ch25`) and local definitions for categories of translations

The 18 definitions in `S1.Ch25` describe the category of computation traces, translations, and the action of $\varphi$ or the standard part on both ends of an arrow. The pair `Arr x y` records the source and target. To use it as a translation we impose the condition in the table above. To compose arrows we match the target of the first with the source of the second.

```text
use S1.Ch23;
Hst = λa.λb.λk0.k0 a b;
HsSrc = λa.a (λaa.λab.aa);
HsTgt = λa.a (λaa.λab.LRun ab aa);
HsOk = λa.a (λaa.λab.LOk ab aa);
HsCmp = λa.λb.a (λaa.λab.b (λba.λbb.Hst ba (TrApp bb ab)));
HsId = λa.Hst a Tr0;
TrLen = Y (λq.λa.a N0 (λaa.λab.S (q ab)));
Ob = λa.λb.λk0.k0 a b;
Tau = λa.λb.λc.λk0.k0 a b c;
ShDom = λa.a (λaa.λab.λac.Ob aa ab);
Arr = λs.λt.λk0.k0 s t;
ArrSrc = λm.m (λs.λt.s);
ArrTgt = λm.m (λs.λt.t);
IdArr = λx.Arr x x;
CompArr = λg.λf.Arr (ArrSrc f) (ArrTgt g);
PhiArr = λm.Arr (Phi (ArrSrc m)) (Phi (ArrTgt m));
Forget = λe.PhiSt e;
ForgetArr = λm.Arr (Forget (ArrSrc m)) (Forget (ArrTgt m));
```

Enter the following lines in the **Input** box of interpreter v1.9.4.5.

```text
use S1.Ch25;
Forget (Phi (G q b)) == GLim (G q b);
PhiArr (IdArr x) == IdArr (Phi x);
PhiArr (CompArr g f) == CompArr (PhiArr g) (PhiArr f);
ForgetArr (CompArr g f) == CompArr (ForgetArr g) (ForgetArr f);
ForgetArr (IdArr e) == IdArr (Forget e);
```

Press **Evaluate / Verify** to check $\operatorname{st}\circ\varphi=\lim$ and the functor laws as computational equivalences between terms with free variables. The category of translations parametrized by a general monoid or group of translations (`B.Ch25.Assm2`) uses the following local definitions.

```text
ShCod = λa.a (λaa.λab.λac.Ob aa (AmAdd ab ac));
ShCmp = λa.λb.a (λaa.λab.λac.b (λba.λbb.λbc.Tau ba bb (AmAdd bc ac)));
ShId = λa.a (λaa.λab.Tau aa ab AmZero);
ShShift = λa.λb.b (λba.λbb.Ob ba (AmAdd bb a));
```

## 26. Independence of the Model of Computation

Our reference model is the λ-calculus. For a mathematical foundation, the values of natural and rational numbers must be independent of this particular tool. We introduce a **register machine** and a **binary representation model** with very different structures. We prove the criterion for model independence linking normal termination and compliance with the recursion rules to agreement with our values (Theorems 26.1 and 26.2 and Corollary 26.3). We also prove correctness and a reduced step bound for binary addition (Proposition 26.4) and give conditions for translating traces between models (Proposition 26.5).

### 26.1 A register machine and the verification of addition

Consider a **register machine** with finitely many registers $R_0, R_1, \dots$ holding natural numbers, a program counter $pc$, and just four instructions (see `S1.Ch26`, definitions `Rzero, Rsucc, Rjeq, Rhalt`).
- `zero(r)` sets $R_r \leftarrow 0$ and $pc \leftarrow pc+1$.
- `succ(r)` sets $R_r \leftarrow R_r + 1$ and $pc \leftarrow pc+1$.
- `jeq(r1, r2, target)` tests $R_{r_1}=R_{r_2}$. If equal, set $pc \leftarrow \text{target}$. Otherwise set $pc \leftarrow pc+1$.
- `halt` stops the machine.

Use three registers with initial state $pc=0,\;R_0=m,\;R_1=n,\;R_2=r$, where $r$ can be any natural number. The following six-instruction program leaves in $R_0$ the sum $m+n$ and halts. We call it `RmPadd`.

```text
0: zero(2)        -- initialize the counter R2 to 0
1: jeq(2, 1, 5)   -- jump to 5 (halt) if R2 == R1
2: succ(0)        -- R0 = R0 + 1
3: succ(2)        -- R2 = R2 + 1
4: jeq(2, 2, 1)   -- jump back to 1 unconditionally
5: halt
```

At the loop entry ($pc=1$), the invariant is $R_0 = m+c,\;R_1 = n,\;R_2 = c\;(c\le n)$. Induction using this invariant proves that for all natural numbers $m,n$ the program reaches $pc=5$ (`halt`) in exactly $4n+2$ transitions and outputs $R_0 = m+n$. Stage 2 (`B.Ch26`) verifies the argument in full. For the concrete sum $2+3=5$, the 14-step trace `RmTr14` can also be checked without the evaluator by the checker `RmAcc` in `S1.Ch26`.

### 26.2 Uniqueness from the rules and independence of the model

A procedure in a model of computation **computes** a recursive operation $g$ **according to its rules** if (1) for every well-typed input it can halt normally in finitely many steps with a uniquely determined decoded value $g_M(x)$, and (2) the function $g_M$ satisfies all the recursion equations defining $g$.

**Theorem 26.1 (Uniqueness from the rules).** Let an operation $g$ be defined by recursion rules, and assign to each input $x$ a natural number $|x|\in\mathsf{N}$ as its size. Suppose at least one rule applies to each input and every recursive call to $g$ on the right-hand side of an applicable rule has an argument of size strictly less than $|x|$. At Stage 2, we represent a rule chosen for each input by a finite list of arguments for recursive calls and a common right-hand side that takes the list of returned values. Then any two functions satisfying all the recursion rules for $g$, say $g_1, g_2$, agree on every input ($g_1(x)=g_2(x)$).

**Proof.** By induction on the natural number $n$ we prove that whenever $|x| < n$ for an input $x$, we have $g_1(x)=g_2(x)$. The case $n=0$ holds vacuously since no input satisfies $|x|<0$. Assume the claim for $n$ and apply a rule to an input with $|x|=n$. All recursive calls on the right have arguments of size less than $n$. By the induction hypothesis $g_1$ and $g_2$ agree on them. Since only the specified operations and constructors combine these values, the entire right-hand sides agree. This proves the claim for $|x|<n+1$. Each input $x$ satisfies $|x| < S(|x|)$, so we have agreement everywhere. □ (Stage 1, `S1.Ch26`. For Stage 2, see `B.Ch26.Assm1..2` in Companion Paper II [2].)

**Theorem 26.2 (A necessary and sufficient condition for model independence).** Let $g$ satisfy the hypotheses of Theorem 26.1 and take a procedure in any model of computation. The procedure computes $g$ according to its rules if and only if, for every input $x$, we can give one normally terminating computation and every normally terminating computation on that input returns $g(x)$.

**Proof.** $(\Rightarrow)$ Computing according to the rules gives a value function $g_M$ that satisfies the rules for $g$. Since $g$ itself satisfies them, Theorem 26.1 gives $g_M = g$. $(\Leftarrow)$ Normal termination with uniquely determined values on all inputs gives $g_M = g$. Since $g$ satisfies its own rules, $g_M$ satisfies all of them as well. □ (Stage 1, `S1.Ch26`. For Stage 2, see `B.Ch26.Assm3` in Companion Paper II [2].)

**Corollary 26.3 (Agreement between models).** Under the hypotheses of Theorem 26.1, any two models computing $g$ according to its rules return the same value $g(x)$ on each input, however different their internal representations of states or their reduction strategies. □ (Stage 1, `S1.Ch26`. For Stage 2, see `B.Ch26.Assm4` in Companion Paper II [2].)

Both the termination condition (condition 1) and the strict decrease in size matter. For instance, the rule $h(x)=h(x)$ fails to determine a unique value, since both the constant $0$ and the constant $1$ satisfy it.

### 26.3 Reducing the step count with binary notation (Proposition 26.4)

With unary chains, computing $10^6+10^6$ uses the successor rule a million times. In binary we can write $10^6$ with just 20 digits. Write `Bz` for the empty string. If the least significant bit is $0$, write `B0 w`. If it is $1$, write `B1 w`. In both cases `w` stands for the remaining higher bits. We count applications of the rules for addition `BnAddB` and successor `BnSuccB` when the inputs are already in binary. We exclude the cost of conversion and decoding.

**Proposition 26.4 (Correctness and step bound for binary addition).** Define the decoding function $\operatorname{decB}$ (`BnDecB`) by $\operatorname{decB}(\mathtt{Bz})=0$, $\operatorname{decB}(\mathtt{B0}\,w)=2\operatorname{decB}(w)$, and $\operatorname{decB}(\mathtt{B1}\,w)=2\operatorname{decB}(w)+1$. For any two binary representations $v,w$ we have

$$
\operatorname{decB}\bigl(\operatorname{addB}(v,w)\bigr) = \operatorname{decB}(v) + \operatorname{decB}(w)
$$

Moreover, the total number of rule applications by $\operatorname{addB}(v,w)$ and its internal calls to $\operatorname{succB}$, denoted by $\operatorname{CA}(v,w)$, is at most the sum of the two input lengths plus $1$, namely $\operatorname{len}(v)+\operatorname{len}(w)+1$.

**Proof.** Structural induction on $w$ first gives $\operatorname{decB}(\operatorname{succB}(w))=S(\operatorname{decB}(w))$. Next use structural induction on $v$, generalizing over $w$. In each of the four combinations of low bits, rearranging four summands by $(a+b)+(a+b)=(a+a)+(b+b)$ gives the desired equality of decoded values.

For the step bound, denote the number of consecutive $1$ bits starting at the low end by $T_1(u)$. The number of successor steps is $\operatorname{CS}(u)=T_1(u)+1$. We prove the following slightly stronger inequality.

$$
\operatorname{CA}(v,w)+T_1(\operatorname{addB}(v,w))\le\operatorname{len}(v)+\operatorname{len}(w)+1.
$$

If either string is empty, addition takes one step and $T_1$ is at most the length of the other string. Otherwise remove the low bit of each string and let $u$ be the sum of the two shorter strings. Restoring the two bits increases the right-hand side by $2$. If the bits are $0,0$, we use one extra addition step and the resulting $T_1$ is $0$. If the bits differ, the addition count and $T_1$ each increase by $1$. For $1,1$ we use one extra addition step and $T_1(u)+1$ successor steps. Since the resulting $T_1$ falls back to $0$, the net increase on the left is exactly $2$. The inequality follows by induction. □ (Stage 1, `S1.Ch26`. For Stage 2, see `B.Ch26` in Companion Paper II [2].)

Let $N$ be the larger input value. If the empty string represents zero and we omit leading $0$ digits from positive numbers, each length is at most $\lceil\log_2(N+1)\rceil$. The number of rule applications is thus $O(\log(N+2))$. For the sum of two copies of $10^6$ in binary (`BnM`), the bound is $20+20+1=41$, and the actual count is 28 (`Bn.ex.mlen`, `Bn.ex.mc`).

### 26.4 Conditions for translating computation traces between models (Proposition 26.5)

Theorem 26.2 gives agreement of values without any translation. To transfer the trace itself from model $S$ to model $T$ we need a simulation relation $R(s,t)$ between states.

**Proposition 26.5 (Conditional preservation of finite traces).** Let $S,T$ be models with a relation $R(s,t)$ between their states. Assume three conditions. (1) Initial states for the same input satisfy $R$. (2) If $R(s,t)$ holds and $s\to_S s^\prime$ is a valid step, we can construct a valid finite sequence of transitions preserving $R(s^\prime,t^\prime)$, namely $t\to_T^* t^\prime$. An empty sequence is allowed. (3) If $R(s,t)$ holds and $s$ is a normal final state, we can construct a finite closing sequence from $t$ to a normal final state with the same decoded value as $s$. Then from any accepted trace of $S$ we can construct an accepted trace of $T$ that returns the same decoded value on the same input.

**Proof.** Induct on the length of the trace in $S$. If there is a next step, prepend the sequence `TlSeg` given by (2) to the sequence constructed from the remaining trace, using `TlCat`. If no steps remain, use the closing sequence `TlFz` from (3). This procedure `TlX` produces a valid sequence from the corresponding state, ends in a normal final state, and preserves the decoded value (`Tl.chain`, `Tl.endst`, `Tl.endval`). Finally apply (1) at the initial states for the same input. We obtain acceptance from `Tl.p265.acc` and agreement of decoded values from `Tl.p265.val`. □ (Stage 1, `S1.Ch26`. For Stage 2, see `B.Ch26.Assm5` in Companion Paper II [2].)

### 26.5 Stage 1 definitions for Section 26 (`S1.Ch26`) and local definitions for model independence

The following Stage 1 definitions cover register machine instructions, the evaluator, trace checker, and addition program (`Rzero..RmP1`), binary notation, addition, and step counting (`Bz..BnM`), and trace concatenation (`Sxn..TlCat`). They form the 69 definitions of `S1.Ch26`.

```text
use S1.Ch25;
Rzero = λa.λk0.λk1.λk2.λk3.k0 a;
Rsucc = λa.λk0.λk1.λk2.λk3.k1 a;
Rjeq = λa.λb.λc.λk0.λk1.λk2.λk3.k2 a b c;
Rhalt = λk0.λk1.λk2.λk3.k3;
Rpn = λk0.λk1.k0;
Rpc = λa.λb.λk0.λk1.k1 a b;
Rrn = λk0.λk1.k0;
Rrc = λa.λb.λk0.λk1.k1 a b;
Rs = λa.λb.λk0.λk1.k0 a b;
Rerr = λk0.λk1.k1;
Rnone = λk0.λk1.k0;
Rsome = λa.λk0.λk1.k1 a;
RmGet = Y (λq.λa.λb.a N0 (λaa.λab.b aa (λbp.q ab bp)));
RmSet = Y (λq.λa.λb.λc.a (b (Rrc c Rrn) (λbp.Rrc N0 (q Rrn bp c))) (λaa.λab.b (Rrc c ab) (λbp.Rrc aa (q ab bp c))));
RmFetch = Y (λq.λa.λb.a Rnone (λaa.λab.b (Rsome aa) (λbp.q ab bp)));
RmExe = λa.λb.λc.a (λap.Rs (S b) (RmSet c ap N0)) (λap.Rs (S b) (RmSet c ap (S (RmGet c ap)))) (λaa.λab.λac.If (NEq (RmGet c aa) (RmGet c ab)) (Rs ac c) (Rs (S b) c)) Rerr;
RmExo = λa.λb.λc.a Rerr (λap.RmExe ap b c);
RmSt = λa.λb.b (λba.λbb.RmExo (RmFetch a ba) ba bb) Rerr;
RmEx = Y (λq.λa.λb.λc.c b (λcp.q a (RmSt a b) cp));
RmIsh = λa.a (λap.N1) (λap.N1) (λaa.λab.λac.N1) N0;
RmHlo = λa.a N1 (λap.RmIsh ap);
RmHl = λa.λb.b (λba.λbb.RmHlo (RmFetch a ba)) N1;
RmPadd = Rpc (Rzero N2) (Rpc (Rjeq N2 N1 N5) (Rpc (Rsucc N0) (Rpc (Rsucc N2) (Rpc (Rjeq N2 N2 N1) (Rpc Rhalt Rpn)))));
Rtn = λk0.λk1.k0;
Rtc = λa.λb.λk0.λk1.k1 a b;
RmReq = Y (λq.λa.λb.a (b N0 (λba.λbb.N1)) (λaa.λab.b N1 (λba.λbb.If (NEq aa ba) (q ab bb) N1)));
RmSeq = λa.λb.a (λaa.λab.b (λba.λbb.If (NEq aa ba) (RmReq ab bb) N1) N1) (b (λba.λbb.N1) N1);
RmCkt = Y (λq.λa.λb.λc.c (RmHl a b) (λca.λcb.If (RmSeq (RmSt a b) ca) (q a ca cb) N1));
RmLast = Y (λq.λa.λb.b a (λba.λbb.q ba bb));
RmRegs = λa.a (λaa.λab.ab) Rrn;
RmAcc = λa.λb.λc.λd.λe.λf.If (RmSeq e (Rs N0 b)) (If (RmCkt a e f) (NEq (RmGet (RmRegs (RmLast e f)) c) d) N1) N1;
RmS3 = λa.λb.λc.λd.Rs a (Rrc b (Rrc c (Rrc d Rrn)));
RmTr14 = Rtc (RmS3 N1 N2 N3 N0) (Rtc (RmS3 N2 N2 N3 N0) (Rtc (RmS3 N3 N3 N3 N0) (Rtc (RmS3 N4 N3 N3 N1) (Rtc (RmS3 N1 N3 N3 N1) (Rtc (RmS3 N2 N3 N3 N1) (Rtc (RmS3 N3 N4 N3 N1) (Rtc (RmS3 N4 N4 N3 N2) (Rtc (RmS3 N1 N4 N3 N2) (Rtc (RmS3 N2 N4 N3 N2) (Rtc (RmS3 N3 N5 N3 N2) (Rtc (RmS3 N4 N5 N3 N3) (Rtc (RmS3 N1 N5 N3 N3) (Rtc (RmS3 N5 N5 N3 N3) Rtn)))))))))))));
Ixn = λk0.λk1.k0;
Ixc = λa.λb.λk0.λk1.k1 a b;
Oxn = λk0.λk1.k0;
Oxc = λa.λb.λk0.λk1.k1 a b;
Ixn2 = λk0.λk1.k0;
Ixc2 = λa.λb.λk0.λk1.k1 a b;
Oxn2 = λk0.λk1.k0;
Oxc2 = λa.λb.λk0.λk1.k1 a b;
Ixn3 = λk0.λk1.k0;
Ixc3 = λa.λb.λk0.λk1.k1 a b;
Oxn3 = λk0.λk1.k0;
Oxc3 = λa.λb.λk0.λk1.k1 a b;
Ixn4 = λk0.λk1.k0;
Ixc4 = λa.λb.λk0.λk1.k1 a b;
Oxn4 = λk0.λk1.k0;
Oxc4 = λa.λb.λk0.λk1.k1 a b;
RmPz = Rpc (Rzero N2) (Rpc (Rjeq N1 N2 N3) (Rpc (Rjeq N2 N2 N2) (Rpc Rhalt Rpn)));
RmP1 = Rpc (Rzero N0) (Rpc (Rsucc N0) (Rpc Rhalt Rpn));
Bz = λk0.λk1.λk2.k0;
B0 = λa.λk0.λk1.λk2.k1 a;
B1 = λa.λk0.λk1.λk2.k2 a;
BnDecB = Y (λq.λa.a N0 (λap.NAdd (q ap) (q ap)) (λap.S (NAdd (q ap) (q ap))));
BnSuccB = Y (λq.λa.a (B1 Bz) (λap.B1 ap) (λap.B0 (q ap)));
BnAddB = Y (λq.λa.λb.a b (λap.b (B0 ap) (λbp.B0 (q ap bp)) (λbp.B1 (q ap bp))) (λap.b (B1 ap) (λbp.B1 (q ap bp)) (λbp.B0 (BnSuccB (q ap bp)))));
BnBin = Y (λq.λa.a Bz (λap.BnSuccB (q ap)));
BnCS = Y (λq.λa.a N1 (λap.N1) (λap.S (q ap)));
BnCA = Y (λq.λa.λb.a N1 (λap.b N1 (λbp.S (q ap bp)) (λbp.S (q ap bp))) (λap.b N1 (λbp.S (q ap bp)) (λbp.S (NAdd (q ap bp) (BnCS (BnAddB ap bp))))));
BnT1 = Y (λq.λa.a N0 (λap.N0) (λap.S (q ap)));
BnLen = Y (λq.λa.a N0 (λap.S (q ap)) (λap.S (q ap)));
BnM = B0 (B0 (B0 (B0 (B0 (B0 (B1 (B0 (B0 (B1 (B0 (B0 (B0 (B0 (B1 (B0 (B1 (B1 (B1 (B1 Bz)))))))))))))))))));
Sxn = λk0.λk1.k0;
Sxc = λa.λb.λk0.λk1.k1 a b;
Txn = λk0.λk1.k0;
Txc = λa.λb.λk0.λk1.k1 a b;
TlLast = Y (λq.λa.λb.b a (λba.λbb.q ba bb));
TlCat = Y (λq.λa.λb.a b (λaa.λab.Txc aa (q ab b)));
```

The following local definitions depend on parameters and are used in Theorems 26.1 and 26.2, Corollary 26.3, and Proposition 26.5 (`B.Ch26.Assm1, Assm3, Assm4, Assm5`).

```text
IndSm = Y (λq.λa.λb.b N0 (λba.λbb.NAdd (NLt (IndSz ba) a) (q a bb)));
IndV1 = Y (λq.λa.a Oxn (λaa.λab.Oxc (IndG1 aa) (q ab)));
IndV2 = Y (λq.λa.a Oxn (λaa.λab.Oxc (IndG2 aa) (q ab)));
```

```text
IndSm2 = Y (λq.λa.λb.b N0 (λba.λbb.NAdd (NLt (IndSz2 ba) a) (q a bb)));
IndVg = Y (λq.λa.a Oxn2 (λaa.λab.Oxc2 (IndG aa) (q ab)));
IndVM = Y (λq.λa.a Oxn2 (λaa.λab.Oxc2 (IndOut (IndFin aa)) (q ab)));
IndVg2 = Y (λq.λa.a Oxn3 (λaa.λab.Oxc3 (IndG3 aa) (q ab)));
IndVM2 = Y (λq.λa.a Oxn3 (λaa.λab.Oxc3 (IndOut2 (IndFin2 aa)) (q ab)));
```

```text
IndSm4 = Y (λq.λa.λb.b N0 (λba.λbb.NAdd (NLt (IndSz4 ba) a) (q a bb)));
IndVg3 = Y (λq.λa.a Oxn4 (λaa.λab.Oxc4 (IndG4 aa) (q ab)));
IndVM1 = Y (λq.λa.a Oxn4 (λaa.λab.Oxc4 (IndOut1 (IndFin1 aa)) (q ab)));
IndVM22 = Y (λq.λa.a Oxn4 (λaa.λab.Oxc4 (IndOut22 (IndFin22 aa)) (q ab)));
```

```text
TlVS = Y (λq.λa.λb.b (TlFinS a) (λba.λbb.NAdd (TlStS a ba) (q ba bb)));
TlOS = Y (λq.λa.λb.b (TlDecS a) (λba.λbb.q ba bb));
TlVC = Y (λq.λa.λb.b N0 (λba.λbb.NAdd (TlStT a ba) (q ba bb)));
TlX = Y (λq.λa.λb.λc.b (TlFz a c) (λba.λbb.TlCat (TlSeg a ba c) (q ba bb (TlLast c (TlSeg a ba c)))));
TlAccT = λa.λb.NAdd (TlVC (TlInT a) b) (TlFinT (TlLast (TlInT a) b));
```

## 27. Porting to Lean, Rocq, Agda, and Other Systems for Cross-Checking

By Theorem 26.2 and Corollary 26.3, independent implementations that compute according to the rules give the same values and obey the same laws of the inductive structures. This section surveys how we ported the foundations, category theory, and propositional logic developed here for cross-checking in three dependent type proof assistants (**Lean 4**, **Rocq 9.3** [formerly Coq], and **Agda 2.8**) and on the register machine of Section 26.

### 27.1 Principles for porting and features of the three proof assistants

When moving to another proof assistant, we follow three principles.
1. **Avoid hidden axioms in standard libraries.** Define even natural numbers and lists as our own inductive types. Use `#print axioms` in Lean, `Print Assumptions` in Rocq, and `--safe --without-K` in Agda to check **independence from the axiom of choice, the law of excluded middle, and axiom K**.
2. **Use exactly the recursion rules given here.** For example, write natural number addition `add` in just two lines, `add x Z = x` and `add x (S y) = S (add x y)`.
3. **Check that the system rejects a faulty formula.** For example, in Proposition 25.4 check that replacing the linear coefficient $b+c$ of the sum by $b$ makes the proof fail.

Here we define the syntax trees of `f` and natural number addition in Lean 4, then prove uniqueness of addition, a special case of Theorem 26.1.

```lean
inductive F where
  | base : F
  | step : F → F
  | pair : F → F → F

inductive N where
  | Z : N
  | S : N → N

open N

def add : N → N → N
  | x, Z => x
  | x, S y => S (add x y)

theorem add_unique (g h : N → N → N)
    (g0 : ∀ x, g x Z = x) (gS : ∀ x y, g x (S y) = S (g x y))
    (h0 : ∀ x, h x Z = x) (hS : ∀ x y, h x (S y) = S (h x y)) :
    ∀ x y, g x y = h x y := by
  intro x y
  induction y with
  | Z => exact (g0 x).trans (h0 x).symm
  | S k ih => exact (gS x k).trans ((congrArg S ih).trans (hS x k).symm)

#print axioms add_unique
```

### 27.2 Verifying sign, equality, and translation on the register machine for all inputs

On a register machine with no subtraction instruction we represent the integer $u-v$ by a pair $(u,v)$ of natural numbers. Increment a counter from $0$ and compare when it reaches $u$ and when it reaches $v$ to determine the sign. At Stage 1, `S1.Ch27` gives programs `RmPq` for the sign, `RmPe` for equality, and `RmPsh` for translation. At Stage 2, `B.Ch27` shows that the difference between registers 4 and 5 gives the sign (`Rq.val`) and the difference between registers 2 and 3 stays unchanged (`Rq.st`). The equality test returns $1$ for equal inputs and $0$ for unequal inputs (`Sm.ok`, `Re.all`). We also verify that the registers agree when we interchange the sign test and translation (`Rsh.comm`). For the proof of $\operatorname{st}\circ\varphi=\lim$, see Section 25.3.

### 27.3 Scope of cross-checking and steps for further ports

Previous cross-checks of the foundations cover conversion between `f` syntax trees and natural number chains, the semiring of natural numbers and list concatenation, concrete instances of Theorem 26.1, binary addition, intuitionistic propositional logic T1–T10, and the categories of computation traces and of translations. Here we independently reproduce the checks made when introducing $\varphi$.

Let `A` be the coefficient type. From a constant term $q$ and linear coefficient $b$ form the pair $(b,q)$. Taking binary operations for addition and multiplication as arguments, we check three identities concerning extraction of the standard part, preservation of addition, and change of step size. In each case the two sides coincide upon unfolding the pair definitions. We therefore use neither the field laws for rational numbers nor a convergence assumption here. The three checks do not cover fraction normalization or finite error guarantees.

#### Lean 4

```lean
namespace Phi
variable {A : Type}
def image (q b : A) := (b, q)
def shift (s : A) (mul : A → A → A) (x : A × A) :=
  (mul x.1 s, x.2)
def plus (add : A → A → A) (x y : A × A) :=
  (add x.1 y.1, add x.2 y.2)
theorem st (q b : A) : (image q b).2 = q := rfl
theorem sum (add : A → A → A) (q b r c : A) :
    image (add q r) (add b c) =
    plus add (image q b) (image r c) := rfl
theorem rebase (mul : A → A → A) (s q b : A) :
    shift s mul (image q b) = image q (mul b s) := rfl
#print axioms st
#print axioms sum
#print axioms rebase
end Phi
```

#### Rocq

```coq
Section Affine.
Variable A : Type.
Definition image (q b : A) := (b,q).
Definition shift (s : A) (mul : A -> A -> A) (x : A * A) :=
  (mul (fst x) s, snd x).
Definition plus (add : A -> A -> A) (x y : A * A) :=
  (add (fst x) (fst y), add (snd x) (snd y)).
Theorem st (q b : A) : snd (image q b) = q.
Proof. reflexivity. Qed.
Theorem sum (add : A -> A -> A) (q b r c : A) :
  image (add q r) (add b c) = plus add (image q b) (image r c).
Proof. reflexivity. Qed.
Theorem rebase (mul : A -> A -> A) (s q b : A) :
  shift s mul (image q b) = image q (mul b s).
Proof. reflexivity. Qed.
End Affine.
Print Assumptions st.
Print Assumptions sum.
Print Assumptions rebase.
```

#### Agda

```agda
{-# OPTIONS --safe --without-K #-}
module Phi (A : Set) where

data _≡_ {B : Set} (x : B) : B → Set where
  refl : x ≡ x

data Pair : Set where
  pair : A → A → Pair

image : A → A → Pair
image q b = pair b q
std : Pair → A
std (pair b q) = q
shift : A → (A → A → A) → Pair → Pair
shift s mul (pair b q) = pair (mul b s) q
plus : (A → A → A) → Pair → Pair → Pair
plus add (pair b q) (pair c r) = pair (add b c) (add q r)

st : (q b : A) → std (image q b) ≡ q
st q b = refl
sum : (add : A → A → A) (q b r c : A) →
  image (add q r) (add b c) ≡ plus add (image q b) (image r c)
sum add q b r c = refl
rebase : (mul : A → A → A) (s q b : A) →
  shift s mul (image q b) ≡ image q (mul b s)
rebase mul s q b = refl
```

Save the sources as `Phi.lean`, `Phi.v`, and `Phi.agda`, respectively, and check them with `lean Phi.lean`, `rocq compile Phi.v`, and `agda --safe --without-K Phi.agda`. Lean and Rocq reported that the three theorems depend on no additional axioms. In all three systems the same proof failed when we changed `image (add q r) (add b c)` on the left of the addition identity to `image (add q r) b`.

### 27.4 Stage 1 definitions for Section 27 (`S1.Ch27`)

The following Stage 1 module gives the integer sign function `ZSgn`, the register programs for sign, equality, and translation, and their step count functions (`SgR..RmPsh`). These are the 11 definitions in `S1.Ch27`.

```text
use S1.Ch26;
ZSgn = λa.a (λaa.λab.aa (ab (I Pos N0) (λabp.I Pos N1)) (ab (I Pos N0) (λabp.I Neg N1)));
SgR = Y (λq.λa.λb.a (b (I Pos N0) (λbp.I Neg N1)) (λap.b (I Pos N1) (λbp.q ap bp)));
SgKp = Y (λq.λa.λb.a (b N0 (λbp.N0)) (λap.b N1 (λbp.q ap bp)));
SgKn = Y (λq.λa.λb.a (b N0 (λbp.N1)) (λap.b N0 (λbp.q ap bp)));
SgMn = Y (λq.λa.λb.a N0 (λap.b N0 (λbp.S (q ap bp))));
SgLc = Y (λq.λa.λb.a (b N2 (λbp.N4)) (λap.b N3 (λbp.S (S (S (S (q ap bp)))))));
RmPq = Rpc (Rzero N4) (Rpc (Rzero N5) (Rpc (Rzero N6) (Rpc (Rjeq N6 N0 N7) (Rpc (Rjeq N6 N1 N10) (Rpc (Rsucc N6) (Rpc (Rjeq N6 N6 N3) (Rpc (Rjeq N6 N1 N11) (Rpc (Rsucc N5) (Rpc (Rjeq N6 N6 N11) (Rpc (Rsucc N4) (Rpc Rhalt Rpn)))))))))));
SmR = Y (λq.λa.λb.a (b N1 (λbp.N0)) (λap.b N0 (λbp.q ap bp)));
SmLc = Y (λq.λa.λb.a (b N3 (λbp.N3)) (λap.b N2 (λbp.S (S (S (S (q ap bp)))))));
RmPe = Rpc (Rzero N2) (Rpc (Rzero N3) (Rpc (Rjeq N3 N0 N6) (Rpc (Rjeq N3 N1 N9) (Rpc (Rsucc N3) (Rpc (Rjeq N3 N3 N2) (Rpc (Rjeq N3 N1 N8) (Rpc (Rjeq N3 N3 N9) (Rpc (Rsucc N2) (Rpc Rhalt Rpn)))))))));
RmPsh = Rpc (Rzero N9) (Rpc (Rjeq N9 N7 N5) (Rpc (Rsucc N2) (Rpc (Rsucc N9) (Rpc (Rjeq N9 N9 N1) (Rpc (Rzero N9) (Rpc (Rjeq N9 N8 N10) (Rpc (Rsucc N3) (Rpc (Rsucc N9) (Rpc (Rjeq N9 N9 N6) (Rpc Rhalt Rpn))))))))));
```

## 28. What Have We Proved?

The following input passes verification.

```text
use S1.Ch19;

theorem trial.bare :
  KBind (KDiv KEps KZero) (λz.KEqv z KOne) = N0 by compute;
```

Here `KEps` stands for $\varepsilon$, `KZero` for $0$, and `KOne` for $1$. The test `KEqv` returns `N0` when two values are equal. Have we just proved $\varepsilon/0=1$?

Read the expression from left to right. The term `KDiv KEps KZero` detects division by zero and returns `PhiNone`. The operation `KBind` passes `PhiNone` straight through without calling the function that follows it. **The computation never compares a quotient with one.**

The equation still holds. Put the two definitions side by side.

```text
PhiNone = λn.λs.n;
N0      = λa.λb.a;
```

Both return the first of their two arguments. Give the bound variables matching names and we have the same expression. The verified equation says that the result of this reduction agrees with `N0`.

In Section 24 we went from a proof in words to a formal expression. Here we begin with the expression and read off just what it establishes and how far the result extends.

### 28.1 Check the domain and the conditions for forming an expression

Write out what it takes to “divide two numbers” given as fractions. For $x=P/Q$ and $y=R/S$ we first need $Q\ne0$ and $S\ne0$. This makes $x,y$ elements of the field. If in addition $R\ne0$, we can form the quotient. The three polynomials we test for nonzero values play different roles.

| Condition in the formula | What it tells us |
|---|---|
| `(x : KR)` | $x$ has the shape of a fraction made of two coefficient lists |
| `KOk x = N0` | Both lists are in normal form and the denominator is a nonzero polynomial |
| `BiEq (KNum y) BiNil = N1` | The numerator of the valid representation $y$ is a nonzero polynomial |

In `B.Ch19`, the theorem `K.div.checked` imposes the formation conditions on both $x,y$ and the last condition only on $y$. Excluding $x$ with zero numerator would leave even $0/1=0$ outside the scope of the claim. Either too few conditions or too many can change the meaning of a theorem.

### 28.2 Check that the operations respect equality

We defined equality of $P/Q$ and $R/S$ by cross multiplication. The theorems `K.add.eqv` and `K.mul.eqv` say that changing representatives preserves sums and products. For division we must first show that replacing the divisor by an equal fraction keeps its numerator nonzero. That is the purpose of `K.num.nz.eqv`.

Are we equally free to substitute another fraction representing the same value when we evaluate at the step sizes of a particular stage?

$$
x=\frac{\varepsilon-\eta}{\varepsilon-\eta},\qquad y=\frac11.
$$

In the field we have $x=y$. At stage $0$ the left side is undefined and the right side returns $1$. The statement of `K.stage.eqv` requires both denominators to be nonzero after substitution. Under this condition we can substitute in the cross-product identity and divide both sides by the product of the two denominators. This is the scope of the result about values at a single stage.

Apply Theorem 19.8 to the same two representations. Here `KStart x y` returns $4$. The theorem `K.stage.compare` has no premise requiring separate checks of the denominators after substitution. In our example, validity of the representations and the bound $n\ge4$ suffice. The theorems `K.stage.left` and `K.stage.right` give existence of the two values, and `K.stage.compare` gives agreement of the comparisons. Compare the premises for a single stage with those for every stage from a given point onward.

### 28.3 Read the order of quantifiers and the dependencies of witnesses

Write the sentence “For any degree, $\eta$ is eventually smaller” as a formula about finite stages. Let $k$ be a positive integer and $N,n$ natural numbers.

$$
\begin{aligned}
\text{(a)}\quad &\forall k\ \exists N\ \forall n\ge N
    \quad (n+1)^k<10^n,\\
\text{(b)}\quad &\exists N\ \forall k\ \forall n\ge N
    \quad (n+1)^k<10^n.
\end{aligned}
$$

Lemma 19.5 gives the witness $N(k)=k^2$. It determines the value after receiving $k$, so this proves (a).

In (b) we must return $N$ before receiving $k$. For any proposed $N$, put $n=N+1$ and $k=4n$. The inequality then goes the other way, as we saw in Section 20.4. The difference becomes apparent if we list the arguments the witness function may take before we start looking for it.

### 28.4 Separate necessary and sufficient conditions

For a positive integer $k$ the bound $n\ge k^2$ is sufficient for $(n+1)^k<10^n$. If we allow $k=0$, then at $k=n=0$ both sides equal $1$. Also, at $k=4,n=4$ we have $5^4=625<10000$ even though $4<4^2$. Finding a stage from which the claim holds does not imply we have found the earliest one.

That is why Section 35 puts two formulas for the onset of rank agreement side by side. The theorem `Mx.first.stage` says that from the returned stage onward every entry is defined and the rank after substitution equals the original rank. The theorem `Mx.first.sharp` says that if the returned number is $j+1$, the condition fails at stage $j$. We need the latter result to claim minimality.

Sometimes we need the converse. To decide equality of fraction representations by normalization, knowing that identical normal forms imply equality leaves us without an answer when normal forms differ. In Section 12 we also proved that equal fractions yield identical normal forms. Place the premises and conclusions of `Phi.rat.cong` and `Phi.rat.reflect` side by side to see which direction justifies each verdict.

For the bivariate fractions of Section 19, even after normalizing the coefficient lists the numerator and denominator may still share a factor. Here `KEqv` decides equality. Normalizing the coefficient lists and giving each field element a unique fraction representation are distinct tasks.

### 28.5 Trace the assumptions of a theorem

In a field, let $x\ne0$. If $xw=1$, then $w$ is the inverse of $x$. We can check this by associativity and commutativity of multiplication as follows.

$$
x^{-1}=x^{-1}\cdot1=x^{-1}(xw)=(xx^{-1})w=1\cdot w=w.
$$

In `B.Ch13.Assm` the theorem `E.inv.unique` carries out this calculation for an abstract object $E$. Its statement includes $x\ne0$ and $xw=1$. Tracing the proof further reveals the laws of multiplication and the law $x\cdot x^{-1}=1$ supplied by `E.mul.inv.r`. The module introduces the latter as a premise with `assume`.

In the same module, when `E.add.zero.l` proves $0_E+x=x$, it uses membership of $0_E$ to apply commutativity. Here is a derivation of this membership result `E.zero.in`. From $1_E\in E$ (`E.one.in`) and closure under negation and addition (`E.neg.in`, `E.add.in`) we obtain $1_E+(-1_E)\in E$. By `E.add.neg.r` this sum equals $0_E$. Thus `E.zero.in` requires no separate assumption.

For the concrete field built from two step sizes, we proved in `K.mul.inv` that multiplying a fraction by the fraction obtained by interchanging its numerator and denominator gives one. Here too we require a valid fraction with nonzero numerator. The count “0 additional assumptions” leaves these conditions in the theorem statement in force.

### 28.6 Construct counterexamples to detect faulty formulations

Let us repair the opening formula. We wanted to say that we obtained a quotient and that this quotient equals one. Wrapping the result of the comparison in `PhiSome` records success in the equation itself.

```text
use S1.Ch19;

theorem trial.none :
  KDiv KEps KZero = PhiNone by compute;

theorem trial.good :
  KBind (KDiv KEps KEps) (λz.PhiSome (KEqv z KOne))
  = PhiSome N0 by compute;
```

Try replacing the second `KEps` in `trial.good` with `KZero`. The left side becomes `PhiNone` and the right side `PhiSome N0`. They differ. We can now distinguish “there was no quotient” from “we obtained a quotient and the comparison gave equality.”

A failed verification alone supplies no counterexample. The computation may have stopped partway through. In this example we can reduce both sides to the end and check that one returns its first argument while the other passes `N0` to its second argument.

Once you have a valid input, make another for which the conclusion should fail. If both give the same answer, reread the formula for the conclusion before tracing the proof back to the start. What exactly has to be equal for that formula to hold?

### 28.7 Reconstructing the claim from the theorem formula

How much of the claim in the prose can we read from the formula accepted by the verifier? We call the following procedure a **reconstruction check**. Hide the prose and the theorem name, reconstruct the claim from the formula, and compare it with the original text.

First record the claim and questions suggested by the prose alone. Set these beside the reconstruction from the formula. After comparing them, record which definitions, type introduction rules, explicit assumptions, and theorems resolved each original question. If no supporting evidence is found, leave the question open.

Write out the ranges of the variables, premises, and conclusion using the definitions of the symbols. For each witness record which variables are already given when the witness is chosen. Uncover the text and match the conditions it calls for with those recovered from the formula, one by one. If the readings differ, look for an input on which only one holds.

For example, read the following formula from Section 9.

```text
(x : QR) (ox : QOk x = N0) :
  QEqv (QMulr x (QInvr x)) (Q (I Pos N1) (I Pos N1)) = N0
```

Let $x$ be a valid fraction representation $(a,b)$. The operation `QInvr` swaps the components, `QMulr` multiplies componentwise, and `QEqv` compares cross products. Thus the conclusion says that the pairs $(ab,ba)$ and $(1,1)$ have equal cross products. Even at $(a,b)=(0,1)$ we have $0\cdot1=1\cdot0$. Yet neither the swapped pair $(1,0)$ nor the product $(0,0)$ represents a rational number.

The formula is `Q.mulr.inv.eqv`. To assert the existence of a multiplicative inverse, we also need the swapped pair to be a valid representation. The theorem `Q.ok.invr` stating this includes the condition $a\ne0$. Once `Q.ok.mulr` gives validity of the product, we can read the equality of cross products as an equality of rational numbers.

For fractions of polynomials in Section 12, both `F.ok.inv` and `F.mul.inv` include the nonzero numerator condition. If we remove just this condition and try the same proofs, `F.mul.inv` still goes through because it compares cross products. For `F.ok.inv`, the zero polynomial as numerator and the constant polynomial $1$ as denominator give a counterexample. A premise unused in one proof can be a condition for applying the neighboring theorem.

Remove condition $A$, let $\Gamma$ be the remaining premises, and write $C$ for the conclusion. If from $\Gamma$ we can derive $C$, also check whether from $\Gamma$ we can derive $A$. A substitution satisfying $\Gamma$ but violating $A$ shows that the removal broadens the input domain. Treat the case where $\Gamma$ alone yields a contradiction separately from cases with inputs satisfying the premises.

Two conditions that can each be omitted separately may be indispensable as a pair. In `Ms.same`, under $x=y$ either `MScalar x` or `MScalar y` implies the other. Remove both and substitute for $x,y$ the same term `λk.N1`. Although $x=y$ holds, `KEqv x y` reduces to `N1` and the conclusion `KEqv x y = N0` fails. Here `MScalar` is the validity condition for bivariate fraction representations in Section 33.

A condition overlooked in formalizing a claim can escape notice again on rereading it. Failure of the same proof after deleting a premise also leaves open the possibility of a different proof. Record which condition changed and whether a proof or a counterexample was obtained for the modified formula. If the computation reaches its limit, leave the verdict open.

## 29. Comparison with the Real Numbers and the Question of Completeness

Sometimes we carry out the same calculation and obtain the same value. At other times the very quantity we ask for differs. To see the distinction, we first use decimals to compare the value at each stage, the limit, and the image under $\varphi$. We then ask what becomes of claims that depend on completeness of the reals when we work in $\mathsf{F}_\varepsilon$.

### 29.1 What can we read from the same decimal?

In ordinary real notation $0.999\ldots$ equals $1$. Evaluating the repeating record `0._9` as a rational number also gives $1$. Now ask how far the decimal truncated after $n$ places falls short of $1$. The answer is $10^{-n}$. By associating $10^{-n}$ with $\eta$, we obtain the expression $1-\eta$, which lets us compute the shortfall for a specified number of places.

The standard part $\operatorname{st}(1-\eta)=1$ links these readings. Within ZFC too, we can construct an ordered field corresponding to $\mathsf{F}_\varepsilon$ by ordering the rational function field $\mathbb{Q}(\varepsilon)$ according to the first nonzero coefficient in ascending order of degree. In the decimal rows of the table, the second column gives the usual value and the third gives the expression for finite truncations.

### 29.2 Comparison with conventional mathematics

| Topic | Conventional mathematics (ZFC and $\mathbb{R}$) | The present foundation (f-generative system) | Sections |
|---|---|---|---|
| $0.999\ldots$ | $1$ | Truncations have image $1-\eta$ and standard part $1$ | 19 |
| $0.333\ldots$ | $1/3$ | Truncations have image $(1-\eta)/3$ | 9, 19 |
| $3\times 0.333\ldots$ | $1$ | Tripling at the same precision gives $1-\eta$ | 19 |
| $1/(n+1)$ and $2/(n+1)$ | Both have limit $0$ | Images at the same step size are $\varepsilon$ and $2\varepsilon$ | 10, 11 |
| $1/(n+1)$ and $10^{-n}$ | Both have limit $0$ | $\eta/\varepsilon$ is positive with standard part $0$ | 19 |
| Preservation of addition | $\lim(a_n+b_n)=\lim a_n+\lim b_n$ for convergent sequences | $\varphi_{t,u}(A+B)=\varphi_{t,u}(A)+\varphi_{t,u}(B)$ for rational expressions evaluated at the same stage | 12, 19, 25 |
| Infinitesimal and infinite elements | None in $\mathbb{R}$ (Archimedean property) | For each rational $r>0$, the field $\mathsf{F}_\varepsilon$ satisfies $0<\varepsilon<r$ and $\varepsilon^{-1}>1/r$ | 12 |
| Least upper bounds (completeness) | Every nonempty set bounded above has a supremum | Fails in $\mathsf{F}_\varepsilon$ (Section 29.3) | 29 |
| Intermediate values and nested intervals | Hold for continuous functions on intervals and for nested closed intervals with widths tending to zero, respectively | In $\mathsf{F}_\varepsilon$, the equation $x^2-2=0$ has no solution and the intervals for $\sqrt{2}$ whose widths tend to zero at rational precision have no common point | 12, 15, 29 |
| The totality of numbers and uncountability | A single uncountable set $\mathbb{R}$ | Types introduced as needed, each representation a finite string | 13, 22, 29 |
| Excluded middle and existence proofs | Excluded middle holds for every proposition and contradiction can prove existence | Case splits require decidable properties and existence requires a function computing witnesses | 2, 24 |
| Menger sponge | Three-dimensional Lebesgue measure $0$ | Finite-stage volumes have image $\varepsilon_{20/27}$ and standard part $0$ | 20 |

### 29.3 Proof that $\mathsf{F}_\varepsilon$ is incomplete

We examine four examples. In Companion Paper II [2], `B.Ch29` establishes concrete inequalities and the absence of certain square roots. The module `B.Ch29.Assm` draws consequences from given lower or upper bounds and obtains contradictions from proposed limits or common points of intervals.

1. **Sets without an infimum or a supremum.** Consider the lower bounds of the positive rationals. Both $0$ and $\varepsilon$ are lower bounds. Given any lower bound $s$, for each positive rational $r>0$ we have $s\le r/2$ and $\varepsilon < r/2$, so $s+\varepsilon < r$. Thus **$s+\varepsilon$ is a lower bound strictly greater than $s$**. There is no greatest lower bound (infimum). Reversing signs shows that the negative rationals have no supremum.
2. **A bounded monotone sequence that fails to converge at full precision.** The sequence $1/(n+1)$ decreases and has lower bound $0$. Yet it converges to no element of $\mathsf{F}_\varepsilon$ at full precision (Section 18.1). Given a limit and a way to choose a starting stage for each precision, take $\delta=\varepsilon$. The gap between consecutive terms, $1/((N+1)(N+2))$, would have to be less than $2\varepsilon$, whereas every positive rational exceeds $2\varepsilon$.
3. **Failure of the intermediate value theorem.** The polynomial $P(x)=x^2-2$ satisfies $P(1)=-1<0,\;P(2)=2>0$ but has no root in $\mathsf{F}_\varepsilon$ (Proposition 12.5). Even if we pass to the extension $\mathsf{T}$, parity of the valuations of the components shows that $x^2 = \varepsilon^{2n+1}$ has no solution in $\mathsf{T}$ (`S1.Ch29` and `B.Ch29`).
4. **Nested closed intervals with no common point.** Consider the bisection intervals for $\sqrt{2}$, denoted by $[L_p,U_p]$. Suppose some $x\in\mathsf{F}_\varepsilon$ belongs to all of them. From stage 1 onward $1\le x\le 2$, so $x$ is finite and its standard part $r=\operatorname{st}(x)\in\mathsf{Q}$ also lies in every interval.

   Since $r^2\ne 2$, taking the positive denominator of $|r^2-2|/8$ in lowest terms and calling it $d$ gives $|r^2-2|\ge 8/d$. Yet at stage $p=d+1$ the width is at most $2^{-d}$. Both $r^2$ and $2$ lie between $L_p^2$ and $U_p^2$. Since $U_p+L_p\le4$, it follows that $|r^2-2|\le (U_p-L_p)(U_p+L_p)\le 4\cdot 2^{-d}<8/d$, a contradiction (`B2.lab.w`, `Nt.rat.at`, `Nt.none`).

   The widths can be made smaller than any positive rational, but at each stage the width is a positive rational and therefore exceeds $\varepsilon$. This example leaves open the assertion with the additional condition that the widths approach zero at **full precision**.

The arithmetic and order of natural numbers, integers, and rationals, the formal calculus of polynomials, interval approximation at rational precision, and the ordered field axioms themselves all agree fully with conventional mathematics.

### 29.4 Stage 1 definitions for Section 29 (`S1.Ch29`)

The following two Stage 1 definitions give the second projection on the extension $\mathsf{T}$, called `TSnd`, and the function computing $\varepsilon^n$, called `FNEpsn`. Together they form `S1.Ch29`.

```text
use S1.Ch27;
TSnd = λa.a (λaa.λab.ab);
FNEpsn = Y (λq.λa.a FNOne (λap.FNMul (q ap) FNEps));
```

## 30. Working without the Axiom of Choice

### 30.1 The axiom of choice and why we can do without it

The **axiom of choice** asserts that for an infinite family of nonempty sets, a function exists that selects one element from each, even when no explicit rule for selecting them is given. Over ZF it is equivalent to the well-ordering theorem and to Zorn’s lemma. Its consequences include the existence of nonmeasurable sets and the Banach–Tarski paradox. A standard construction of the hyperreal field $^*\mathbb{R}$ in nonstandard analysis (Robinson 1966) also uses the existence of a nonprincipal ultrafilter, which follows from choice.

Three features let us carry out the internal constructions in this paper without invoking the axiom of choice.
1. **Specify a rule for choosing among finitely many candidates.** Suppose there is at least one candidate. Represent the candidates by strings, put them in order, and take the first.
2. **Express existence by a witness function.** As in Sections 2.3 and 24.5, an existence claim comes with an explicit λ-function computing a witness from the input.
3. **Replace nonconstructive existence arguments with input data and normalization.** Normalization (`ZNm, QNorm, FNorm`) fixes unique representatives for integers, rationals, and rational expressions in one variable. To construct intervals from a Cauchy sequence we use a modulus $\mu$. To take the reciprocal of an interval-generating label we use evidence of separation from zero. We constructed the infinitesimal $\varepsilon$ as a ratio of polynomials $\varepsilon/1$ without an ultrafilter. In the field $\mathsf{F}_\varepsilon$ containing this ratio we can decide equality and order in finitely many steps.

### 30.2 Benefits and limitations

**Benefits**
- Every existence theorem gives an executable algorithm for computing a witness.
- Computing on the same input with the same reduction rules in the same order reproduces the same trace. A verifier can check every step.
- Readers who accept choice and constructive readers who dispense with it can share results that require few assumptions. We explore how far the constructions can go without choice. We make no claim that the axiom of choice or the Banach–Tarski theorem is false.

**Limitations**
- We cannot invoke wholesale the existence of a basis for every vector space or the general Tychonoff theorem.
- We have no **transfer principle** like that for the hyperreals. First-order statements about the reals, such as “Every positive element has a square root,” do not carry over automatically. We construct each extension we need.

## 31. What Fails and What We Leave Unclaimed

To clarify the scope of the paper, we collect (1) claims that fail under our definitions, (2) claims we do not make, and (3) basic distinctions that must be kept in view.

### 31.1 Claims that fail under our definitions

- Ratios of linear expressions in $\mathsf{L}$ alone are closed under multiplication (refuted in Proposition 11.2).
- The field $\mathsf{F}_\varepsilon$ contains a solution to $x^2=2$ or $x^2=\varepsilon$ (refuted in Proposition 12.5, Section 12.6).
- The standard part $\operatorname{st}$ can be extended to all of $\mathsf{F}_\varepsilon$ while preserving multiplication (refuted in Section 12.5).

- We can express $\eta$ as a rational expression in $\varepsilon$ alone. The reverse, expressing $\varepsilon$ in terms of $\eta$ alone, also fails. In either direction clearing denominators would produce a nonzero bivariate polynomial whose value is zero at every sufficiently late stage, contradicting Theorem 19.6.
- We can identify $G(0,1)$ and $G(0,2)$ because they share a subsequence, while preserving both addition and $\varphi(G(0,1))>0$ (Section 11.3).
- In $\mathsf{F}_\varepsilon$ we have the least upper bound property (completeness), the general intermediate value theorem, or a common point for every nested sequence of closed intervals whose widths approach zero at rational precision (all refuted in Section 29.3).
- A trace with at least one step can have an inverse in the category of computation traces (refuted in Proposition 25.2).

### 31.2 Claims we do not make

- **Foundations and set theory.** We do not claim that conventional mathematics (ZFC or the reals $\mathbb{R}$) is mistaken, that we have proved the consistency of our system within the system itself, or that every classical real number has a finite string representation.
- **Analysis and calculus.** We do not claim that differentiation of exponential, logarithmic, and trigonometric functions or indefinite integration of general rational functions (which can require logarithms and arctangents) stays within $\mathsf{F}_\varepsilon$, or that the system replaces the transfer principle of nonstandard analysis.
- **Computation and machine verification.** We make no claim to decide termination automatically for every program, prove a universal theorem by a finite sample of successful computations, or guarantee agreement of values for implementations whose adherence to the rules is unchecked. We have not formally verified the browser’s JavaScript engine.

### 31.3 Twelve distinctions worth keeping in mind

| Easily confused notions | How they differ | Sections |
|---|---|---|
| Iteration count $n$ / coefficient $b$ / precision $p$ | Stage index, multiplier of the step size, and required interval width | 1, 10, 15 |
| Generation record $G(q,b)$ / linear expression $q+b\varepsilon$ | A rule returning responses and a symbolic expression for them | 10, 11 |
| Scaling at a fixed stage / changing the step size | $s(q+b\varepsilon)$ and $q+bs\varepsilon$ may have different constant terms | 11, 25 |
| Fraction $1/3$ / repeating record `0._3` / truncation at $n$ digits | A rational number, a five-tuple, and the response $(1-10^{-n})/3$ | 9, 19 |
| Agreement at selected indices / at the same stage | Even though $u_n=t_{10^n-1}$, the values $u_n$ and $t_n$ differ for all $n\ge1$ | 19 |
| Equality in the field / existence of a value at one stage | $(\varepsilon-\eta)/(\varepsilon-\eta)=1$, yet the left representation has no value at stage $0$ | 19, 28 |
| Rational precision / full precision | Only $\delta\in\mathsf{Q}_{>0}$, or any positive element $\delta>0$, including infinitesimals | 18 |
| Syntactic identity / computational equivalence / type-specific equality | Identical strings / reduction to a common term by δ and β / equal cross products, for example | 6 |
| Encodability / provability | Expressing a proposition as a string of `f` and parentheses alone neither decides it nor proves it | 4, 23, 28 |
| Stage 1 computation check / Stage 2 inductive proof | Checking an individual reduction and using structural induction for all inputs | 23, 24 |
| Mathematical termination / physical resource limits | Even a finite computation may exceed the time or memory available | 23, 26 |
| Internal machine verification / external comparison | Verified theorems in Companion Paper II [2] and comparative arguments concerning $\mathbb{R}$ and $\mathbf{No}$ | 2, 21, 22 |

## 32. Prospects for Further Work

This section explores directions for theory and applications building on the results so far. We consider higher transformations between computational histories and a question at the heart of modern foundations. What does it mean to be equal?

### 32.1 Extensions within the system and applications in computing, science, and engineering

- **Real algebraic extensions and Puiseux series.** One direction is to extend $\mathsf{F}_\varepsilon$ to allow fractional powers $\varepsilon^{1/q}$ and real algebraic coefficients. Among the resulting Puiseux series (Basu–Pollack–Roy, Section 2.6), we might represent algebraic ones by a polynomial they satisfy, information identifying the root, and a procedure for generating coefficients. One goal is to specify the required extension and an order test each time we take a square root.
- **Interval-generating labels for elementary functions.** For $\exp x$ give an upper bound on the remainder of the series. For $\sin x$ and $\cos x$ give a point from which the magnitudes of the terms decrease monotonically. We can then treat the finite initial segment and the tail separately. For $\arctan x$ with $|x|>1$, use the reciprocal and $\pi/2$ to bring the argument within the range of convergence. Once we have a modulus for the error, we can apply Theorem 16.1 or 16.3.
- **Symbolic perturbation in computational geometry and automatic differentiation.** In symbolic perturbation one perturbs the coordinates of a degenerate configuration of points slightly by polynomials in $\varepsilon$ (Edelsbrunner–Mücke 1990). Here, as in perturbation methods for linear programming (Charnes 1952), the sign of the first nonzero coefficient in ascending order of degree can decide comparisons. Also, `MAe` (Section 32.3) takes a polynomial $P$ with rational coefficients and a rational $a$ and computes the coefficients of $P(a+\varepsilon)$ exactly, including those of higher degrees. In Companion Paper II [2], `B.Ch32` proves that the constant term is $P(a)$ and the linear coefficient $DP(a)$. Further, if $Q(a)\ne0$, take the difference quotient of $P/Q$ at $a$ with step size $\varepsilon$. Applying `FSt` gives $(DP(a)Q(a)-P(a)DQ(a))/Q(a)^2$ (`F.dq.st`). For example, for $1/x$ at $2$ the standard part of the difference quotient is $-1/4$ (`F.ex.dq`).

#### A single infinitesimal in a matrix

The two rows $(1,1)$ and $(1,1+\eta)$ coincide when we take standard parts. Yet at stage $k$ the second entry of their difference is $10^{-k}$, which never vanishes at any stage. In Sections 33–35 we study how this distinction affects solutions of equations and the rank of a matrix. The key is to decide which expressions in the entries to use in the comparison theorem of Section 19.

#### Before introducing a third step size

We would like to extend the computations of Section 19 with $\varepsilon$ and $\eta$ to include $\xi$ from Section 20. First consider adding to $10^{-n}$ and $(20/27)^n$ a third step size $(2/27)^n$. Write $\zeta$ for the new symbol. For every $n$ we have

$$
(2/27)^n=10^{-n}(20/27)^n
$$

so we must set $\zeta=\eta\xi$. If we treated all three symbols as independent variables, the supposedly nonzero polynomial $\zeta-\eta\xi$ would evaluate to zero at every stage.

Now consider $\eta$ and $\xi$. Their monomial $\eta^a\xi^b$ has common ratio $10^{-a}(20/27)^b$. If two such monomials have the same ratio, comparison of the exponent of the prime $3$ first gives equal values of $b$ and then of $a$. After grouping terms with the same ratio we can therefore start with the term of largest ratio.

For example, although $\eta<\xi$, we also have $\xi^8<\eta$. Indeed, $20^8\cdot10<27^8$, so for $n\ge1$ we have $(20/27)^{8n}<10^{-n}$. We cannot simply examine the two exponents separately in increasing order.

A question for future work is how, given finitely many rational common ratios, to determine the equalities among their products, order the terms accordingly, and compute a stage from which the sign is fixed even when the coefficients are polynomials in $\varepsilon$. The implementation in Section 19 handles $\varepsilon$ and $\eta$.

### 32.2 Transforming computational histories and the meaning of equality

With $I=\lambda z.\,z$ from Section 25.1, reduce $(I\,a)\,(I\,b)$ to $a\,b$. One history starts on the left and another on the right. We can view interchanging two disjoint reductions as a transformation from one history to another (a **2-morphism**). The two ways to go from $I\,(I\,x)$ to $I\,x$ in one step offer no pair of steps to interchange. This distinction connects with work on permutations of reductions and commutation of independent operations (Lévy 1978, Mazurkiewicz 1977).

There are six orders in which we can reduce each of the three sites in $(I\,a)\,(I\,b)\,(I\,c)$ once. Connecting orders that differ by a swap of adjacent steps gives a hexagon. From a vertex we can reach its opposite in three swaps going either way around. How to define a **3-morphism** between these two transformations remains open here.

In homotopy type theory one reads evidence of equality $a=b$ as a path. Voevodsky’s **univalence axiom** says that the canonical map from equality of two types to equivalence between them is itself an equivalence (*Homotopy Type Theory*, Section 2.10, Deligne 2018). Our computation traces have a direction. A history with even one step has no inverse (Proposition 25.2). To relate a record of computation to evidence of equality, we must ask which equality we are using on which type.

### 32.3 Stage 1 definitions for Section 32 (`S1.Ch32`)

The Stage 1 module `S1.Ch32` contains just the following definition. The operation `MAe` takes an M-polynomial $P(x)$, substitutes $x = a + \varepsilon$, and expands. From the resulting coefficient list we can read the constant term $P(a)$ and the linear coefficient $DP(a)$.

```text
use S1.Ch29;
MAe = Y (λq.λa.λb.a QN (λaa.λab.MAdd (MOfQ aa) (MMul (QC b (QC (Q (I Pos N1) (I Pos N1)) QN)) (q ab b))));
```

## 33. Vectors and Matrices with Infinitesimal Entries

The next three sections develop linear algebra over the ordered field of two step sizes. We use $k$ for the stage, keeping it distinct from the matrix dimensions $m,n$. Defining the rank agreement threshold requires using the same $k$ for every entry and fixing their fraction representations.

### 33.1 Entries and dimensions

Write $K=\mathsf F_{\varepsilon,\eta}=\mathbb Q(\varepsilon,\eta)$ for short. Scalars are given by valid fraction representations as in Section 19. We compare two representations by cross multiplication. For example, $\eta/\eta$ and $1$ represent the same scalar. If we change representatives, we check separately whether substitution is possible at a particular stage.

A vector of length $n$ is a list of $n$ scalars with indices from $0$ to $n-1$. For a matrix with $m$ rows and $n$ columns, each row has length $n$ and there are $m$ such rows in the list. In the expression $Ax$ we read $x$ as a column vector.

We include empty matrices. When $m=0$ the row list cannot tell us the number of columns, so we give the dimensions as explicit arguments.

**Entrywise equality.** For matrices $A,B$ of the same dimensions, if for every $i<m,\ j<n$ we have $a_{ij}=b_{ij}$, we write $A=B$. We use the same convention for vectors.

The relation `MScalar` describes representations satisfying `KOk`, the relation `MVector` finite lists of them, and `MTable` finite lists of rows. The test `MxShape m n A` checks the row count and the length of each row. The test `MxEq m n A B` decides whether all corresponding entries agree within the indicated range. In both tests `N0` means true. Since an out-of-range lookup returns zero by convention, we check dimensions before testing equality. This distinguishes a short row from one padded with zeros at the end.

**Proposition 33.1.** For two matrices of the same dimensions, the equality test returns true if and only if all corresponding entries are equal. The test is reflexive, symmetric, and transitive.

**Proof.** Compare one pair of entries at a time from the end of a row. If they agree, continue with the remaining columns. Repeat the procedure for the rows. If the test returns true, the entries agree at every position. Conversely, if the test fails, we can return the row in which we found a difference and the column in that row where the entries differed. This cannot happen if all entries agree. On an empty list the test returns true at once. The three laws follow from the corresponding laws of equality for each entry. □ (Stage 1, `S1.Ch33`. For Stage 2, see `B.Ch33` in Companion Paper II [2].)

See `Mm.entry`, `Mm.test.ext` and `Mm.refl`, `Mm.sym`, `Mm.trans`.

The formal theorem `Mm.entry` applies to every entry in the range specified by $m,n$. If both `MxShape` tests return true, out-of-range entries of both matrices are zero. The theorem `Mm.full` uses this to state agreement of entries with no restriction on the indices.

### 33.2 Vector sums and inner products

Define addition and scalar multiplication by $(x+y)_i=x_i+y_i$ and $(cx)_i=cx_i$. Every entry of the zero vector is zero, and we put $-x=(-1)x$. Fixing one index reduces associativity and commutativity of addition, the laws for zero and additive inverses, associativity and the identity law for scalar multiplication, and both distributive laws to equations in $K$. Define matrix addition and scalar multiplication in the same way.

For $j<n$ the standard basis vector $e_j$ has entry $j$ equal to $1$ and all other entries zero. Define the inner product of two vectors by

$$
\langle x,y\rangle=\sum_{i=0}^{n-1}x_i y_i
$$

An empty sum is zero.

**Proposition 33.2.** This inner product is symmetric and linear in each argument. We have $\langle x,e_j\rangle=x_j$, and if $x\ne0$ then $\langle x,x\rangle>0$.

**Proof.** Symmetry follows from commutativity of multiplication. Induction on the number of terms extends distributivity and the rule for factoring out a common scalar from the summands to the whole sum. For the inner product with $e_j$ only the term at index $j$ remains. Each $x_i^2$ is nonnegative, and for a nonzero vector at least one term is positive. The finite sum is positive. □ (Stage 1, `S1.Ch33`. For Stage 2, see `B.Ch33` in Companion Paper II [2].)

See `Mv.dot.comm`, `Mv.dot.add.l`, `Mv.dot.scale.l`, `Mv.basis.sum`, and `Mv.dot.pos`.


### 33.3 Matrix action and multiplication

An $m$ by $n$ matrix $A$ sends a vector $x$ of length $n$ to a vector $Ax$ of length $m$. Entry $i$ is the inner product of row $i$ with $x$. Let $B$ have $n$ rows and $p$ columns. Define matrix multiplication and transposition as follows.

$$
(Ax)_i=\sum_{j<n}a_{ij}x_j,\qquad
(AB)_{i\ell}=\sum_{j<n}a_{ij}b_{j\ell},\qquad
(A^{\mathsf T})_{ji}=a_{ij}.
$$

**Theorem 33.3.** The action of $A$ is linear, and $Ae_j$ is the column of $A$ with index $j$. When the dimensions match, matrix multiplication is linear in each argument and we have

$$
(AB)x=A(Bx),\qquad (AB)C=A(BC),\qquad I_m A=A=AI_n
$$

In $I_n$ the column with index $j$ is $e_j$.

**Proof.** Linearity and the identity matrix laws follow from Proposition 33.2. Using the column of $C$ with index $\ell$, expand entry $(i,\ell)$ of the two products to obtain

$$
\sum_{k<p}\left(\sum_{j<n}a_{ij}b_{jk}\right)c_{k\ell}
=\sum_{j<n}\sum_{k<p}a_{ij}b_{jk}c_{k\ell}
=\sum_{j<n}a_{ij}\left(\sum_{k<p}b_{jk}c_{k\ell}\right).
$$

The first equality interchanges the finite sums. This follows by induction on $n$. For $n=0$ both sides are zero, and increasing $n$ by one adds $\sum_{k<p}a_{in}b_{nk}c_{k\ell}$ to both sides. This gives associativity. Taking $C$ to have just one column gives composition of the actions. □ (Stage 1, `S1.Ch33`. For Stage 2, see `B.Ch33` in Companion Paper II [2].)

In the formal proof `Mm.product.l` and `Mm.product.r` rewrite the two expressions as the same double sum, while `Mm.mul.assoc` and `Mv.compose` give the two conclusions.

### 33.4 Reading a value at a single stage and taking the standard part

At stage $k$ make the following substitution in every entry.

$$
\varepsilon=t_k=\frac1{k+1},\qquad \eta=u_k=10^{-k}
$$

If no denominator vanishes, write $A[k]$ for the resulting rational matrix. If even one vanishes, there is no response at that stage. The operation `MxRead A k` distinguishes the cases with `PhiSome` and `PhiNone`.

We take the standard part entry by entry only when all entries are finite in the sense of Section 19, and write $\operatorname{st} A$ for the result. The procedures `MxStVector` and `MxSt` act on vectors and matrices, respectively. Finiteness here is a separate condition from having finitely many entries.


**Lemma 33.4.** Finite scalars are closed under addition, subtraction, and multiplication. The standard part preserves these three operations.

**Proof.** Let $P/Q$ be finite. For zero numerator we can use $0/1$. For nonzero numerator, if the least degree in $\eta$ were lower in the numerator than in the denominator, the element would be infinite. Thus as long as the denominator is divisible by $\eta$, so is the numerator. Remove leading zero rows from both coefficient lists, one at a time. The denominator is a nonzero polynomial, so the process stops.

In the resulting representation the denominator’s constant term in $\eta$ is a nonzero polynomial in $\varepsilon$. We can set $\eta=0$ to pass to the one-variable field $\mathsf F_\varepsilon$ and take the standard part of the resulting finite element there. When we form a common denominator or multiply fractions, the constant term of the new denominator is the product of the original constant terms and is again nonzero. Hence substitution of $\eta=0$ preserves addition, subtraction, and multiplication. The one-variable laws for standard parts give the result. The theorem `K.st.eqv` shows that changing the representation has no effect. □ (Stage 1, `S1.Ch19` and `S1.Ch33`. For Stage 2, see `B.Ch19` and `B.Ch33` in Companion Paper II [2].)

The relation `MRes x q` uses a representation equivalent to $x$, say $y$. It records that the denominator’s constant term in $\eta$ is nonzero and that the fraction obtained at $\eta=0$ is finite with standard part $q$. We construct evidence of this relation in `Mr.exists` and handle the three operations in `Mx.st.add`, `Mx.st.sub`, and `Mx.st.mul`. As $\eta/\eta$ illustrates, we cannot simply set both symbols to zero at the outset without checking the denominator.

**Proposition 33.5.** For matrices with finite entries, taking standard parts preserves addition, multiplication by a finite scalar, transposition, and multiplication of matrices. When all inputs are defined at stage $k$, substitution at that stage also preserves these four operations. In particular,

$$
\operatorname{st}(AB)=(\operatorname{st} A)(\operatorname{st} B),
\qquad (AB)[k]=A[k]B[k]
$$

under the respective conditions above.

**Proof.** Each formula for an entry uses only selection of entries and finitely many additions and multiplications. For standard parts apply Lemma 33.4. For substitution check that the product of the input denominators is nonzero and expand the numerators of sums and products. For entries of the matrix product use induction on the number of summands. □ (Stage 1, `S1.Ch33`. For Stage 2, see `B.Ch33` in Companion Paper II [2].)

The theorems `Mx.st.product.ok` and `Mx.at.product.ok` establish that we can apply the respective operations to the product, while `Mx.st.product` and `Mx.at.product` establish entrywise agreement.

### 33.5 Stage 1 definitions for Section 33 (`S1.Ch33`)

The first argument of `MxGet` is the default value for out-of-range indices. The function `MxBuild` advances the index the specified number of times, and `MxGrid` nests two such constructions. The list `MxDown n` runs down from $n-1$ to $0$. The internal expressions `MxAt` and `MxStData` build just the value part of the result. To check that a value exists, use `MxRead` and `MxSt`, respectively.

```text
use S1.Ch20;
MxNil = λz.λs.z;
MxCons = λx.λr.λz.λs.s x r;
MxLen = Y (λf.λr.r N0 (λx.λt.S (f t)));
MxGet = Y (λf.λz.λr.λi.r z (λx.λt.i x (λk.f z t k)));
MxVecAt = MxGet KZero;
MxRow = MxGet MxNil;
MxEntry = λa.λi.MxVecAt (MxRow a i);
MxQEntry = λa.λi.MxGet QRnZero (MxRow a i);
MxMap = Y (λg.λf.λr.r MxNil (λx.λt.MxCons (f x) (g f t)));
MxBuild = Y (λg.λn.λb.λf.n MxNil (λm.MxCons (f b) (g m (S b) f)));
MxGrid = λm.λn.λf.MxBuild m N0 (λi.MxBuild n N0 (f i));
MxDown = Y (λg.λn.n MxNil (λk.MxCons k (g k)));
MxRevTo = Y (λg.λp.λs.p s (λx.λr.g r (MxCons x s)));
MxRev = λp.MxRevTo p MxNil;
MxRowCut = Y (λg.λr.r N1 (λx.λt.NMax (KReady x) (g t)));
MxCut = Y (λg.λa.a N1 (λr.λw.NMax (MxRowCut r) (g w)));
MxRowQ = λn.MxMap (λx.KValue x n);
MxAt = λa.λn.MxMap (MxRowQ n) a;
MxWidths = Y (λg.λn.λa.a N0 (λv.λt.NAdd (NEq (MxLen v) n) (g n t)));
MxShape = λm.λn.λa.NAdd (NEq (MxLen a) m) (MxWidths n a);
MxIff = λi.λj.If (NEq i j) KOne KZero;
MxEye = λn.MxGrid n n MxIff;
MxZero = λm.λn.MxGrid m n (λi.λj.KZero);
MxVec = λn.λf.MxBuild n N0 f;
MxVZero = λn.MxVec n (λi.KZero);
MxVAdd = λn.λv.λw.MxVec n (λi.KAdd (MxVecAt v i) (MxVecAt w i));
MxVScale = λn.λs.λv.MxVec n (λi.KMul s (MxVecAt v i));
MxAdd = λm.λn.λa.λb.MxGrid m n (λi.λj.KAdd (MxEntry a i j) (MxEntry b i j));
MxScale = λm.λn.λs.λa.MxGrid m n (λi.λj.KMul s (MxEntry a i j));
MxTr = λm.λn.λa.MxGrid n m (λi.λj.MxEntry a j i);
MxSum = Y (λg.λr.λf.r KZero (λi.λt.KAdd (f i) (g t f)));
MxDot = λn.λv.λw.MxSum (MxDown n) (λk.KMul (MxVecAt v k) (MxVecAt w k));
MxActAt = λn.λa.λv.λi.MxDot n (MxRow a i) v;
MxAct = λm.λn.λa.λv.MxVec m (MxActAt n a v);
MxPairSum = λr.λa.λb.λi.λj.MxSum r (λk.KMul (MxEntry a i k) (MxEntry b k j));
MxProduct = λm.λn.λp.λa.λb.MxGrid m p (MxPairSum (MxDown n) a b);
MxHead = λp.BiCoef p N0;
MxRest = λp.p BiNil (λb.λt.t);
MxUnit = λx.MEq (MxHead (KDen x)) QN;
MxProj = λx.F (MxHead (KNum x)) (MxHead (KDen x));
MxResidue = λx.KSt x QRnZero (λq.q);
MxFiniteV = Y (λg.λv.v N0 (λx.λr.If (KFinite x) (g r) N1));
MxFinite = Y (λg.λa.a N0 (λv.λt.If (MxFiniteV v) (g t) N1));
MxResidueV = MxMap MxResidue;
MxStData = MxMap MxResidueV;
MxStVector = λv.If (MxFiniteV v) (PhiSome (MxResidueV v)) PhiNone;
MxSt = λa.If (MxFinite a) (PhiSome (MxStData a)) PhiNone;
MxRegular = λx.λn.ZEq (QNum (BiAt (KDen x) n)) (I Pos N0);
MxHolesV = Y (λg.λn.λv.v N0 (λx.λt.If (MxRegular x n) N1 (g n t)));
MxHoles = Y (λg.λn.λa.a N0 (λv.λb.If (MxHolesV n v) (g n b) N1));
MxRead = λa.λn.If (MxHoles n a) (PhiSome (MxAt a n)) PhiNone;
MxVEq = Y (λg.λn.λx.λy.n N0 (λk.If (KEqv (MxVecAt x k) (MxVecAt y k)) (g k x y) N1));
MxEq = Y (λg.λm.λn.λa.λb.m N0 (λk.If (MxVEq n (MxRow a k) (MxRow b k)) (g k n a b) N1));
MxVTest = Y (λg.λn.λx.λy.n N0 (λk.If (KEqv (MxVecAt x k) (MxVecAt y k)) (g k x y) k));
MxTestI = Y (λg.λm.λn.λa.λb.m N0 (λk.If (MxVEq n (MxRow a k) (MxRow b k)) (g k n a b) k));
MxTestJ = λm.λn.λa.λb.MxVTest n (MxRow a (MxTestI m n a b)) (MxRow b (MxTestI m n a b));
MxVNeg = λn.MxVScale n (KNeg KOne);
MxVSub = λn.λv.λw.MxVAdd n v (MxVNeg n w);
MxNeg = λm.λn.MxScale m n (KNeg KOne);
MxSub = λm.λn.λa.λb.MxAdd m n a (MxNeg m n b);
MxBasis = λn.λj.MxVec n (λi.MxIff i j);
MxTriple = λs.λt.λa.λb.λc.λi.λj.MxSum (MxDown t) (λk.KMul (MxPairSum (MxDown s) a b i k) (MxEntry c k j));
MxAsCol = λn.λv.MxGrid n N1 (λi.λj.MxVecAt v i);
MxHoleRow = Y (λg.λt.λa.a N0 (λv.λb.If (MxHolesV t v) (S (g t b)) N0));
MxHoleV = Y (λg.λt.λv.v N0 (λx.λr.If (MxRegular x t) N0 (S (g t r))));
MxHoleCol = λt.λa.MxHoleV t (MxRow a (MxHoleRow t a));
MxHoleEntry = λt.λa.MxEntry a (MxHoleRow t a) (MxHoleCol t a);
MxInfiniteRow = Y (λg.λa.a N0 (λv.λb.If (MxFiniteV v) (S (g b)) N0));
MxInfiniteV = Y (λg.λv.v N0 (λx.λr.If (KFinite x) (S (g r)) N0));
MxInfiniteCol = λa.MxInfiniteV (MxRow a (MxInfiniteRow a));
MxInfiniteEntry = λa.MxEntry a (MxInfiniteRow a) (MxInfiniteCol a);
MxQAdd = λm.λn.λa.λb.MxGrid m n (λi.λj.QAdd (MxQEntry a i j) (MxQEntry b i j));
MxQScale = λm.λn.λs.λa.MxGrid m n (λi.λj.QMul s (MxQEntry a i j));
MxQTr = λm.λn.λa.MxGrid n m (λi.λj.MxQEntry a j i);
MxQPair = Y (λg.λn.λa.λb.λi.λj.n QRnZero (λk.QAdd (QMul (MxQEntry a i k) (MxQEntry b k j)) (g k a b i j)));
MxQProduct = λm.λn.λp.λa.λb.MxGrid m p (MxQPair n a b);
```

If substitution fails, `MxHoleRow` and `MxHoleCol` return the position of an offending entry. If no standard part exists, `MxInfiniteRow` and `MxInfiniteCol` do the same. The theorems `Mx.hole.undefined` and `Mr.bad.found` confirm that this entry actually lacks the required value. Use the position only after establishing failure. For a matrix that passes the dimension test we can also prove that the returned row and column indices lie within range.

## 34. Determinants and Inverses

### 34.1 Recursive construction of minors

To construct a minor we record the choices of rows, columns, and signs in a tree independent of the field of entries. The same recursion then computes values over $K$ and $\mathbb Q$.

Use an ordered list $R$ of row indices and an ordered list $C$ of column indices. When their lengths agree, write $D_A(R,C)$ for the determinant of the square matrix selected in those orders. For length zero set

$$
D_A([],[])=1
$$

Write $R=(i,R')$ to mean that the first index is $i$ and the remaining list is $R'$. In the list $C=(j_0,\ldots,j_{d-1})$, deleting position $h$ gives the list $C_{\widehat h}$. Define

$$
D_A(R,C)=\sum_{h=0}^{d-1}(-1)^h a_{i j_h}\,D_A(R',C_{\widehat h})
\qquad(d>0)
$$

For one row and one column we multiply the entry by the empty determinant $1$, so we get the entry itself. Write $\det A$ for the value when all rows and columns are selected.

The function `MxPlan` builds a tree representing the determinant expansion. Take one term at a time from the left and subtract the remaining expression. Three terms give $v_0-(v_1-v_2)$. The leaves `MxD0` and `MxD1` represent zero and one. At a node `MxNode i j L R` multiply the entry $a_{ij}$ by the value of the left subtree `L`, then subtract the value of the right subtree `R`. Going left removes one row. Going right leaves one fewer column to try. Going right also stores the columns passed over in reverse order. We restore their original order for the next row. This nested finite recursion completes the expansion.

### 34.2 Column expansion and signs

**Lemma 34.1.** Expansion along the first column gives the same value. Swapping the first two rows reverses the sign, as does swapping the first two columns. A repeated row index or column index gives zero.

**Proof.** Induct on the order. For orders $0,1$ the expansions agree by definition. Expand along the first row and set aside the term that uses the entry in the first column. In the other terms this column is still present, so by induction we can expand along it.

Suppose the first row selects the column at position $j>0$, then the first column selects the row originally at position $i>0$. The sign is $(-1)^j(-1)^{i-1}$. Reversing the order gives $(-1)^i(-1)^{j-1}$, the same sign. The lists of indices left after removing two rows and two columns also agree, so interchanging the sums gives the expansion along the first column. This proves `Mx.minor.column`.

Expand along the first two rows in succession. Pair each term choosing two distinct columns with the term choosing the same two entries after the rows are swapped. Only when the earlier column is removed first does the position of the next column decrease by one. Thus the terms have opposite signs. The same holds for columns. If the first two rows agree, the determinant equals its negative, hence is zero in an ordered field. The theorems `Mx.swap` and `Mx.move` handle signs for a swap and for moving an index. The theorem `Mx.repeat.anywhere` handles cancellation when the first index recurs later in the list. If other indices precede the repeated pair, expand in order up to the pair. Each term still contains the repetition and hence vanishes. □ (Stage 1, `S1.Ch34`. For Stage 2, see `B.Ch34` in Companion Paper II [2].)

For rows, `Mt.repeat` includes this case too.

Interchanging rows and columns turns a row expansion into a column expansion, so $\det A^{\mathsf T}=\det A$. Also, reversing both lists $R,C$ of equal length changes the sign equally often for rows and columns, leaving the value unchanged. The function `MxDet` uses `MxDown` for both. The full determinant therefore agrees with the one obtained later when we enumerate minors in ascending order. See `Mx.minor.reverse` and `Mx.det.transpose`.

**Proposition 34.2.** If $A[k]$ is defined, we can compute the determinant and read the resulting representation at stage $k$. The value is $\det(A[k])$. If all entries are finite, so is the determinant, and we have

$$
\operatorname{st}(\det A)=\det(\operatorname{st} A)
$$

Both conclusions hold for each minor as well.

**Proof.** For the same `MxPlan`, the evaluator `MxEval` works over $K$ and `MxQEval` over $\mathbb Q$. Leaves are zero or one. Each node uses only multiplication and subtraction, so at a stage where the input denominators are nonzero no new zero denominator can arise. For standard parts use Lemma 33.4. Structural induction on the tree gives `Mx.minor.early` and `Mx.st.minor`. In particular, we have yet to require that substitution take place at a “sufficiently late” stage. □ (Stage 1, `S1.Ch34`. For Stage 2, see `B.Ch34` in Companion Paper II [2].)

### 34.3 Determinant of a product

**Theorem 34.3.** For square matrices of order $n$ we have $\det I_n=1$ and

$$
\det(AB)=\det A\cdot\det B
$$



**Proof.** In the identity matrix, repeatedly selecting the sole $1$ in the first row leads to the empty determinant. For the product, use the fact that in $AB$ the row of index $i$ is a sum of rows of $B$ with coefficients $a_{ij}$.

Choose any row and expand along it. This expresses the determinant as a linear combination of the entries in that row. Restoring the sign from moving the chosen row to the front gives linearity in any row. Now expand the rows of $AB$ in order. If the indices of the rows chosen from $B$ are $j_0,\ldots,j_{n-1}$, the corresponding summand is

$$
a_{0j_0}a_{1j_1}\cdots a_{n-1,j_{n-1}}\,
D_B\bigl((j_0,\ldots,j_{n-1}),(0,\ldots,n-1)\bigr)
$$

If any chosen index repeats, the term vanishes by Lemma 34.1.


In general, keep the unused indices in their original order after the row indices already chosen. Choosing the index at position $h$ in this unused part takes $h$ swaps to move it to the front of that part. The resulting sign agrees with the sign in the expansion of $A$ when we choose position $h$ among the remaining columns, namely $(-1)^h$. Induction on the number of remaining rows shows that factoring out the common $\det B$ leaves $\det A$. □ (Stage 1, `S1.Ch34`. For Stage 2, see `B.Ch34` in Companion Paper II [2].)

In the formal proof `MxBlend` enumerates the row choices. The theorem `Mt.product` identifies this sum with $\det(AB)$. The theorems `Mt.repeat.by` and `Mt.expand` show that eliminating repetitions and collecting terms gives $\det A\cdot\det B$. The theorem `Mx.det.product` links the two results.

### 34.4 Cofactors and the inverse

Delete row $i$ and column $j$ and multiply the resulting determinant by $(-1)^{i+j}$ to obtain the cofactor $C_{ij}$. Denote the transpose of the cofactor matrix by $\operatorname{adj} A$. Thus $(\operatorname{adj} A)_{ji}=C_{ij}$.

Since `MxDet` uses descending order for both rows and columns, the numbers of indices preceding $i,j$ are $n-1-i$ and $n-1-j$, respectively. Their sum has the same parity as $i+j$, so `MxPaint` also gives the sign $(-1)^{i+j}$. Reversing both remaining lists leaves the minor unchanged.

**Theorem 34.4.** A square matrix $A$ has an inverse if and only if $\det A\ne0$. The inverse is unique and is given by

$$
A^{-1}=\frac{1}{\det A}\operatorname{adj} A
$$



**Proof.** Consider $\sum_j a_{hj}C_{ij}$. If $h=i$, this is the expansion along row $i$ and its value is $\det A$. If $h\ne i$, we have the expansion of the matrix obtained by replacing row $i$ with row $h$. The cofactors formed by deleting row $i$ remain unchanged. Since two rows agree, the sum is zero. The same argument works for columns. Hence

$$
A\operatorname{adj} A=(\det A)I_n
=\operatorname{adj} A\,A.
$$

All equations so far hold even if $\det A=0$. If the determinant is nonzero, we now divide both sides by $\det A$ for the first time. Conversely, if either $AB=I_n$ or $BA=I_n$ holds, then Theorem 34.3 gives $\det A\cdot\det B=1$. Finally, if $BA=I_n,\ AC=I_n$, then $B=B(AC)=(BA)C=C$. □ (Stage 1, `S1.Ch34`. For Stage 2, see `B.Ch34` in Companion Paper II [2].)

The theorem `Mx.adj.identity` switches between rows and columns to compute the two products. The theorems `Mm.inv.left` and `Mm.inv.right` give the left and right inverse equations, `Mm.left.nz` and `Mm.right.nz` give the reverse implications, and `Mm.inv.unique` gives uniqueness.

### 34.5 Solving equations

**Proposition 34.5.** Suppose $A$ is a square matrix of order $n$ with nonzero determinant. For every vector $b$ of length $n$, the system $Ax=b$ has the unique solution $x=A^{-1}b$.

**Proof.** We have $A(A^{-1}b)=(AA^{-1})b=b$. Conversely, if $Ax=b$, then $x=(A^{-1}A)x=A^{-1}b$. □ (Stage 1, `S1.Ch34`. For Stage 2, see `B.Ch34` in Companion Paper II [2].)

The proofs `Mx.solve` and `Mx.solve.unique` use Theorem 33.3 to reassociate the products.

For example, $A=\left(\begin{smallmatrix}1&1\\1&1+\eta\end{smallmatrix}\right)$ has determinant $\eta$. The bottom right entry of the inverse, $1/\eta$, is infinite. For the right-hand side $b=(0,\eta)^{\mathsf T}$, the solution $A^{-1}b=(-1,1)^{\mathsf T}$ has finite entries.

The function `MxInverse` checks dimensions and returns the inverse wrapped in `PhiSome` only if the determinant is nonzero. The function `MxSolve` also checks the length of the right-hand side at the outset. When the dimensions and length match and the determinant is nonzero, `Mx.solve.ok` guarantees that we get a solution, and `Mx.solve` and `Mx.solve.unique` guarantee correctness and uniqueness. For a singular matrix, `PhiNone` means that this procedure using the inverse could not return a solution. For example, with the zero matrix, $Ax=0$ has solutions.

### 34.6 Stage 1 definitions for Section 34 (`S1.Ch34`)

The terms `MxByRow` and `MxByCol` select expansion by rows or by columns. The function `MxOmit` removes the specified index. The function `MxPaint` reverses the sign once for each entry in the supplied list. The internal expression `MxInvData` is used after the dimension and nonzero checks.

```text
use S1.Ch33;
MxD0 = λz.λu.λb.z;
MxD1 = λz.λu.λb.u;
MxNode = λi.λj.λe.λd.λz.λu.λb.b i j e d;
MxPlan = Y (λg.λr.λp.λc.r (c MxD1 (λj.λs.MxD0)) (λi.λt.c MxD0 (λj.λs.MxNode i j (g t MxNil (MxRevTo p s)) (g r (MxCons j p) s))));
MxEval = Y (λg.λa.λe.e KZero KOne (λi.λj.λv.λw.KSub (KMul (MxEntry a i j) (g a v)) (g a w)));
MxQEval = Y (λg.λa.λe.e QRnZero QRnOne (λi.λj.λv.λw.QSub (QMul (MxQEntry a i j) (g a v)) (g a w)));
MxLap = λa.λi.λr.λp.λc.MxEval a (MxPlan (MxCons i r) p c);
MxMinor = λa.λr.λc.MxEval a (MxPlan r MxNil c);
MxQMinor = λa.λr.λc.MxQEval a (MxPlan r MxNil c);
MxDet = λn.λa.MxMinor a (MxDown n) (MxDown n);
MxQDet = λn.λa.MxQMinor a (MxDown n) (MxDown n);
MxLast = Y (λg.λp.λx.p (MxCons x MxNil) (λi.λs.MxCons i (g s x)));
MxColLap = Y (λg.λa.λj.λc.λp.λr.r KZero (λi.λt.KSub (KMul (MxEntry a i j) (MxMinor a (MxRevTo p t) c)) (g a j c (MxCons i p) t)));
MxDouble = Y (λg.λa.λi.λj.λp.λr.λq.λc.c KZero (λv.λs.KSub (KMul (MxEntry a i v) (MxColLap a j (MxRevTo q s) p r)) (g a i j p r (MxCons v q) s)));
MxByRow = λx.λy.x;
MxByCol = λx.λy.y;
MxTurn = λd.λx.λy.d y x;
MxCell = λd.λa.λi.λj.d (MxEntry a i j) (MxEntry a j i);
MxView = λd.λa.λr.λc.d (MxMinor a r c) (MxMinor a c r);
MxWalk = λd.λa.λi.λr.λp.λc.d (MxLap a i r p c) (MxColLap a i r p c);
MxAcross = λd.λa.λj.λc.λp.λr.MxWalk (MxTurn d) a j c p r;
MxTail = λd.λa.λj.λc.λx.λy.λp.λr.MxAcross d a j c (MxLast (MxLast p y) x) r;
MxFirst = λd.λa.λj.λc.λx.λy.λr.KMul (MxCell d a x j) (MxView d a (MxCons y r) c);
MxCat = Y (λg.λp.λs.p s (λi.λr.MxCons i (g r s)));
MxPaint = Y (λg.λp.λx.p x (λi.λr.KNeg (g r x)));
MxMem = Y (λg.λi.λr.r N1 (λx.λt.If (NEq i x) N0 (g i t)));
MxFind = Y (λg.λi.λr.λp.r p (λx.λt.If (NEq i x) p (g i t (MxCons x p))));
MxPost = Y (λg.λi.λr.r MxNil (λx.λt.If (NEq i x) t (g i t)));
MxErase = Y (λg.λi.λr.r MxNil (λx.λt.If (NEq i x) t (MxCons x (g i t))));
MxBefore = λn.λi.MxFind i (MxDown n) MxNil;
MxOmit = λn.λi.MxErase i (MxDown n);
MxSigned = λd.λa.λn.λr.λk.MxPaint (MxBefore n k) (MxView d a r (MxOmit n k));
MxTerms = λd.λa.λn.λj.λr.λt.MxSum (MxDown t) (λk.KMul (MxCell d a j k) (MxSigned d a n r k));
MxCof = λd.λa.λn.λi.λk.MxPaint (MxBefore n i) (MxSigned d a n (MxOmit n i) k);
MxAdjEntry = λn.λa.λi.λj.MxCof MxByRow a n j i;
MxAdj = λn.λa.MxGrid n n (MxAdjEntry n a);
MxBidir = λd.λa.λb.λj.λi.λt.d (MxPairSum (MxDown t) a b j i) (MxPairSum (MxDown t) b a i j);
MxInvData = λn.λa.MxScale n n (KSwap (MxDet n a)) (MxAdj n a);
MxInverse = λn.λa.If (MxShape n n a) (If (KEqv (MxDet n a) KZero) PhiNone (PhiSome (MxInvData n a))) PhiNone;
MxSolve = λn.λa.λv.If (NEq (MxLen v) n) (KBind (MxInverse n a) (λb.PhiSome (MxAct n n b v))) PhiNone;
MxBlendBy = Y (λg.λn.λa.λb.λr.λw.λc.λl.r (MxMinor b w c) (λi.λs.MxSum l (λk.KMul (MxEntry a i k) (g n a b s (MxLast w k) c (MxDown n)))));
MxBlend = λn.λa.λb.λr.λw.λc.MxBlendBy n a b r w c (MxDown n);
MxTakeSum = λn.λa.λb.λi.λr.MxBlendBy n a b (MxCons i r);
MxOpenBy = Y (λg.λn.λa.λb.λx.λr.λw.λp.λc.λl.c KZero (λj.λs.KSub (KMul (MxEntry b x j) (MxBlendBy n a b r w (MxRevTo p s) l)) (g n a b x r w (MxCons j p) s l)));
MxOpen = λn.λa.λb.λx.λr.λw.λp.λc.MxOpenBy n a b x r w p c (MxDown n);
MxOpenSum = λn.λa.λb.λx.λi.λr.MxOpenBy n a b x (MxCons i r);
MxOpenProd = Y (λg.λn.λa.λb.λi.λr.λp.λc.λl.c KZero (λj.λs.KSub (KMul (MxPairSum l a b i j) (MxBlend n a b r MxNil (MxRevTo p s))) (g n a b i r (MxCons j p) s l)));
MxInside = Y (λg.λn.λr.r N0 (λi.λs.NAdd (NLt i n) (g n s)));
MxFused = λn.λa.λb.λr.λp.λc.r (MxMinor b MxNil c) (λi.λs.MxOpenProd n a b i s p c (MxDown n));
MxFlipForm = λa.λr.λp.λc.r (MxMinor a c MxNil) (λi.λt.MxColLap a i t p c);
```

## 35. From Which Stage Do the Ranks Agree?

For a matrix with $m$ rows and $n$ columns, say $A$, fix fraction representations of the entries. We compute the rank over the field and the least stage from which every entry is always defined and the ranks always agree. Entrywise equality preserves rank. The least stage can depend on the fraction representations.

### 35.1 Rank and a minor witnessing it

Choose the list $R$ of row indices from $0,\ldots,m-1$ and the list $C$ of column indices from $0,\ldots,n-1$, each in ascending order without repetitions. Write $|R|$ for the list length. Define the rank by

$$
\operatorname{rank}_K A
=\max\{\,d:\ |R|=|C|=d,\ D_A(R,C)\ne0\,\}
$$

Since the empty minor has value $1$, order $0$ is a candidate even for the zero matrix or when there are no rows or no columns. For rational matrices the same choices define $\operatorname{rank}_{\mathbb Q}$.


**Theorem 35.1 (Computing the rank and a witness).** Given any matrix with $m$ rows and $n$ columns, we can compute its rank $r$ and lists $R,C$ such that $|R|=|C|=r$ and $D_A(R,C)\ne0$. Every nonzero minor has order at most $r$, and $r\le\min(m,n)$.

**Proof.** Read the row indices one at a time in descending order. Branch at each index according to whether we skip it or select it. If selected, prepend it to the list. After the rows, repeat for column indices. Any selection leads to a leaf by answering in order whether each index was chosen. The rules of `MSelect` describe this process.

At a leaf return $0$ if the numbers of rows and columns differ or the minor vanishes. Otherwise return the number of selected rows. At a branch take the larger of the two answers. Induction on the number of steps along a branch shows that no leaf value exceeds the root value. This gives `Mx.rank.bound`. Conversely, starting from the root, go to the child with the larger value, going right on a tie. We reach a leaf with the same value as the root. If that value is $0$, choose the empty lists of rows and columns instead. We can thus always specify a nonzero minor attaining the maximum. The bounds by the numbers of rows and columns follow because we select each index at most once. □ (Stage 1, `S1.Ch35`. For Stage 2, see `B.Ch35` in Companion Paper II [2].)

The function `MxRank` returns the maximum, and `MxChosenRows` and `MxChosenCols` return the two lists. The theorems `Mx.witness.square`, `Mx.witness.nz`, and `Mx.witness.order` show respectively that the lists have equal length, that the chosen minor is nonzero, and that the number of row indices equals the rank. The corresponding theorem for column indices is `Mx.witness.cols.order`.

**Proposition 35.2.** Replacing entries by equivalent representations without changing the dimensions preserves rank. Transposing the matrix also preserves rank. For a square matrix of order $n$ the following three conditions are equivalent.

$$
\operatorname{rank}_K A=n
\quad\Longleftrightarrow\quad \det A\ne0
\quad\Longleftrightarrow\quad A^{-1}\ \text{exists}.
$$

**Proof.** Changing representations preserves equality in the sums, differences, and products defining the determinant. Transposition just interchanges the row and column selections, and the corresponding minors agree. In a square matrix, choosing $n$ indices of each kind selects all rows and columns. The witness in Theorem 35.1 gives both directions of the first equivalence. The remaining equivalence is Theorem 34.4. □ (Stage 1, `S1.Ch34` and `S1.Ch35`. For Stage 2, see `B.Ch34` and `B.Ch35` in Companion Paper II [2].)

### 35.2 Two ways rank can drop

**Proposition 35.3.** The first inequality holds at every stage where $A[k]$ is defined. The second holds when all entries are finite and we can take standard parts.

$$
\begin{aligned}
\operatorname{rank}_{\mathbb Q} A[k]&\le\operatorname{rank}_K A,\\
\operatorname{rank}_{\mathbb Q}(\operatorname{st} A)&\le\operatorname{rank}_K A.
\end{aligned}
$$

**Proof.** A minor that vanishes in the field also vanishes at every stage where all input entries can be read. Indeed, its fraction representation has the zero polynomial as numerator and the denominator does not vanish at that stage. Taking standard parts also sends zero to zero. By Proposition 34.2 a minor can be nonzero at that stage or after taking standard parts only if it was nonzero to begin with. Compare orders for each selection of rows and columns and take maxima. □ (Stage 1, `S1.Ch35`. For Stage 2, see `B.Ch35` in Companion Paper II [2].)

See `Mx.at.rank.le` and `Mx.st.rank`.

Compare these two matrices.

$$
A=\begin{pmatrix}1&1\\1&1+\eta\end{pmatrix},
\qquad
C=\begin{pmatrix}1&1\\\eta&\varepsilon\end{pmatrix}.
$$

The determinant of $A$ is $\eta$. At every stage $10^{-k}$ is positive, so the rank stays at $2$. Taking standard parts lowers it to $1$. The determinant of $C$ is $\varepsilon-\eta$. At stage $0$ both step sizes equal $1$, so the rank drops to $1$. For $k\ge1$ we have $10^k>k+1$, and the rank returns to $2$. Taking the standard part of $C$ gives a zero bottom row and rank $1$.

### 35.3 Two bounds guaranteeing agreement of ranks

For each entry of $A$ fix a representation $P_{ij}/Q_{ij}$. For a polynomial $Q$ write $N(Q)$ for the starting stage given by Theorem 19.6 in Section 19. For a pair of representations $x,y$ write $N(x,y)$ for the comparison threshold of Theorem 19.8. First compute

$$
H(A)=\max\bigl(\{1\}\cup\{N(Q_{ij}):i<m,\ j<n\}\bigr)
$$

From this stage onward we can read every entry. Including $1$ lets us use a single convention for calculations involving the constants zero and one and for empty matrices.

Let $D$ denote the actual representation of a square minor obtained by selecting rows and columns and applying the procedure in Section 34. Let $D_*$ be the one selected in Theorem 35.1. Distinguish the following two numbers.

$$
\begin{aligned}
S(A)&=\max\bigl(\{H(A)\}\cup\{N(D,0):D\ \text{is a square minor}\}\bigr),\\
W(A)&=\max\{H(A),N(D_*,0)\}.
\end{aligned}
$$

**Theorem 35.4.** For $k\ge S(A)$ the signs of all square minors, including zero signs, agree with the determinations in $K$. For agreement of ranks it suffices that $k\ge W(A)$, and $W(A)\le S(A)$.

**Proof.** For $k\ge S(A)$ apply Theorem 19.8 to each $D$, then use Proposition 34.2 to read its value as a minor of the rational matrix. Equality and the two directions of strict inequality correspond to `Mx.minor.eq`, `Mx.minor.lt`, and `Mx.minor.gt`.

For $k\ge W(A)$ at least the value of $D_*$ remains nonzero. Hence $\operatorname{rank}_{\mathbb Q} A[k]\ge r$. Proposition 35.3 already gives the reverse inequality. Since $D_*$ is among the minors considered in $S(A)$, the ordering of the two bounds follows too. □ (Stage 1, `S1.Ch35`. For Stage 2, see `B.Ch35` in Companion Paper II [2].)

In the formal expressions `MxRankStart` computes $S(A)$ and `MxWitnessStart` computes $W(A)$.

### 35.4 The least agreement threshold

**Theorem 35.5 (The least stage of permanent rank agreement).** Let $A$ be a matrix over $K$ with $m$ rows and $n$ columns. From its dimensions and valid fraction representations of its entries we can compute the least natural number $N_*(A)$ satisfying the following condition.

$$
\text{For every }k\ge N_*(A),\quad A[k]\text{ is defined and }\quad
\operatorname{rank}_{\mathbb Q}A[k]=\operatorname{rank}_K A.
$$

Moreover, if $N_*(A)>0$, then at the immediately preceding stage either we can specify an entry whose denominator vanishes, or every entry is defined and the rank is strictly smaller. We always have

$$
0\le N_*(A)\le W(A)\le S(A)
$$



**Proof.** Let $P(k)$ be the test that returns true precisely when $A[k]$ is defined and the ranks agree. First find $r=\operatorname{rank}_K A$ and compute $W(A)$ from Theorem 35.4. For all $k\ge W(A)$ we already know that $P(k)$ is true. To inspect the remaining stages backward, define for each natural number $b$

$$
L(0)=0,\qquad
L(b+1)=
\begin{cases}
L(b) & \text{if }P(b)\text{ is true},\\
b+1 & \text{if }P(b)\text{ is false}.
\end{cases}
$$

The answer is $N_*(A)=L(W(A))$. If $W(A)>0$, start at stage $W(A)-1$ and work backward one stage at a time. At the first failure, return the stage just after it. If there is no failure, return $0$.

We separate correctness of this procedure into two properties.

1. We have $L(b)\le b$, and for every $k$ satisfying $L(b)\le k<b$ the test $P(k)$ returns true.
2. If $L(b)=j+1$, then $P(j)$ is false.

Both hold for $b=0$. If $P(b)$ is true, we can extend the range of success in the induction hypothesis to include $b$. The number returned stays the same, so any failure immediately before it still stands. If $P(b)$ is false, then $L(b+1)=b+1$. The interval to check is empty, and $b$ itself is the preceding failure.

Set $b=W(A)$ and apply Theorem 35.4. The test succeeds at every stage from $N_*(A)$ onward. If $N_*(A)=j+1$, then for every smaller candidate $s$ we have $s\le j$. Thus the same stage $j$ refutes every such candidate. When $N_*(A)=0$ there is no smaller natural number. This proves minimality.

Suppose substitution fails at the preceding stage. The theorem `Mx.first.hole` shows that the entry selected by the procedure in Section 33 has no value at that stage. Using the fact that $A$ has $m$ rows and $n$ columns, `Mx.hole.row.lt` and `Mx.hole.col.lt` show that the position really is within the matrix. If substitution succeeds but the ranks differ, Proposition 35.3 shows that the rank after substitution is strictly lower than the original rank (`Mx.first.drop`). □ (Stage 1, `S1.Ch33` and `S1.Ch35`. For Stage 2, see `B.Ch33` and `B.Ch35` in Companion Paper II [2].)

In the corresponding formulas `MxRankAt` returns a rank with an indication of whether the value exists. The function `MxMatch` defines $P$, `MxScan` defines $L$, and `MxRankFirst` defines $N_*$. The theorems `Mx.scan.valid` and `Mx.scan.sharp` establish the two induction properties, and `Mx.first.stage` and `Mx.first.sharp` give agreement and minimality. The two cases at the preceding stage correspond to `Mx.first.hole` and `Mx.first.drop`.

Among these, the formula for `Mx.first.stage` specifies only `MTable` and omits `MxShape m n a = N0`. The procedure `MxRankAt` first checks whether it can read all entries of the given table. If it can, it ignores extra entries outside the specified range when computing the rank and uses zero for missing entries. Theorem 35.5 starts with a matrix of $m$ rows and $n$ columns, so this reading agrees with the usual one.

### 35.5 An example with three distinct numbers

Consider the upper triangular matrix

$$
T=\begin{pmatrix}1&\varepsilon-\eta\\0&1\end{pmatrix}
$$

The top right entry vanishes at stage $0$. The procedure in Theorem 19.8 returns $4$ for comparison of this entry with zero. Yet the determinant is $1$ from the very start. Examining just the one minor of order two gives $1$ as a bound guaranteeing agreement of ranks. At the remaining stage $0$ the matrix is the identity too, so the least stage is $0$.

$$
S(T)=4,\qquad W(T)=1,\qquad N_*(T)=0.
$$

Here $S(T)=4$ gives no claim of minimality for the stage from which the sign of the top right entry agrees. The entry is already positive from stage $1$ onward. Distinguish the calculation that gives a guarantee from the last exception that actually occurs.

Now compare two representations of a one-by-one matrix.

$$
U=\left[\frac{\varepsilon-\eta}{\varepsilon-\eta}\right],
\qquad V=[1]
$$

Over the field $U=V$, and both have rank $1$. But $U[0]$ is undefined while $V[0]$ is defined. From stage $1$ onward we have $10^k>k+1$, so both give $[1]$. Thus $N_*(U)=1$ and $N_*(V)=0$.

The number $N_*$ therefore belongs to a **matrix with specified representations**. The rank over the field is invariant under replacement by equivalent representations, as Proposition 35.2 states.

### 35.6 When rank drops after initial agreement

**Proposition 35.6.** For any natural number $q$ consider the one-by-one matrix

$$
L_q=\left[\varepsilon-\frac1{q+1}\right]
$$

Its rank over the field is $1$. After substitution, stage $q$ alone gives rank $0$ and every other stage gives rank $1$. Hence $N_*(L_q)=q+1$.

**Proof.** The entry is a nonzero polynomial and is defined at every stage. At stage $k$, bringing the terms to a common denominator gives

$$
\frac{1}{k+1}-\frac{1}{q+1}=\frac{q-k}{(k+1)(q+1)}
$$

which vanishes exactly when $k=q$. The minimality in Theorem 35.5 gives the conclusion. □ (Stage 1, `S1.Ch35`. For Stage 2, see `B.Ch35` in Companion Paper II [2].)

The proofs `Mx.late.at`, `Mx.late.other`, and `Mx.late.first` leave $q$ as a variable.


In this example we can push the last exception arbitrarily far out while keeping the numbers of rows and columns and the degrees of numerator and denominator fixed. Computing a starting stage for each matrix and specifying one starting stage for all matrices of the same dimensions put the quantifiers in different orders.

### 35.7 Stage 1 definitions for Section 35 (`S1.Ch35`)

The function `MxAll` builds a tree that branches on whether to select each row and column index. For a nonzero square minor, `MxSize` and `MxQSize` return its order. Otherwise they return $0$. For a square selection `MxTime` returns the threshold guaranteeing the sign, and otherwise $0$. The function `MxBest` picks a branch attaining the maximum. After computing `MxWitnessStart`, the procedure `MxRankFirst` examines the earlier stages.

```text
use S1.Ch34;
MxTip = λr.λc.λf.λg.f r c;
MxFork = λx.λy.λf.λg.g x y;
MxColumns = Y (λg.λr.λc.λp.c (MxTip r p) (λj.λs.MxFork (g r s p) (g r s (MxCons j p))));
MxChoices = Y (λg.λr.λp.λc.r (MxColumns p c MxNil) (λi.λs.MxFork (g s p c) (g s (MxCons i p) c)));
MxAll = λm.λn.MxChoices (MxDown m) MxNil (MxDown n);
MxMax = Y (λg.λf.λt.t f (λx.λy.NMax (g f x) (g f y)));
MxSize = λa.λr.λc.If (NEq (MxLen r) (MxLen c)) (If (KEqv (MxMinor a r c) KZero) N0 (MxLen r)) N0;
MxQSize = λb.λr.λc.If (NEq (MxLen r) (MxLen c)) (If (QEqv (MxQMinor b r c) QRnZero) N0 (MxLen r)) N0;
MxTime = λa.λr.λc.If (NEq (MxLen r) (MxLen c)) (KStart (MxMinor a r c) KZero) N0;
MxRank = λm.λn.λa.MxMax (MxSize a) (MxAll m n);
MxQRank = λm.λn.λb.MxMax (MxQSize b) (MxAll m n);
MxRankStart = λm.λn.λa.NMax (MxCut a) (MxMax (MxTime a) (MxAll m n));
MxRankAt = λm.λn.λa.λt.KBind (MxRead a t) (λb.PhiSome (MxQRank m n b));
MxBest = Y (λg.λf.λt.t MxTip (λx.λy.If (NLe (MxMax f x) (MxMax f y)) (g f y) (g f x)));
MxRowsOf = λt.t (λr.λc.r) (λx.λy.MxNil);
MxColsOf = λt.t (λr.λc.c) (λx.λy.MxNil);
MxWitness = λm.λn.λa.If (MxRank m n a) (MxTip MxNil MxNil) (MxBest (MxSize a) (MxAll m n));
MxChosenRows = λm.λn.λa.MxRowsOf (MxWitness m n a);
MxChosenCols = λm.λn.λa.MxColsOf (MxWitness m n a);
MxLine = λx.λy.MxCons x (MxCons y MxNil);
MxTwo = λx.λy.λu.λv.MxCons (MxLine x y) (MxCons (MxLine u v) MxNil);
MxNear = λz.MxTwo KOne KOne KOne (KAdd KOne z);
MxSample = MxNear KEta;
MxSingle = λx.MxCons (MxCons x MxNil) MxNil;
MxGap = KSub KEps KEta;
MxPole = MxSingle (KQuot MxGap MxGap);
MxCross = MxTwo KOne KOne KEta KEps;
MxWide = MxCons (MxCons KOne (MxLine KZero KEps)) (MxCons (MxCons KZero (MxLine KOne KEta)) MxNil);
MxOnes = MxTwo QRnOne QRnOne QRnOne QRnOne;
MxWinMinor = λm.λn.λa.MxMinor a (MxChosenRows m n a) (MxChosenCols m n a);
MxWitnessStart = λm.λn.λa.NMax (MxCut a) (KStart (MxWinMinor m n a) KZero);
MxMatch = λm.λn.λa.λt.MxRankAt m n a t N1 (λr.NEq r (MxRank m n a));
MxScan = Y (λg.λm.λn.λa.λb.b N0 (λk.If (MxMatch m n a k) (g m n a k) b));
MxRankFirst = λm.λn.λa.MxScan m n a (MxWitnessStart m n a);
MxLateValue = λk.KSub KEps (KOfQ (QInv (QOfN (S k))));
MxLate = λk.MxSingle (MxLateValue k);
MxOnly = MxCons N0 MxNil;
```

Expanding the full tree of choices gives $2^{m+n}$ leaves. Leaves with different numbers of rows and columns require no determinant calculation. Each determinant we do compute also incurs the cost of cofactor expansion, and substitution introduces denominators of the form $10^k$. Theorem 35.5 shows that a finite computation suffices to find the least agreement threshold for the rank. Reducing the cost for large matrices is a separate task.

## 36. Related Work

We place the constructions in this paper alongside related work and point out where they differ. Citing a work does not import its axioms as internal premises.

- **Inductive syntax trees, λ-calculus, and the Curry–Howard correspondence.** Constructing the natural numbers from a base and successor and building trees from constructors are basic instances of initial algebras and inductive types (*Homotopy Type Theory*, Sections 1.9 and 5.3). For the λ-calculus, de Bruijn indices, and confluence via parallel reduction, see Church (1936, 1941), de Bruijn (1972), Takahashi (1995), Selinger’s lecture notes, and *Programming Language Foundations in Agda* by Wadler and collaborators. For the reading of propositions as types see Howard (1980) and Wadler (2015).
- **Algebraic systems with infinitesimals and analysis.** The field $\mathsf{F}_\varepsilon$ corresponds to the rational function field $\mathbb{Q}(\varepsilon)$ ordered by the first nonzero coefficient in ascending order of degree. Related constructions include the Levi-Civita field (Shamseddine–Berz 2010) and fields of Puiseux series (Basu–Pollack–Roy 2006). Comparisons with nonstandard analysis (Robinson 1966, Hrbacek–Katz 2021), $\Omega$-analysis (Schmieden–Laugwitz 1958), and analysis with nilpotent infinitesimals (Bell 2008) must distinguish the permitted sequences, the equality relation, and the operations. Here $\varphi_t$ handles rational expressions in a single specified step size, and $\varphi_{t,u}$ handles rational expressions in two variables that read $1/(n+1)$ and $10^{-n}$ at the same stage. In both cases finite cross multiplication decides equality.
- **Constructive analysis, computable analysis, and proof-checking kernels.** Convergence with a witness (a modulus) and located cuts have close ties to Bishop’s constructive analysis (1967), weak systems in Simpson’s reverse mathematics (2009), and the formalization of exact reals and calculus in Coq by O’Connor (2008) and Cruz-Filipe (2002). Restricting the trusted kernel of a verifier to a small number of inference rules follows the de Bruijn criterion (Barendregt–Wiedijk 2005) and the LCF and HOL Light tradition (Harrison 2006).

## Appendix A  Theorems and Two-Stage Verification Modules

For the numbered theorems, propositions, lemmas, corollaries, and major constructions in this paper, we list the **Stage 1 module (`S1.ChXX` in the text)**, **Stage 2 module (`B.ChXX` or `B.ChXX.Assm*` in Companion Paper II [2])**, representative theorem identifiers, and kind of verification.

**Key to the kinds of verification**
- **Two stages (no explicit assumptions).** We checked the theorems in Section 2 of Companion Paper II [2] with interpreter v1.9.4.5. None depends on assumptions introduced with `assume`. Read variable types and conditions such as “the denominator is nonzero” as premises of the individual theorems.
- **Two stages (explicit assumptions).** In the conditional modules of Section 3 of Companion Paper II [2], `relparam` specifies relations and `param` specifies terms. We introduce the required laws or starting conditions with `assume`. Check the dependencies of each proof individually.
- **External comparison.** These propositions compare our constructions with classical real analysis ($\mathbb{R}$) or the surreal numbers ($\mathbf{No}$). They supply no premises for the internal constructions.

- **Proof in the text.** Where only part of a theorem has been expressed as input for the verifier, the table distinguishes the verified part from the argument in the text.

### A.1 Theorems, propositions, lemmas, and corollaries by section

| Section | Number and topic | Stage 1 (text) | Stage 2 (Companion Paper II [2]) | Selected theorem names | Verification |
|---|---|---|---|---|---|
| 2.1–2.6 | Formation of natural numbers and logical operations by tests | `S1.Ch02` | `B.Ch02`, `B.Ch02.Assm` | `N.add.in`, `N.mul.in`, `Lw.bot.any` | Core and abstract relations, neither dependent on `assume` |
| 3.6 | Semiring normalization and reflection for `ring` | `S1.Ch03` | `B.Ch03` | `Norm.pol`, `RN.sound`, `RN.same` | Two stages (no explicit assumptions) |
| 4.2 | **Proposition 4.1** Encoding and decoding finite syntax | `S1.Ch04` | `B.Ch04`, `B.Ch04.Assm` | `L.dec.enc`, `ST.dec.enc` | Core for λ-terms. General case uses round trips and type conditions for atoms |
| 4.3 | **Proposition 4.2** Reversible representation with a single constructor | `S1.Ch04` | `B.Ch04` | `U.D.E`, `P.E.D`, `U.rd.str` | Two stages (no explicit assumptions) |
| 5.2 | Church–Rosser theorem (confluence) | — | Assumed in `B.Ch25.Assm1` | — | Cited result (Takahashi 1995) |
| 5.3 | **Proposition 5.1** Arithmetic on encoded numbers | `S1.Ch05` | `B.Ch05` | `P51.add`, `P51.add.eq`, `P51.mul`, `P51.mul.eq` | Sums and products of numerals. Projection traces use a pair of free variables |
| 6.5 | **Proposition 6.1** Testing formation of natural numbers | `S1.Ch06` | `B.Ch06` | `U.NF.N`, `U.NF.sound` | Acceptance and recovery checked. Tree size proves termination |
| 7.2 | **Lemma 7.1** Zero and successor on the left | `S1.Ch02` | `B.Ch02` | `N.add.zero.l`, `N.add.succ.l` | Two stages (no explicit assumptions) |
| 7.2 | **Theorem 7.2** Associativity and commutativity of addition | `S1.Ch02` | `B.Ch02`, `B.Ch07` | `N.add.assoc`, `N.add.comm`, `N.add.interchange` | Two stages (no explicit assumptions) |
| 7.3 | **Lemma 7.3** Absorption by zero and successor law for multiplication on the left | `S1.Ch02` | `B.Ch02` | `N.mul.zero.l`, `N.mul.succ.l` | Two stages (no explicit assumptions) |
| 7.3–7.4 | **Theorem 7.4** Semiring laws, order and cancellation in Section 7.4 | `S1.Ch02`, `S1.Ch07` | `B.Ch02`, `B.Ch03`, `B.Ch05`, `B.Ch07` | `N.mul.assoc`, `N.lt.ne`, `N.add.cancel`, `N.trich` | Two stages (no explicit assumptions) |
| 8.2 | **Lemma 8.1** Equivalent integer differences and their operations | `S1.Ch08` | `B.Ch08` | `Z.D.eq`, `Z.D.eq.inv`, `Z.D.add`, `Z.D.mul` | Two stages (no explicit assumptions) |
| 8.2–8.3 | **Theorem 8.2** Commutative ring and total order of integers | `S1.Ch08` | `B.Ch08` | `Z.add.assoc`, `Z.add.neg.r`, `Z.mul.distr.l`, `Z.lt.trans` | Two stages (no explicit assumptions) |
| 9.1–9.2 | **Theorem 9.1** Unique normalization of rationals and Bézout’s identity | `S1.Ch09` | `B.Ch09` | `N.bez.eq`, `Q.norm.isnf`, `Q.norm.cong`, `Q.norm.idem` | Two stages (no explicit assumptions) |
| 9.3 | **Theorem 9.2** Ordered field of rationals | `S1.Ch09` | `B.Ch09` | `Q.add.assoc`, `Q.mul.inv.r`, `Q.lt.add.r`, `Q.lt.mul.pos` | Two stages (no explicit assumptions) |
| 10.1 | **Proposition 10.1** Finite error guarantee for generation records | `S1.Ch10` | `B.Ch10` | `N.ceil.bound`, `G.contract` | Two stages (no explicit assumptions) |
| 10.2 | **Proposition 10.2** Common subsequences by finite reindexing | `S1.Ch10` | `B.Ch10` | `G.common.core`, `G.common` | Two stages (no explicit assumptions) |
| 10.3 | **Proposition 10.3** Preservation of coefficients by $\varphi$ and recovery of responses | `S1.Ch10` | `B.Ch10` | `Phi.eq`, `Phi.eq.const`, `Phi.eq.coeff`, `Phi.at` | Two stages (no explicit assumptions) |
| 11.2 | **Theorem 11.1** Ordered abelian group $\mathsf{L}$ | `S1.Ch11` | `B.Ch11` | `L.add.assoc`, `L.add.neg.r`, `L.lt.trans`, `L.lt.add.r` | Two stages (no explicit assumptions) |
| 11.3 | Additivity of $\varphi$, half steps, and midpoints | `S1.Ch11` | `B.Ch11` | `Phi.add`, `Phi.ex.rebase`, `Phi.ex.mid` | Two stages (no explicit assumptions) |
| 11.4 | **Proposition 11.2** Failure of multiplicative closure for ratios of linear expressions | `S1.Ch11` | `B.Ch11` | `L.frac.not.closed` | Integer coefficients verified. Rational coefficients treated in the text |
| 12.2 | **Theorem 12.1** Field $\mathsf{F}_\varepsilon$ and its embeddings | `S1.Ch11`, `S1.Ch12` | `B.Ch11`, `B.Ch12` | `F.add.assoc`, `F.mul.inv`, `M.ofL.add` | Two stages (no explicit assumptions) |
| 12.3 | **Theorem 12.2** Uniqueness of reduced normal form with monic denominator | `S1.Ch12` | `B.Ch12` | `M.gcd.bez`, `F.nf.unique`, `F.norm.cong` | Two stages (no explicit assumptions) |
| 12.1–12.3 | Product coefficients, equivalence of fractions, and operations | `S1.Ch12` | `B.Ch12` | `Phi.mul.c2`, `Phi.rat.cong`, `Phi.rat.mul`, `Phi.rat.inv` | Algebra without explicit assumptions. Evaluation at a step size in the text |
| 12.4 | **Theorem 12.3** Ordered field $\mathsf{F}_\varepsilon$ and infinitesimals | `S1.Ch12` | `B.Ch12` | `F.lt.trans`, `F.lt.add.r`, `F.lt.mul.pos`, `F.eps.lt.r` | Ordered field and infinitesimals verified. Order preservation for rational linear expressions also discussed in the text |
| 12.5 | **Theorem 12.4** Finite part $\mathsf{O}_\varepsilon$ and standard part $\operatorname{st}$ as a ring homomorphism | `S1.Ch12`, `S1.Ch17` | `B.Ch12`, `B.Ch17` | `F.st.add`, `F.st.mul`, `FN.fin.inv`, `FN.st.inv` | Both reciprocal identities verified in normal form |
| 12.6 | **Proposition 12.5** No solutions in $\mathsf{F}_\varepsilon$ to $x^2=2$ or $x^2=\varepsilon$ | `S1.Ch12` | `B.Ch12` | `F.no.sqrt2`, `F.no.sqrt.eps` | Two stages (no explicit assumptions) |
| 13.1 | **Theorem 13.1** Conditional minimality of $\mathsf{F}_\varepsilon$ | `S1.Ch13` | `B.Ch13`, `B.Ch13.Assm` | `E.phi.add`, `E.phi.mul`, `E.phi.lt`, `E.psi.phi` | Two stages (explicit assumptions) |
| 13.2 | **Theorem 13.2 and Corollary 13.3** Ordered field extension $\mathsf{T}$ and computation at a fixed type | `S1.Ch13` | `B.Ch13` | `T.mul.inv.r`, `T.sig.sq`, `T.lt.trans`, `T.ex.c64` | Two stages (no explicit assumptions) |
| 14.1 | **Theorem 14.1** Field of generated complex numbers $\mathsf{C}_\varepsilon$ | `S1.Ch14` | `B.Ch14`, `B.Ch14.Assm` | `C.mul.inv.r`, `C.i.sq`, `C.no.order` | Two stages. Field without explicit assumptions, order with explicit assumptions |
| 14.2 | **Theorem 14.2** Noncommutative division ring of generated quaternions $\mathsf{H}_\varepsilon$ and embedding into the center | `S1.Ch14` | `B.Ch14` | `H.mul.assoc`, `H.mul.inv.r`, `H.noncomm`, `H.emb.central` | Two stages (no explicit assumptions) |
| 15.2–15.4 | **Proposition 15.1** Interval-generating labels and interval arithmetic | `S1.Ch15` | `B.Ch15`, `B.Ch15.Assm1..3` | `B2.bis.inv`, `Pi.lab.w`, `Lab.S.w`, `Lab.D.w`, `Lab.M.w`, `Ri.lab.w`, `Rn.lab.w` | Two stages. Explicit assumptions only for general composition, none for concrete examples |
| 16.1 | **Theorem 16.1** General alternating sums and a modulus | `S1.Ch16` | `B.Ch16`, `B.Ch16.Assm1..2` | `Al.I.nl`, `Al.I.nu`, `Al.I.w`, `Al.I.gap` | Two stages (explicit assumptions) |
| 16.2 | **Theorem 16.2** Newton label for $\sqrt{2}$ and agreement with bisection | `S1.Ch15`, `S1.Ch16` | `B.Ch15`, `B.Ch16` | `B2.bis.inv`, `B2.bis.w`, `Nw.s.ok`, `Nw.iv.w`, `Nw.gap` | Two stages (no explicit assumptions) |
| 16.3 | **Theorem 16.3** From a modulus to an interval-generating label | `S1.Ch16` | `B.Ch16`, `B.Ch16.Assm3..4` | `Er.I.w`, `Er.I.nl`, `Er.I.nu`, `Er.gap` | Two stages (explicit assumptions) |
| 17.2 | **Lemma 17.1** Three equivalent conditions for an infinitesimal | `S1.Ch17` | `B.Ch17`, `B.Ch17.Assm1` | `Inf.lt`, `Inf.fin.v`, `Inf.st.v`, `Inf.v`, `Inf.fin`, `Inf.st` | Explicit assumptions only in the direction starting from comparison with all positive rationals |
| 17.2 | **Theorems 17.2, 17.3, Corollary 17.4, Theorems 17.5, 17.6** Difference quotients for polynomials, rational functions, and composites, and the fundamental theorem | `S1.Ch17` | `B.Ch17` | `M.tay`, `M.dq`, `M.vF.st`, `Ep.poly`, `Ep.rat`, `Ep.repr`, `Ep.chain`, `Ep.chain.dom`, `Ep.ftc1`, `Ep.ftc2` | No explicit assumptions. Extension to finite evaluation points in the text |
| 17.3 | **Lemma 17.7, Theorem 17.8, Propositions 17.9–17.10** Left and right $\varepsilon$-derivatives and second-order information | `S1.Ch17` | `B.Ch17`, `B.Ch17.Assm2` | `Pw.loc.l`, `Pw.loc.r`, `Pw.r.jump.v`, `Pw.l.jump.v`, `Pw.r.jump.st`, `Ep.d2`, `Ep.d2.fin`, `Ep.rule.mul` | Explicit values and branches for piecewise functions. General rules without explicit assumptions |
| 17.3 | Linear coefficient of a difference quotient and substitution at each stage | `S1.Ch17` | `B.Ch17` | `Ex17.q2.phi`, `Phi.eval.mul`, `Phi.at.exception` | Two stages (no explicit assumptions) |
| 18.1–18.2 | **Propositions 18.1 and 18.2** Rational and full precision and their link to exact elements | `S1.Ch18` | `B.Ch18`, `B.Ch18.Assm` | `Pr.uniq`, `Pr.no.lim`, `Ep.full`, `Rc.delta`, `Pr18.lo`, `Pr18.hi`, `Pr18.mid`, `Pr18.w`, `Pr18.keps` | Explicit limit conditions. General rational functions treated in the text |
| 19.1–19.3 | **Propositions 19.1, 19.2 and Theorem 19.3** Geometric step sizes and the tripling identity | `S1.Ch19` | `B.Ch19` | `HG.contract`, `HG.phi.at`, `Dc.t193`, `Dc.phi.three`, `Dc.phi.shift` | Two stages (no explicit assumptions) |
| 19.4 | **Theorem 19.4** Arithmetic and embeddings of bivariate fractions | `S1.Ch19` | `B.Ch19` | `K.quot.eqv`, `K.div.zero`, `K.ofF.inj`, `K.ofEta.div` | Two stages (no explicit assumptions) |
| 19.5, 20.4 | **Lemma 19.5** Comparing powers and finding a threshold | `S1.Ch20` | `B.Ch20` | `Rate.cutoff.pos`, `Rate.diagonal` | Natural number inequalities verified in two stages without explicit assumptions |
| 19.5 | **Theorem 19.6** Sign and starting stage | `S1.Ch19` | `B.Ch20` | `Bi.cut.in`, `Bi.stage.sign`, `Bi.stage.nz` | Computed from normalized coefficient lists without explicit assumptions |
| 19.5 | Ordered field laws and two step sizes | `S1.Ch19` | `B.Ch19` | `K.trich`, `K.lt.eqv`, `K.eta.lt.eps.pow` | Two stages (no explicit assumptions) |
| 19.6 | **Proposition 19.7** Equality and order | `S1.Ch19` | `B.Ch20` | `K.record.agree`, `K.record.reflect`, `K.phi.lt` | Agreement in both directions without explicit assumptions |
| 19.6 | **Proposition 19.7** Arithmetic and the inverse map | `S1.Ch19` | `B.Ch20` | `K.record.div`, `K.phi.record`, `K.record.phi` | Includes division by nonzero elements, without explicit assumptions |
| 19.6 | **Theorem 19.8** Common threshold | `S1.Ch19` | `B.Ch20` | `K.stage.left`, `K.stage.right`, `K.stage.compare` | Definedness and three-way comparison without explicit assumptions |
| 19.6 | Individual stages and changes of index | `S1.Ch19` | `B.Ch19` | `K.stage.eqv`, `K.stage.phi`, `K.stage.tagged`, `K.stage.resample` | Two stages (no explicit assumptions) |
| 19.6 | Independence of finiteness and standard part from representatives | `S1.Ch19` | `B.Ch19` | `K.fin.eqv`, `K.st.eqv` | Two stages (no explicit assumptions) |
| 20.1–20.2 | **Propositions 20.1 and 20.2** Self-similarity of the sponge and the dimension cut | `S1.Ch20` | `B.Ch20` | `Mg.p201`, `Md.sep`, `Md.ne.L`, `Md.ne.U`, `Md.gap` | `Mg.p201` treats the factor $1/27$. General cancellation in the text |
| 21.2 | **Proposition 21.1** Embedding $\mathsf{F}_\varepsilon$ in the surreals | — | — | — | External comparison (external use of Theorem 13.1) |
| 22.2–22.3 | **Propositions 22.1, 22.2, 22.3 and 22.5** Rational cut for π, uniqueness, and affine transformations | `S1.Ch15`, `S1.Ch22` | `B.Ch15`, `B.Ch22`, `B.Ch22.Assm1..2` | `Pc.A.rec`, `Pc.B.rec`, `Pc.wlt`, `Pc.sep`, `Pc.loc`, `Pc.u.Lpx`, `Pc.u.Upx`, `Pc.u.Lxp`, `Pc.u.Uxp`, `Af.loc.L`, `Af.loc.U`, `Af.comp` | Two stages. Formation without explicit assumptions, general cuts with explicit assumptions |
| 22.3 | **Proposition 22.4** Identification with the usual $\pi\in\mathbb{R}$ | — | — | — | External comparison |
| 23.3 | **Proposition 23.1** Termination, soundness, and completeness of proof-term checking in propositional logic | `S1.Ch23` | `B.Ch23` | `Pc.F.in`, `Pc.chk.in`, `Pc.snd`, `Pc.cmpl`, `Pc.ex.T1`, `Pc.ex.T10` | Finite syntax verified. See also the text on termination |
| 24.7 | Right cancellation and agreement of left and right inverses from composition identities | — | `B.Ch24.Assm` | `Gp.cancel`, `Ct.inv.eq` | Two stages (explicit assumptions) |
| 25.1–25.3 | **Propositions 25.1, 25.2, 25.3 and 25.4** Category of computation traces, functors, and linearity of $\varphi$ | `S1.Ch25` | `B.Ch24`, `B.Ch25`, `B.Ch25.Assm1..2` | `Hs.assoc`, `Vf.end`, `P252.inv`, `G.resp.shift`, `P253.st.phi`, `P253.no`, `P254.phi`, `Sh.inv.l` | Confluence assumed in 25.1, group laws for abstract translations. No explicit assumptions in concrete results 25.2–25.4 |
| 26.1–26.4 | **Theorems 26.1, 26.2, Corollary 26.3, Propositions 26.4, 26.5** Model independence, binary addition, and trace translation | `S1.Ch26` | `B.Ch26`, `B.Ch26.Assm1..5` | `Rm.add.out`, `Un.uniq`, `Ia.ret`, `Ib.c2`, `Ic.agree`, `Bn.add.ok`, `Bn.cost.cA`, `Tl.p265.acc`, `Tl.p265.val` | Two stages. Register machine and binary arithmetic without explicit assumptions, general results with explicit assumptions |
| 27.2 | Register programs for sign, equality, and translation on all inputs | `S1.Ch27` | `B.Ch27` | `Sg.ok`, `Sm.ok`, `Rq.st`, `Rsh.comm` | Two stages (no explicit assumptions) |
| 28.1–28.7 | Reading formulas, counterexamples, and reconstruction checks | `S1.Ch09`, `S1.Ch12`, `S1.Ch19`, `S1.Ch20`, `S1.Ch33`, `S1.Ch35` | `B.Ch09`, `B.Ch12`, `B.Ch13.Assm`, `B.Ch19`, `B.Ch20`, `B.Ch33`, `B.Ch35` | `K.div.checked`, `K.num.nz.eqv`, `Rate.diagonal`, `Mx.first.sharp`, `Phi.rat.cong`, `E.inv.unique`, `E.zero.in`, `E.add.zero.l`, `Q.mulr.inv.eqv`, `Q.ok.invr`, `Q.ok.mulr`, `F.ok.inv`, `F.mul.inv`, `Ms.same` | Previously given formulas revisited. The abstract example in Section 28.5 uses explicit assumptions |
| 29.3 | Incompleteness of $\mathsf{F}_\varepsilon$ and square roots in $\mathsf T$ | `S1.Ch29` | `B.Ch29`, `B.Ch29.Assm` | `T.no.sq.epsn`, `Cp.lb.next`, `Cp.ub.next`, `Pr.no.lim`, `Nt.rat.at`, `Nt.none` | Explicit hypotheses in each proof on bounds, convergence at full precision, or a common point |
| 32.1 | Linear coefficients and difference quotients of rational functions | `S1.Ch32` | `B.Ch32` | `M.ae.c0`, `M.ae.c1`, `F.dq.st`, `F.ex.dq` | Two stages (no explicit assumptions) |
| 33.1 | **Proposition 33.1** Dimensions and entrywise equality | `S1.Ch33` | `B.Ch33` | `Mm.entry`, `Mm.test.ext`, `Mm.full` | Two stages (no explicit assumptions) |
| 33.2 | Vector addition and scalar multiplication | `S1.Ch33` | `B.Ch33` | `Mv.add.assoc`, `Mv.add.neg`, `Mv.distr`, `Mv.rdistr` | Two stages (no explicit assumptions) |
| 33.2 | **Proposition 33.2** Inner product and standard basis | `S1.Ch33` | `B.Ch33` | `Mv.basis.sum`, `Mv.dot.comm`, `Mv.dot.pos` | Two stages (no explicit assumptions) |
| 33.3 | **Theorem 33.3** Matrix multiplication and action | `S1.Ch33` | `B.Ch33` | `Mm.mul.assoc`, `Mm.eye.l`, `Mm.eye.r`, `Mv.compose` | Two stages (no explicit assumptions) |
| 33.4 | **Lemma 33.4** Standard part of finite elements | `S1.Ch33` | `B.Ch33` | `Mr.exists`, `Mx.st.add`, `Mx.st.sub`, `Mx.st.mul` | Two stages (no explicit assumptions) |
| 33.4 | **Proposition 33.5** Entrywise substitution and standard part | `S1.Ch33` | `B.Ch33` | `Mx.at.product`, `Mx.st.product`, `Mx.st.entry` | Two stages (no explicit assumptions) |
| 33.5 | Locating an undefined entry | `S1.Ch33` | `B.Ch33` | `Mx.hole.undefined`, `Mr.bad.found` | Two stages (no explicit assumptions) |
| 34.2 | **Lemma 34.1** Direction of expansion and signs | `S1.Ch34` | `B.Ch34` | `Mx.minor.column`, `Mx.swap`, `Mx.repeat.anywhere` | Two stages (no explicit assumptions) |
| 34.2 | **Proposition 34.2** Minors, substitution, and standard part | `S1.Ch34` | `B.Ch34` | `Mx.minor.early`, `Mx.st.minor`, `Mx.st.det` | Two stages (no explicit assumptions) |
| 34.3 | **Theorem 34.3** Determinant of a product | `S1.Ch34` | `B.Ch34` | `Mt.expand`, `Mx.det.product`, `Mx.det.eye` | Two stages (no explicit assumptions) |
| 34.4 | **Theorem 34.4** Existence and uniqueness of inverses | `S1.Ch34` | `B.Ch34` | `Mx.adj.identity`, `Mm.inv.unique`, `Mm.left.nz`, `Mm.right.nz` | Two stages (no explicit assumptions) |
| 34.5 | **Proposition 34.5** Solutions of linear systems | `S1.Ch34` | `B.Ch34` | `Mx.solve.ok`, `Mx.solve`, `Mx.solve.unique` | Two stages (no explicit assumptions) |
| 35.1 | **Theorem 35.1** Rank and a nonzero minor | `S1.Ch35` | `B.Ch35` | `Mx.rank.bound`, `Mx.witness.nz`, `Mx.witness.order` | Two stages (no explicit assumptions) |
| 35.1 | **Proposition 35.2** Transposition, full rank, and invertibility | `S1.Ch34`, `S1.Ch35` | `B.Ch34`, `B.Ch35` | `Mm.rank.eq`, `Mx.rank.transpose`, `Mx.rank.det`, `Mx.det.rank`, `Mx.rank.inverse`, `Mx.inv.left`, `Mm.left.nz` | Two stages (no explicit assumptions) |
| 35.2 | **Proposition 35.3** Rank cannot increase | `S1.Ch35` | `B.Ch35` | `Mx.at.rank.le`, `Mx.st.rank` | Two stages (no explicit assumptions) |
| 35.3 | **Theorem 35.4** Bounds for signs and rank | `S1.Ch35` | `B.Ch35` | `Mx.time.bound`, `Mx.rank.stage`, `Mx.win.stage`, `Mx.win.le` | Two stages (no explicit assumptions) |
| 35.4 | **Theorem 35.5** Computing the agreement threshold | `S1.Ch35` | `B.Ch35` | `Mx.rank.first`, `Mx.first.defined`, `Mx.first.stage`, `Mx.first.win` | Two stages (no explicit assumptions) |
| 35.4 | **Theorem 35.5** Minimality and failure at the preceding stage | `S1.Ch35` | `B.Ch35` | `Mx.first.sharp`, `Mx.first.minimal`, `Mx.first.drop`, `Mx.first.hole` | Two stages (no explicit assumptions) |
| 35.5 | Dependence of the least stage on representations | `S1.Ch35` | `B.Ch35` | `Mx.ex.pole.same`, `Mx.ex.pole.first`, `Mx.ex.identity.first` | Two stages (no explicit assumptions) |
| 35.6 | **Proposition 35.6** An arbitrarily late drop in rank | `S1.Ch35` | `B.Ch35` | `Mx.late.at`, `Mx.late.other`, `Mx.late.first` | Two stages (no explicit assumptions) |

### A.2 Module totals

- **Stage 1 modules (all formulas appear in the sections).** 29 modules (`S1.Ch02` through `S1.Ch35`), **1,006 definitions** in all.
- **Stage 2 core modules (Section 2 of Companion Paper II [2]).** 30 modules (`B.Ch02` through `B.Ch35`), **4,526 theorems** in all (none depend on `assume`).
- **Stage 2 conditional modules (Section 3 of Companion Paper II [2]).** 25 modules (`B.Ch02.Assm` through `B.Ch29.Assm`), **410 theorems** in all (62 distinct local definition names, 66 definitions counting occurrences).
- **Total.** Across **84 modules**, Stage 2 verifies **4,936 theorem declarations**.

We count declarations. For example, `Pr.no.lim` occurs in both `B.Ch18.Assm` and `B.Ch29.Assm`, so include the module name when citing it. Of the 410 declarations in conditional modules, the verifier recorded a dependency on `assume` for 398. In the other 12, the parameters and premises appearing in the theorem still apply.

Table A.1 lists a selection of declarations treated in the text. The reconstruction checks accompanying this paper cover all 4,936 declarations. Starting with a theorem and module name, a reader can find a reading of the premises and conclusion, the relevant passage in this paper, and the proof in Companion Paper II [2]. Reconstruction files  https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/paper_en_v1.9.4.5 Extract the archive as in Section 23.1 and open the file ending in `_reconstruction.html` in a browser.

### A.3 Checking computations with $\varphi$

Enter the following in [the companion interpreter](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/interpreter_v1.9.4.5)’s **Input** box and press **Evaluate / Verify**. You can run it without supplying numerical values for $q,b$.

```text
use S1.Ch10;
Phi (G q b) == LinQ b q;
PhiSt (Phi (G q b)) == q;
PhiCoeff (Phi (G q b)) == b;
```

The first equation shows the storage order of the constant term and linear coefficient. The next two read them back and check them against the original inputs. To load the following examples, choose one under **Example** and press **Load example**.

| Question | Names in example | What to check |
|---|---|---|
| Same stage and subsequence | `step.different`, `step.subsequence` | Halving the step size in $2\varepsilon$ gives $\varepsilon$. |
| Degree of the product | `step.square` | The coefficients starting with the constant term are $0,0,1$. |
| Denominator conditions | `quotient.pole`, `quotient.reject` | Distinguish $1/\varepsilon$ from division by zero. |
| Repeating decimals | `nine.triple`, `nine.shift` | Keep the digit count for tripling and record a one-digit shift for multiplication by ten. |
| Matching common ratios | `rate.same`, `rate.mixed` | The operation returns no sum while the ratios differ. |
| Quotient of two step sizes | `mixed.quotient`, `mixed.zero` | Compare $\varepsilon-\eta$ with $\eta-\eta$. |
| Value at one stage | `scale.hole`, `scale.value` | Compare stage $0$, where the denominator vanishes, with the quotient $5/2$ at stage $1$. |
| From ratios to powers | `scale.ten`, `scale.hundred` | Common ratios $1/10$ and $1/100$ correspond to $\eta$ and $\eta^2$. |
| Bound from coefficients | `time.bound`, `time.early` | Compare the response at stage $0$ with the guarantee from stage $4$ onward. |
| Inner product and inverse | `vec.dot`, `inv.solve` | Check $2\varepsilon\eta$ and the solution $(-1,1)$. |
| Rank and standard part | `rk.value`, `rk.st` | A matrix of rank $2$ at every stage has standard part of rank $1$. |
| Three thresholds | `rk.signs`, `rk.witness`, `rk.minimum` | The upper triangular matrix in Section 35.5 gives $4,1,0$. |
| Minimality | `rank.after`, `rank.sharp`, `rank.delay` | Check agreement from the least stage onward and failure immediately before it. |

In the tests in this table `N0` means true and `N1` means false. In expressions returning ranks or stage numbers these represent the natural numbers $0$ and $1$. The value `PhiNone` means that the operation yielded no result on that input.

## Appendix B  Notation and Terminology

Section B.1 lists the main symbols, their meanings, and where to find them. Section B.2 is a glossary in alphabetical order, with Greek letters indexed by name.

### B.1 Symbols

| Symbol | Meaning | Sections |
|---|---|---|
| `f()`, `f(t)`, `f(st)` | Base, one step of construction, and pair (the three basic forms of fully expanded form U) | 1, 4 |
| $n,\;k,\;p$ | Iteration count in generation, integer coefficient of $\varepsilon$, and requested precision of an interval-generating label | 1, 10, 15 |
| $\forall,\;\exists,\;\land,\;\lor,\;\Rightarrow,\;\neg$ | Logical shorthand using equations, computation, and induction (syntax of propositions in Section 23) | 2, 23, 24 |
| $\Gamma \vdash t = u$ | From the set of premises $\Gamma$ we can derive the equation $t=u$ | 6, 24 |
| $N(n)$, `N0`, `S` | Unary syntax for the natural number $n$, and the Stage 1 base and successor constructors | 2, 4, 7 |
| $\operatorname{enc}_T,\;\operatorname{dec}_T$ | Encoding and decoding finite syntax trees at a specified type $T$ (Proposition 4.1) | 4 |
| $E,\;D$ (`PE`, `UD`) | Reversible conversion between intermediate notation P and fully expanded form U (Proposition 4.2) | 4 |
| $\lambda x.\,M$, $\equiv_\alpha$, $\to_\beta$, $=_{\delta\beta}$ | λ-abstraction, α-equivalence, β-reduction, and δβ computational equivalence | 5, 6, 23 |
| `lhs == rhs;` | Stage 1 test for computational equality (leftmost-outermost reduction of both sides and comparison of normal forms) | 23, 24 |
| `use S1.ChXX, B.ChYY;` | Macro loading Stage 1 definitions and verified Stage 2 modules | 23, 24, Companion Paper II [2] |
| $\mathsf{N},\;\mathsf{Z},\;\mathsf{Q}$ | Semiring of natural numbers, commutative ring of integers, and ordered field of rationals | 6–9 |
| $b \mathbin{\dot{-}} a$ (`NSub`) | Truncated subtraction of natural numbers $\max(b-a, 0)$ | 2, 7 |
| $I(s,m)$, $\zeta(s,m)$, $D(a,b)$ | Sign and magnitude of an integer, normalization of zero (`ZZeta`), and a difference of natural numbers (`ZD`) | 8 |
| $Q(a,b)$, $\operatorname{QNorm}$ | Numerator and denominator of a rational number, and normalization to lowest terms with positive denominator | 9 |
| $G(q,b)$, $Q_{q,b}(n)$ | Basic generation record approaching a rational $q$ and its response at stage $n$, namely $q + b/(n+1)$ | 10 |
| $\varphi_t$, $\lim$ | Map replacing the step size $t_n$ by $\varepsilon_t$, and the ordinary limit | 10, 12, 19, 25 |
| $\varepsilon$ | Positive infinitesimal corresponding to $1/(n+1)$, represented in $\mathsf{L}$ by $E(1,0)$ | 10–12 |
| $\mathsf F_{\varepsilon,\eta}$ | Ordered field of rational expressions in $\varepsilon,\eta$, with fraction constructor `KPair` and equality test `KEqv` | 19 |
| $t_n,u_n$, $\varphi_{t,u}$ | Step sizes $1/(n+1)$ and $10^{-n}$ read at the same $n$, and the map taking their rational expressions into one field | 19 |
| `KStage`, `KSt` | Value at a specified stage and standard part of a finite element | 19, 28 |
| `BiCut`, `KStart` | Thresholds guaranteeing the sign of a polynomial and the comparison of two fractions, respectively | 19, 20 |
| `KStageCmp` | Comparison at stage $n$. Inside `PhiSome`, the codes $0,1,2$ mean equal, less, greater, respectively. Undefined gives `PhiNone` | 19, 24 |
| `KRecord`, `KPhiTU` | Forming a generation record from a representation and extracting the representation from the record | 19 |
| `KAfter` | A stage at or beyond a given stage guaranteeing the comparison of records | 19, 24 |
| $K=\mathsf F_{\varepsilon,\eta}$ | Scalar field in Sections 33–35. Compare rational expressions in two step sizes by cross multiplication | 19, 33 |
| `MxShape`, `MxEq` | Row and column count check, and entrywise equality in the specified range | 33 |
| `MxDot`, `MxAct`, `MxProduct` | Inner product, matrix action, and matrix multiplication | 33 |
| $A[k]$, `MxRead` | Rational matrix obtained by reading all entries at stage $k$, undefined if any denominator vanishes | 33, 35 |
| $\operatorname{st} A$, `MxSt` | Entrywise standard part when all entries are finite | 33 |
| $D_A(R,C)$, `MxMinor` | Minor specified by a list $R$ of row indices and a list $C$ of column indices | 34 |
| `MxDet`, `MxAdj`, `MxInverse` | Determinant, transpose of the cofactor matrix, and inverse with validity checks | 34 |
| `MxSolve` | Solver for a system with an invertible square matrix | 34 |
| `MxRank`, `MxQRank`, `MxRankAt` | Rank over $K$, rank of a rational matrix, and response at a given stage | 35 |
| $S(A)$, `MxRankStart` | Stage guaranteeing substitution in all entries and the signs of all square minors | 35 |
| $W(A)$, `MxWitnessStart` | Stage guaranteeing rank via one nonzero minor of maximum order | 35 |
| $N_*(A)$, `MxRankFirst` | Earliest stage from which substitution is always defined and ranks always agree, for fixed fraction representations | 35 |
| $\mathsf{L}_{\mathsf Q}$, $q+b\varepsilon$ | Linear expression given by the rational pair $b,q$ encoded as `LinQ b q`. Value of `Phi (G q b)` | 10, 11 |
| $\mathsf{L}$, $a+k\varepsilon$ | Subgroup with integer linear coefficient. Convert `E k a` to rational coefficients using `POfL` | 10, 11 |
| `PRebase`, `PScale` | Scaling only the step size and scaling the whole expression | 11, 25 |
| `PhiRat`, `PhiRatAt` | Normalization of a valid fraction representation and substitution of a specified step value | 12, 17 |
| $\mathsf{M}$, $\mathsf{F}_\varepsilon$, $\mathsf{FN}$ | Integral domain of M-polynomials, ordered field of finite rational expressions, and reduced normal form with monic denominator. The formalization requires `FN` to satisfy `FNNf` | 12, 13 |
| $\nu(P)$, $c_0(P)$, $v(x)$ | Least degree with nonzero coefficient in a nonzero polynomial, first nonzero coefficient, and valuation $\nu(P)-\nu(Q)$ of a nonzero rational expression | 12 |
| $\mathsf{O}_\varepsilon$, $\operatorname{st}$ | Finite part of $\mathsf{F}_\varepsilon$ ($x=0$ or $v(x)\ge 0$) and standard part ring homomorphism $\mathsf{O}_\varepsilon\to\mathsf{Q}$ | 12, 17 |
| $\mathsf{T}$, $\sigma$ | Adjoining an element satisfying $\sigma^2=2,\;\sigma>0$, represented by $(0,1)$, gives the ordered field extension $\mathsf{F}_\varepsilon(\sigma)$ | 13 |
| $\mathsf{C}_\varepsilon$, $\mathsf{H}_\varepsilon$, $\overline{x}$ | Field of generated complex numbers, noncommutative division ring of generated quaternions, and conjugation | 14 |
| $I(p)=[L_p,U_p]$ | Interval-generating label returning nested rational intervals at requested precision $p$ with width at most $2^{-p}$ | 15, 16 |
| $DP$, $\int_a^b P$, $Df(a)$ | Formal derivative and definite integral of a polynomial, and derivative of a rational function as the standard part of an infinitesimal difference quotient | 17 |
| $D_\varepsilon^+ f(a)$, $D_\varepsilon^- f(a)$ | With step size fixed at $\varepsilon$, the right $\varepsilon$-derivative and left $\varepsilon$-derivative | 17 |
| $\operatorname{val}$, $H(q,b,r)$ | Rational evaluation of a repeating record and geometric generation record returning $q+b r^n$ | 19 |
| $\varepsilon_r$, $\eta$ | For common ratio $r$, the symbol for step size $r^n$, with $\eta=\varepsilon_{1/10}$ | 19, 20 |
| $d_{\mathrm{cut}}$, $\mathsf{Cut}_{\mathsf{Q}}$, $\pi_{\mathrm{cut}}$ | Dimension cut for the Menger sponge, type of rational cut descriptions, and rational cut for π | 20, 22 |
| $G\oplus G'$ | Stagewise sum of generation records $G(q+r, b+c)$ | 11, 25 |
| `Bz`, `B0`, `B1`, $\operatorname{addB}$ | Binary constructors and binary addition with carry (Proposition 26.4) | 26 |

### B.2 Glossary

- **Agreement threshold.** For fixed fraction representations of the entries of a matrix, a stage from which substitution is always defined and the resulting rank always agrees with the rank over the field. If the least such stage is positive, at the preceding stage substitution fails or the rank drops (Theorem 35.5).
- **Alpha-equivalence (α).** Agreement up to renaming bound variables while preserving binding. With de Bruijn indices this becomes syntactic identity (Section 5).
- **Beta-reduction (β).** A single computation step replacing a function application $(\lambda x.\,M)\,N$ with the substitution result $M[x:=N]$ (Section 5).
- **Category and functor.** A category has objects, arrows, identities, and composition. A functor maps objects and arrows while preserving this structure (Section 25).
- **Computation trace.** A finite sequence recording the position, rule, and resulting state of each transition. A separate checker replays it independently of the evaluator (Sections 23 and 25).
- **Computing according to the rules.** For each input we can give a normally terminating computation, all such computations on the input have the same decoded value, and the resulting value function satisfies the specified recursion equations (Theorem 26.2).
- **Conditional module (`.Assm`).** A module in Section 3 of Companion Paper II [2] specifying abstract terms or relations and, when needed, introducing laws or conditions with `assume`. The assumptions used vary by proof (Sections 24 and 28 and Appendix A).
- **Curry–Howard correspondence.** Propositions are read as types and proofs as programs (λ-terms) of those types (Section 23).
- **de Bruijn index.** A bound variable is represented by the number of intervening $\lambda$ binders between its occurrence and its binding $\lambda$ (Sections 5 and 23).
- **Decidable property.** A property for which a procedure decides truth or falsity on every input in finitely many steps and for which we can prove the procedure correct (Section 2).
- **Delta rule (δ).** Stage 1 rule unfolding a named definition `Name` to the λ-term on its right-hand side (Section 23).
- **Evidence of separation from zero.** Finite evidence that at some stage an interval-generating label gives an interval separated from $0$ by at least a positive rational $d>0$. Used to construct a reciprocal label (Section 15).
- **f-generative system.** The foundation developed here constructs numbers and operations with finite trees using a single constructor `f`, explicit types, recursion, and two-stage machine verification (Section 1).
- **Finite part $\mathsf{O}_\varepsilon$.** The subring consisting of $0$ and the elements with valuation $v(x)\ge 0$ in $\mathsf{F}_\varepsilon$ (Section 12).
- **Finite rational expressions $\mathsf{F}_\varepsilon$.** The ordered field of ratios $P(\varepsilon)/Q(\varepsilon)$ of M-polynomials with $Q\ne 0$ (Section 12).
- **Formulation.** Turning a mathematical statement in words and symbols into precise definitions, premises, and equations that a machine verifier can check (Sections 24 and 28).
- **Full precision and rational precision.** Full precision allows every positive element of the ordered field as an error tolerance, including infinitesimals. Rational precision allows only positive rationals (Section 18).
- **Fully expanded form U.** A notation writing even pairs as `f(st)` and using only `f` and parentheses. The string uniquely determines the tree (Section 4 and Companion Paper I [1]).
- **Generation record.** A rule and finite data for computing a response at each stage. The record $G(q,b)$ stores a rational target and a coefficient. The record $r_{P,Q}$ stores a numerator and denominator read at two step sizes and returns no value at a stage where the denominator vanishes (Sections 10 and 19).
- **Interval-generating label.** A finite procedure that, on a request for precision $p$, returns a closed rational interval of width at most $2^{-p}$, with intervals nested as precision increases (Section 15).
- **Kernel rules.** The ten rules are `refl`, `sym`, `trans`, `app`, `lam`, `rewrite` (rewriting arguments of a relation), `assume`, `use`, `gen`, and `induct` (Sections 6 and 24).
- **LCF kernel.** The only part of the Stage 2 verifier that can create a `Theorem` object. It admits just ten primitive rules (Sections 6 and 24).
- **Map $\varphi_t$.** Sends a rational expression $R(t_n)$ in the specified step size to $R(\varepsilon_t)$. For linear expressions in $1/(n+1)$ we use `Phi`, and for geometric linear expressions carrying a common ratio we use `HPhi`. The map preserves addition and multiplication of rational expressions in the same step size. The product of two linear expressions can be quadratic (Sections 10–12, 19, and 25).
- **Map $\varphi_{t,u}$.** Reads two step sizes at the same stage. Examining degrees in $\eta$ first, then in $\varepsilon$, determines the eventual order (Sections 19.5 and 19.6).
- **Modulus of error.** A function computing, for target error $2^{-h}$, the required term index $\mu(h)$ (Section 16).
- **M-polynomial.** A polynomial of finite degree with rational coefficients, listed in ascending order of degree with trailing zeros removed. The empty list represents the zero polynomial (Section 12).
- **Normal form.** (1) In the λ-calculus, a term with no further reducible part (Section 5). (2) For a numerical type, the unique canonical representative chosen from a semantic equivalence class (`ZNm`, `QNorm`, `FNorm`) (Sections 3, 8, 9, and 12).
- **Ordered field with two infinitesimals $\mathsf F_{\varepsilon,\eta}$.** The field of fractions of polynomials with coefficients in $\mathbb Q[\varepsilon]$ and variable $\eta$. The element $\eta$ is smaller than every positive element of $\mathsf F_\varepsilon$ (Section 19).
- **Proof by reflection (`by ring`).** Normalize trees representing semiring or ring expressions by Stage 1 functions such as `Norm`. Using a theorem that normalization preserves values, reduce a polynomial identity to a comparison of normal forms (Sections 3, 9, 12, and 24).
- **Rank.** Maximum order of a nonzero minor. The empty minor has value $1$. We can extract rows and columns attaining the maximum along with the maximum itself (Section 35).
- **Rational cut description $\mathsf{Cut}_{\mathsf{Q}}$.** A pair of lower and upper predicate rules satisfying nonemptiness, order compatibility, downward and upward closure, roundedness, and locatedness (Sections 20 and 22).
- **Reconstruction check.** Read the premises and conclusion of a formal theorem in light of the definitions, then compare the result with what the prose says. Look for an example that distinguishes the two readings (Section 28.7).
- **Response consistency.** The intervals returned by two interval-generating labels intersect for every choice of their respective precisions (Section 15).
- **Scott encoding.** A λ-calculus data representation in which each constructor selects a branch. We use it throughout the Stage 1 definitions because it allows predecessor extraction in a constant number of steps (Sections 2 and 5).
- **Standard part $\operatorname{st}$.** Maps a finite element to the unique rational number from which it differs by an infinitesimal, possibly zero. For $\mathsf F_\varepsilon$ see Section 12 and for $\mathsf F_{\varepsilon,\eta}$ see Section 19.6.
- **Structural induction.** Induction on finite trees built by constructor rules (Sections 2, 3, and 24).
- **Two-stage verification.** The unified scheme used in this paper. Stage 1 checks computational equations by leftmost-outermost reduction using the pure λ-definitions in the text. Stage 2 uses components imported with `use` and ten kernel rules to verify theorems, including inductive proofs, in Companion Paper II [2] (Sections 1, 23, and 24).
- **Witness.** For the assertion “there exists a $y$ such that $P(y)$,” a concrete value satisfying $P$ serves as the required $y$. A function computing this value from the input is a witness function (Sections 2 and 24).

## Acknowledgments and public materials

I thank Professor Fujio Maruyama for reading an early version of the work underlying this paper in 2025 and offering valuable comments.

I used Codex, Claude, and Gemini to organize the definitions, formulate statements, and verify proofs. I take responsibility for the definitions, propositions, proofs, and explanations in this paper.

Companion Paper I [1] contains single-symbol specimens and Companion Paper II [2] the Stage 2 formal proofs. The accompanying materials include the verifier, standard library, and bilingual English and Japanese reference guide. Yuta Kimura holds the copyright in the code, released under the MIT License.

- Repository  https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/ See [paper_en_v1.9.4.5](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/paper_en_v1.9.4.5) for the three papers and reconstruction checks, and [interpreter_v1.9.4.5](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/interpreter_v1.9.4.5) for the verifier and standard library. See also the [independent verifier and its results](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/independent_verification_v1.9.4.5_ocaml).

## References

[1] Yuta Kimura, *Single-Symbol Structural Specimens in the f-Generative System: Tracing Numbers, Operations, Propositions, and Proofs Solely with f* (Companion Paper I, `A_New_Foundation_of_Mathematics_f_en_v1.9.4.5`), 2026.

[2] Yuta Kimura, *Two-Stage Mechanically Verified Proofs in the f-Generative System: Complete Formal Proof Scripts for 55 Modules and 4,936 Theorems via an LCF Inference Kernel* (Companion Paper II, `A_New_Foundation_of_Mathematics_proofs_en_v1.9.4.5`), 2026.

[3] Alonzo Church, *An Unsolvable Problem of Elementary Number Theory*, American Journal of Mathematics 58 (1936), 345–363.

[4] Alonzo Church, *The Calculi of Lambda-Conversion*, Annals of Mathematics Studies 6, Princeton University Press, 1941.

[5] Nicolaas G. de Bruijn, *Lambda Calculus Notation with Nameless Dummies, a Tool for Automatic Formula Manipulation, with Application to the Church-Rosser Theorem*, Indagationes Mathematicae 34 (1972), 381–392.

[6] Masako Takahashi, *Parallel Reductions in $\lambda$-Calculus*, Information and Computation 118 (1995), 120–127.

[7] Peter Selinger, *Lecture Notes on the Lambda Calculus*, Department of Mathematics and Statistics, Dalhousie University. https://arxiv.org/abs/0804.3434

[8] William A. Howard, *The formulae-as-types notion of construction*, in J. P. Seldin and J. R. Hindley (eds.), *To H. B. Curry: Essays on Combinatory Logic, Lambda Calculus and Formalism*, Academic Press, 1980, pp. 479–490.

[9] Philip Wadler, *Propositions as Types*, Communications of the ACM 58 (2015), 75–84.

[10] Philip Wadler, Wen Kokke, Jeremy G. Siek, *Programming Language Foundations in Agda*. https://plfa.github.io/

[11] The Univalent Foundations Program, *Homotopy Type Theory: Univalent Foundations of Mathematics*, Institute for Advanced Study, 2013. https://homotopytypetheory.org/book/

[12] Steve Awodey and Michael A. Warren, *Homotopy theoretic models of identity types*, Mathematical Proceedings of the Cambridge Philosophical Society 146 (2009), 45–55.

[13] Cyril Cohen, Thierry Coquand, Simon Huber, Anders Mörtberg, *Cubical Type Theory: a constructive interpretation of the univalence axiom*, TYPES 2015, LIPIcs 69 (2018), 5:1–5:34.

[14] Fabien Morel and Vladimir Voevodsky, *$\mathbb{A}^1$-homotopy theory of schemes*, Publications Mathématiques de l'IHÉS 90 (1999), 45–143.

[15] Vladimir Voevodsky, *Motivic cohomology with $\mathbf{Z}/2$-coefficients*, Publications Mathématiques de l'IHÉS 98 (2003), 59–104.

[16] Vladimir Voevodsky, *On motivic cohomology with $\mathbf{Z}/l$-coefficients*, Annals of Mathematics 174 (2011), 401–438.

[17] Vladimir Voevodsky, *The Origins and Motivations of Univalent Foundations*, The Institute Letter, Summer 2014, Institute for Advanced Study.

[18] Pierre Deligne, *What do we mean by "equal"*, Memorial Conference for Vladimir Voevodsky, Institute for Advanced Study, September 11, 2018.

[19] Barry Mazur, *When is one thing equal to some other thing?*, Proof and other dilemmas, MAA Spectrum, 2008, pp. 221–241.

[20] Kevin Buzzard, *Grothendieck's use of equality*, in *Mathematics Going Digital*, 2024.

[21] Fujio Maruyama, *Maruyama Lectures* (video lectures on Voevodsky, homotopy type theory, and the Curry–Howard correspondence).

[22] James F. Hall and Todor D. Todorov, *Ordered Fields, the Purge of Infinitesimals from Mathematics and the Rigorousness of Infinitesimal Calculus*, Bulgarian Journal of Physics 42 (2015), 99–127. https://arxiv.org/html/1509.03798v1

[23] Donald E. Knuth, *Surreal Numbers: How Two Ex-Students Turned on to Pure Mathematics and Found Total Happiness*, Addison-Wesley, 1974. https://cs.stanford.edu/~knuth/sn.html

[24] John H. Conway, *On Numbers and Games*, Academic Press, 1976 (reprinted in CWI Syllabus 35, 1993, pp. 101–122. https://ir.cwi.nl/pub/12933/12933D.pdf).

[25] Ovidiu Costin, Philip Ehrlich, Harvey M. Friedman, *Integration on the surreals: A Conjecture of Conway, Kruskal and Norton*, 2015. https://arxiv.org/html/1505.02478v3

[26] Abraham Robinson, *Non-standard Analysis*, North-Holland, 1966.

[27] Karel Hrbacek and Mikhail G. Katz, *Infinitesimal analysis without the Axiom of Choice*, Annals of Pure and Applied Logic 172 (2021), 102959. https://doi.org/10.1016/j.apal.2021.102959

[28] Saugata Basu, Richard Pollack, Marie-Françoise Roy, *Algorithms in Real Algebraic Geometry*, 2nd ed., Springer, 2006.

[29] Curt Schmieden and Detlef Laugwitz, *Eine Erweiterung der Infinitesimalrechnung*, Mathematische Zeitschrift 69 (1958), 1–39.

[30] Detlef Laugwitz, *Eine Einführung der $\delta$-Funktionen*, Bayer. Akad. Wiss. Math.-Nat. Kl. S.-B. 1959 (1960), 41–59.

[31] John L. Bell, *A Primer of Infinitesimal Analysis*, 2nd ed., Cambridge University Press, 2008.

[32] Khodr Shamseddine and Martin Berz, *Analysis on the Levi-Civita Field: A Brief Overview*, Contemporary Mathematics 508 (2010), 215–237.

[33] Errett Bishop, *Foundations of Constructive Analysis*, McGraw-Hill, 1967.

[34] Stephen G. Simpson, *Subsystems of Second Order Arithmetic*, 2nd ed., Cambridge University Press, 2009.

[35] Russell O'Connor, *Certified Exact Transcendental Real Number Computation in Coq*, TPHOLs 2008, LNCS 5170, 246–261. https://arxiv.org/pdf/0805.2438v1

[36] Luís Cruz-Filipe, *A Constructive Formalization of the Fundamental Theorem of Calculus*, TYPES 2002, LNCS 2646, 108–126.

[37] Andreas Griewank, *On Stable Piecewise Linearization and Generalized Algorithmic Differentiation*, Optimization Methods and Software 28 (2013), 1139–1178.

[38] John Harrison, *Towards self-verification of HOL Light*, IJCAR 2006, LNCS 4130, 177–191. https://www.cl.cam.ac.uk/~jrh13/papers/holhol.pdf

[39] Leonardo de Moura and Sebastian Ullrich, *The Lean 4 Theorem Prover and Programming Language*, CADE-28, LNAI 12699 (2021), 625–635. https://doi.org/10.1007/978-3-030-79876-5_37

[40] The Rocq Development Team, *The Rocq Prover* (formerly Coq), version 9.3.0. https://rocq-prover.org/

[41] Ulf Norell, *Towards a practical programming language based on dependent type theory*, PhD thesis, Chalmers University of Technology, 2007. https://www.cse.chalmers.se/~ulfn/papers/thesis.pdf

[42] Samuel Eilenberg and Saunders Mac Lane, *General Theory of Natural Equivalences*, Transactions of the American Mathematical Society 58 (1945), 231–294.

[43] Jean-Jacques Lévy, *Réductions correctes et optimales dans le lambda-calcul*, Thèse de doctorat d'État, Université Paris VII, 1978.

[44] Antoni Mazurkiewicz, *Concurrent Program Schemes and their Interpretations*, DAIMI Report Series 6 (78), Aarhus University, 1977. https://doi.org/10.7146/dpb.v6i78.7691

[45] Martin Hofmann and Thomas Streicher, *The groupoid interpretation of type theory*, Oxford Logic Guides 36, Oxford University Press, 1998, pp. 83–111.

[46] Emily Riehl and Michael Shulman, *A type theory for synthetic $\infty$-categories*, Higher Structures 1 (2017), 147–224. https://doi.org/10.21136/HS.2017.06

[47] Thomas Jech, *The Axiom of Choice*, North-Holland, 1973.

[48] Stefan Banach and Alfred Tarski, *Sur la décomposition des ensembles de points en parties respectivement congruentes*, Fundamenta Mathematicae 6 (1924), 244–277.

[49] Stan Wagon, *The Banach–Tarski Paradox*, Cambridge University Press, 1985.

[50] Andreas Blass, *A model without ultrafilters*, Bull. Acad. Polon. Sci. Sér. Sci. Math. Astronom. Phys. 25 (1977), 329–331.

[51] Matilde Marcolli, *Menger Universal Spaces — Introduction to Fractal Geometry and Chaos*, University of Toronto, 2020. https://www.its.caltech.edu/~matilde/FractalsUToronto7.pdf

[52] NIST, *Digital Library of Mathematical Functions*, equation 3.12.2. https://dlmf.nist.gov/3.12.E2

[53] Herbert Edelsbrunner and Ernst Peter Mücke, *Simulation of Simplicity: a technique to cope with degenerate cases in geometric algorithms*, ACM Transactions on Graphics 9 (1990), 66–104.

[54] Abraham Charnes, *Optimality and degeneracy in linear programming*, Econometrica 20 (1952), 160–170.

[55] Vaughan R. Pratt, *Every prime has a succinct certificate*, SIAM Journal on Computing 4 (1975), 214–220. https://doi.org/10.1137/0204018

[56] Henk Barendregt and Freek Wiedijk, *The challenge of computer mathematics*, Phil. Trans. R. Soc. A 363 (2005), 2351–2375. https://doi.org/10.1098/rsta.2005.1650

[57] Yuta Kimura, *f-Generative System Unified Lambda Interpreter, Two-Stage LCF Proof Verifier, and Verification Archive (v1.9.4.5)*, `lambda_interpreter_v1.9.4.5.html`, `lambda_interpreter_v1.9.4.5_library.js`, https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/interpreter_v1.9.4.5, 2026.

Copyright (c) 2026 Yuta Kimura. The author reserves the rights to the text, figures and tables of this paper.  
The [MIT License](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/blob/main/interpreter_v1.9.4.5/LICENSE) covers software and formal inputs for definitions and proofs.  
Repository READMEs, user guides and verification materials use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).  
See [LICENSE.md](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/blob/main/LICENSE.md) in the repository for the terms that apply to each item.
