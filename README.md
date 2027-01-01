# A New Foundation of Mathematics

**The f-Generative System**<br>
Numbers and Operations through Recursive Construction and Finite Computation Traces

Yuta Kimura · v1.9.4.5 · [日本語](README.ja.md) · [Terms of use](LICENSE.md)

Author’s X account for mathematics and art · [@0o_jv_vj_zzz](https://x.com/0o_jv_vj_zzz)

**Reading the book?** [Choose the version](versions/) shown in your colophon. · [v1.9.4.5 materials](versions/v1.9.4.5/) · [Latest release](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/releases/latest)

**If two quantities approach zero and one is always twice the other, can we keep that distinction when we calculate?**

The construction begins with `f()` for 0, `f(f())` for 1 and `f(f(f()))` for 2. The same symbol and parentheses can also express a procedure for constructing a number and a proof that the calculation is correct.

Compare $1/(n+1)$ and $2/(n+1)$ at the same stage $n$. Both tend to zero. Taking the first sequence as the scale for $\varepsilon$ gives $2\varepsilon$ for the second. A further scale, $10^{-n}$, gives $\eta$. The two infinitesimals can then enter the same calculation in an ordered field.

## Where to start

| I want to… | Start here |
| --- | --- |
| Explore a figure | [Open the Atlas of Numbers](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/) · [19 experiments across six themes](Visualizer_v1.9.4.5/README.md#english) |
| Read the mathematics | [Main paper in PDF](paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5.pdf) · [All papers and Appendix D](#papers-and-appendix-d) |
| Calculate | [Open the interpreter](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html#en) · [First calculation](#first-calculation) |
| Inspect a proof | [Open the reciprocal example](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5_reconstruction.html#d-462) · [Follow the premises](#when-does-a-reciprocal-exist) |
| Verify the library | [Three ways to check the results](#what-the-checks-establish) · [Independent verifier](independent_verification_v1.9.4.5_ocaml/README.en.md) |
| Work offline | [Download the v1.9.4.5 materials (ZIP)](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/releases/download/v1.9.4.5/a-new-foundation-of-mathematics-v1.9.4.5.zip) · [Offline instructions](#working-offline) |

### Start with a figure

In the [midpoint experiment](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/midpoint), choose **Place the midpoint**. The point ε/2 appears between 0 and ε. Now restrict the coefficients of ε to integers and try again.

The [rank experiment](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/rank) starts with a matrix whose rows are $(1,\varepsilon)$ and $(\eta,\eta/3)$. Its determinant is $\eta(1/3-\varepsilon)$. Starting at stage 0, the ranks after substitution are **2, 2, 1, 2, …**. The determinant vanishes only at stage 2, so 3 is the first stage from which the rank always agrees with the rank over the field. [Section 35.4 of the main paper](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5.pdf#page=147) explains how to find this stage for a general matrix.

## First calculation

In the [interpreter](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html#en), replace the contents of **Input** with these two lines and choose **Evaluate / Verify**.

```text
use S1.Ch02;
NAdd N1 N1 == S N1;
```

The first line loads the definitions in Chapter 2. The second compares 1 + 1 with the successor of 1. You should see “The normal forms agree.” Replace only the right side, `S N1`, with `N1` and run it again. You should now see “Different normal forms.”

[Reference guide](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5_reference_guide.html#en) · [Specification of the input language and verification rules](interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5_spec_en.md) · [Command line](interpreter_v1.9.4.5/)

## Papers and Appendix D

| Publication | What to look for | Files |
| --- | --- | --- |
| [Main paper](paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5.pdf) | The construction and its definitions. Sections 23.5–23.10 and 24.9 specify the verifier. | [PDF](paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5.pdf) · [Markdown](paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5.md) |
| [Companion I](paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_f_en_v1.9.4.5.pdf) | 307 specimens of numbers, operations, propositions and proofs written using `f` and parentheses. | [PDF](paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_f_en_v1.9.4.5.pdf) · [Markdown](paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_f_en_v1.9.4.5.md) |
| [Companion II](paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_proofs_en_v1.9.4.5.pdf) | Formal proofs for 55 modules and a guide to finding a proof from the main paper. | [PDF](paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_proofs_en_v1.9.4.5.pdf) · [Markdown](paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_proofs_en_v1.9.4.5.md) |
| [Appendix D](book_en_v1.9.4.5/A_New_Foundation_of_Mathematics_book_en_v1.9.4.5_appendix_D.pdf) | The Stage 2 verification inputs, indexed by theorem name. | [PDF](book_en_v1.9.4.5/A_New_Foundation_of_Mathematics_book_en_v1.9.4.5_appendix_D.pdf) · [Markdown](book_en_v1.9.4.5/A_New_Foundation_of_Mathematics_book_en_v1.9.4.5_appendix_D.md) |

Use Appendix A of the main paper to find a theorem name. Then look up its proof in Companion II or Appendix D. They contain the same 4,936 theorem declarations. The main text of the book is outside this distribution. The files here suffice for the calculations and checks.

## When does a reciprocal exist?

**If swapping the numerator and denominator makes the cross products agree after multiplication, do we have a reciprocal?** Compare three declarations from `B.Ch09`, discussed in [Section 28.7](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5.pdf#page=128).

1. [`Q.mulr.inv.eqv`](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5_reconstruction.html#d-462) establishes equality of the cross products when comparing the raw product with 1. Even the valid input 0/1 passes this test. Swapping its numerator and denominator gives 1/0.
2. [`Q.ok.invr`](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5_reconstruction.html#d-452) adds the premise that the original numerator is nonzero. This makes the swapped representation valid.
3. [`Q.mul.inv.r`](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5_reconstruction.html#d-472) proves that a fraction in normal form with nonzero numerator multiplied by its reciprocal equals 1.

To find the first entry yourself, open [Reconstruction](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5_reconstruction.html), choose **Declarations**, type `Q.mulr.inv.eqv` or `#462` and press Enter. On a narrow screen, use **Search & browse** to reveal the search field. **Read in two passes** lets you write down what the prose says and what the formula establishes separately. A counterexample obtained by dropping a premise concerns the modified claim.

## What the checks establish

**1. Run the standard verifier.** In the [interpreter](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html#en), open **Book modules** and choose **Verify all book modules**. This checks 29 Stage 1 modules and 55 Stage 2 modules.

| Group | Modules | What is checked | Declarations using named assumptions |
| --- | ---: | ---: | ---: |
| Stage 1 | 29 | 1,006 definitions | N/A |
| Stage 2, core | 30 | 4,526 declarations | 0 |
| Stage 2, conditional | 25 | 410 declarations | 398 |

The total of 4,936 counts theorem declarations. Some names occur in more than one module. Use the module name together with the theorem name to identify a declaration. **The verifier checks that the formal conclusion follows from the specified rules and premises.** Agreement with the prose, the validity of the assumptions and the correctness of the verifier itself require separate scrutiny.

**2. Repeat the reconstruction checks.** Open [Files and downloads](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5_reconstruction.html#i-7) under **Method & files** and choose **Download verification kit · ZIP**. Extract the repository, then put the kit’s `verify_en_v1.9.4.5` folder beside `paper_en_v1.9.4.5`. Run these commands inside `verify_en_v1.9.4.5` with Node.js. This edition was checked with Node.js v26.11.1.

```sh
node validate.cjs files
node validate.cjs all
node validate.cjs examples
```

- `files` compares SHA-256 digests for 15 files covering the papers, Appendix D and the interpreter. [SHA256SUMS](SHA256SUMS) covers the whole distribution.
- `all` verifies 4,936 declarations from the standard library before comparing the results with the saved record.
- `examples` checks 57 pairs of inputs, one to accept and one to reject, followed by 24 cases based on earlier errors and two supplementary inputs. These tests are separate from the count of 4,936.

**3. Use a second implementation.** The [independent verifier](independent_verification_v1.9.4.5_ocaml/README.en.md) uses Python and OCaml. All 4,936 declarations agree on premises and conclusions. The proofs of `SESr.unit` in `B.Ch13.Assm` differ in which named assumptions they use. The [dependency table](independent_verification_v1.9.4.5_ocaml/results/theorems.tsv) records what each proof used. Whether a smaller set would suffice is a separate question.

## Working offline

[Download the v1.9.4.5 materials (ZIP)](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/releases/download/v1.9.4.5/a-new-foundation-of-mathematics-v1.9.4.5.zip) and extract the archive. Keep the folders together and open the files below in a browser.

Choosing **Code → Download ZIP** as described in the book gives you the [entire repository](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/archive/refs/heads/main.zip). If it contains several versions, use the folders that match the version number in your book’s colophon.

- Atlas of Numbers — `Visualizer_v1.9.4.5/index.html`. Select **EN** to switch languages.
- Interpreter — `interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html`. Keep `lambda_interpreter_v1.9.4.5_library.js` beside it. The status line should report 84 modules.
- Reconstruction — `paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5_reconstruction.html`. Keep the paper and Appendix D folders in place for the PDF links.

Calculations and verification run on your device. The browser workflow requires no installation of Node.js, Python or OCaml.

## Citation and feedback

> Yuta Kimura. *A New Foundation of Mathematics. The f-Generative System / Numbers and Operations through Recursive Construction and Finite Computation Traces.* Paper edition v1.9.4.5, December 2026. [Project repository](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/)

[Citation metadata](CITATION.cff) is available. For a specific claim, include its section or theorem name. For a calculation, include the version and input.

Please report errors or questions in English or Japanese through [Issues](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/issues). Include the version, language, document and location, along with what you expected and what you observed. For software issues, a short reproducible input and your runtime or browser version help.

## Reusing these materials

- The [MIT License](interpreter_v1.9.4.5/LICENSE) covers software and formal inputs for definitions and proofs, including the code in the papers and separate Appendix D.
- READMEs, user guides and original verification materials and results use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
- The author reserves the rights to the text, figures and tables of the book, papers and Appendix D. You may read the public materials and repeat the checks free of charge.

[Terms by material and an example credit](LICENSE.md) · © 2026 Yuta Kimura
