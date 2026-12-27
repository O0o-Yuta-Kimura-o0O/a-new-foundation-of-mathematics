# Lambda calculus interpreter and two-stage verifier · Functional specification v1.9.4.5

Implement a verifier independent of the display, following this specification. Read the input texts from `BOOK_LIBRARY_V810.sources` in the standard library and check the modules in `order`. Never use expected results or a verification flag as a proof. Return the implementation, run instructions and results for accepted and rejected inputs. Explain any inconclusive outcomes.

The [test data](lambda_interpreter_v1.9.4.5_tests.json) contain 41 independent examples and totals for a full run. Start a fresh session for each `input` and compare the fields given in `expect`. Test only stage selection in `route` and only trace validity in `replay`. For `stage2`, `theorems` maps each newly proved name to its list of explicit dependencies. A `rejected` value classifies a failure without prescribing its wording. Matrix positions start at one. Accept equivalent fraction representations for arithmetic values. A `null` value indicates an undefined result. The test data as a whole use a different format from the interpreter’s history files.

The following sections reproduce 23.5–23.10 and 24.9 of *A New Foundation of Mathematics*.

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

### 24.9 Reference for the interpreter and two-stage verifier

This reference connects the specification in Sections 23.5–23.10 to the distribution files, input syntax and callable interfaces. The bilingual guide includes examples of interactive use.

#### Files and storage of the standard module dictionary

The three browser files are in [interpreter_v1.9.4.5](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/interpreter_v1.9.4.5). Keep them in the same folder after extraction. The interpreter alone suffices for inputs that use no standard modules. All three files work offline.

| File | Role |
|---|---|
| `lambda_interpreter_v1.9.4.5.html` | Stage 1 interpreter and Stage 2 proof verifier. It also works on its own for expressions that reference no external modules. |
| `lambda_interpreter_v1.9.4.5_library.js` | Plain-text source dictionary for the book’s v1.9.4.5 Stage 1 modules (29 modules, 1,006 definitions) and Stage 2 modules (55 modules, 4,936 theorems). Loads automatically from the interpreter’s folder. |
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

At Stage 2, `rel R k;` declares a `k`-argument inductive relation `R`. For that relation `R`, the first invocation of `induction` or `cases` **closes the relation automatically**. Importing it across the boundary of a local module `module ... endmodule;` or a chapter module using `use` also closes it (`closed = true`). Once the relation is closed, no further `rule` can be added, so a later rule cannot invalidate a completed proof by structural induction.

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

After confirming finiteness, check `MxQRank m n (MxStData A)` for the rank of the standard part. When direct computation of the least threshold is too expensive for the examples $C,U$ in Chapter 35, `InputAids.certifiedFirst` first proves equality of the input matrix with `MxCross` or `MxPole`. It then verifies `B.Ch35` and checks the threshold using `Mx.ex.cross.first` or `Mx.ex.pole.first`, respectively. Agreement of dimensions alone is insufficient.

**Example call.** In Node.js use trusted copies of the distribution files. Load the library followed by the HTML scripts `lambda-core` and `proof-verifier` in the same context. Read `use S1.Ch06; NAdd N2 N3 == N5;` with `LambdaCore.readInput`. Pass the first item's two sides and definitions to `LambdaCore.checkEquality` and expect `ok` to be true.

Pass the following input as one string to `check` on a fresh `V`. Confirm that `V.theorems` contains only `demo` and its dependency list is empty. The distributed reference guide includes a short calling program.

```text
use S1.Ch08, B.Ch07;
theorem demo (a b : Nat) :
  NAdd a b = NAdd b a by N.add.comm;
```

## Using this specification

© 2026 Yuta Kimura. The author reserves the rights to the prose of this specification, including the book excerpts. You may write, publish and sell your own implementation based on this specification. Code examples and formal inputs for definitions and proofs are covered by the [MIT License](LICENSE). See [terms by material](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/blob/main/LICENSE.md).
