# 数のアトラス / Atlas of Numbers

**f 生成体系 / The f-Generative System · v1.9.4.5**

[ブラウザで開く](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/)　·　[Open in your browser](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/)　·　[English instructions](#english)

## はじめに

[数のアトラス](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/) を開くと、その場で実験できます。インストールやファイルの保存は不要です。右上の「日本語」と「EN」で言語を切り替えても、入力した値は保たれます。

オフラインでも使えます。[このフォルダの index.html](index.html) を保存し、JavaScript が使えるブラウザで開いてください。図の作成、計算、検証に必要なものはこの HTML に入っています。下の実験名はウェブ版へのリンクです。オフラインでは画面上のテーマと実験名を選んでください。

最初に「中点を置く」を押してみてください。左右どちらかを選ぶと、さらに二等分できます。次に ε の係数を整数に制限し、同じ操作を試してください。「検証式と資料」から、二つの場合で何を確かめたかを読めます。

| テーマ | 開ける実験 |
| --- | --- |
| 数の構成 | [分数の木](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/fraction) ・ [f の標本](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/specimens) |
| 生成記録と φ | [二つの記録](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/pair) ・ [写像 φ](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/phi) ・ [循環小数](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/decimals) |
| 無限小の探索 | [中点](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/midpoint) ・ [二つの刻み](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/rates) ・ [係数の窓](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/lens) ・ [四則演算](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/field) |
| 数体系の拡張 | [二次拡大体](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/quadratic) ・ [複素数](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/complex) ・ [四元数](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/quaternion) |
| 計算と近似 | [差商](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/difference) ・ [有限展開](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/series) ・ [図形の向き](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/direction) ・ [有理区間](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/interval) |
| 線形代数 | [階数の一致](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/rank) ・ [標準部](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/standard) ・ [行列とベクトル](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/linear) |

### 入力と読み方

- 有理数は `-2/3` のように入力します。多項式の係数は定数項から並べます。例として `0, 0, 1` は x² を表します。
- 体の式では `eps` と `eta` が ε と η を表します。例は `(eps^2-eta^2)/(eps-eta)` です。乗除は左から結合します。積全体を分母にするには括弧を使います。行列は各行の成分をコンマで区切り、次の行は改行します。階数の実験は 1 × 1 から 3 × 3 までの長方形行列を扱います。
- 第 n 段では ε に 1/(n+1)、η に 10⁻ⁿ を同時に代入します。第 0 段で [U](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/rank?example=5) と [V](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/rank?example=6) を比べてください。体では同じ値を持ちますが、U の元の分母は第 0 段で消えます。未定義を表す「—」と階数 0 は区別します。
- [J](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/rank) の階数は 2, 2, 1, 2, 2, … と移ります。S は全小行列式の符号、W は階数の一致を保証する段です。N* は定義されて階数が一致し続ける最小の段です。[T](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/rank?example=4) では S = 4、W = 1、N* = 0 に分かれます。
- 図は模式図です。正確な値には整数と分数を使います。描画座標や投影、≈ の付いた近似値には浮動小数点演算を使います。e の区間は補足例です。

### 検証と持ち出し

「検証する」は、実験ごとに示した命題を組込みのインタプリタで調べます。「検証式と資料」から入力をコピーし、同じ版の[インタプリタ](../interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html#ja)でも再検査できます。主張の正確な範囲は `theorem` 行で確認してください。図の形、解説、画面上のすべての値までが検証されるわけではありません。

大きな検証は別の処理で行います。第 35 節の一般定理を使う例では時間がかかります。実験の変更によって検証式が変わると古い判定を外します。検証は 180 秒で停止し、保留・中止・未完了を区別します。自由入力には式の長さや展開量、最小段の探索量にも上限があります。上限はこの画面での処理上の制約です。

「共有・保存」で「入口のみ」を選ぶと、現在の言語で中点の実験を開く URL がコピーされます。「この実験」は、今の実験と入力を含みます。たとえば [階数が第 2 段で一度だけ下がる行列](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/rank) を、そのまま人に見せられます。検証結果や端末内のパスは含みません。入力を確認してから共有してください。

リンクの `#` 以降を省くサービスや、長さを制限するサービスがあります。長い入力は JSON に保存できます。保存するのは入力と検証済みの式です。読込み時には入力だけを復元し、再検証の際に検証式を作り直して保存された式と比較します。v1.9.4.2、v1.9.4.3、v1.9.4.4 の実験記録にも対応します。図は PNG または SVG に書き出せます。

画面下の「主論文」には、実験に対応する節と PDF のページ番号を添えました。閲覧ソフトが先頭を開いたときは、表示した番号に移動してください。「復元照合」では、関連する最初の定理宣言を開きます。ほかの宣言は「検証式と資料」から選べます。[この研究について](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/blob/main/README.ja.md) と [論文と資料](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/paper_ja_v1.9.4.5) は GitHub で読めます。

資料への相対リンクは、このフォルダと同じ階層にある [主論文](../paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5.pdf)、[関連論文Ⅰ](../paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_f_ja_v1.9.4.5.pdf)、[関連論文Ⅱ](../paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_proofs_ja_v1.9.4.5.pdf)、[復元照合](../paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5_復元照合.html) などを開きます。HTML だけを移した場合も計算と検証は利用できます。入力の計算と検証は端末内で行います。

## English

[Open Atlas of Numbers](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/) to start immediately. You can switch languages at the top of the page without losing your inputs.

For offline use, save [index.html](index.html) and open it in a browser with JavaScript enabled. It includes the figures, computational tools, verifier and library. The experiment links below open the web edition. Offline, select a theme and experiment directly in the atlas.

Start with **Place the midpoint**. Bisect either half, then restrict the coefficient of ε to integers and try again. Open **Evidence** to compare the claims checked in the two settings.

| Theme | Experiments |
| --- | --- |
| Constructing numbers | [Fraction trees](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/fraction) · [String explorer](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/specimens) |
| Records and φ | [Two records](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/pair) · [The map φ](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/phi) · [Decimals](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/decimals) |
| Infinitesimals | [Midpoint](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/midpoint) · [Two rates](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/rates) · [Coefficients](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/lens) · [Arithmetic](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/field) |
| Extensions | [Quadratic field](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/quadratic) · [Complex numbers](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/complex) · [Quaternions](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/quaternion) |
| Computation | [Slope](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/difference) · [Series](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/series) · [Orientation](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/direction) · [Intervals](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/interval) |
| Linear algebra | [Rank stability](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/rank) · [Standard part](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/standard) · [Linear maps](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/linear) |

### Input and interpretation

- Enter a rational number as `-2/3`. List polynomial coefficients in increasing degree. For example, `0, 0, 1` denotes x².
- Write `eps` for ε and `eta` for η. Try `(eps^2-eta^2)/(eps-eta)`. Multiplication and division associate to the left. Enclose a denominator containing a product in parentheses. For matrices, separate entries with commas and rows with newlines. The rank experiment accepts rectangular matrices with one to three rows and one to three columns.
- Stage n substitutes 1/(n+1) for ε and 10⁻ⁿ for η simultaneously. Compare [U](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/rank?example=5) and [V](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/rank?example=6) at stage 0. They have the same field value, but the original denominator of U vanishes at this stage. A dash denotes an undefined value, distinct from rank zero.
- The ranks of [J](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/rank) are 2, 2, 1, 2, 2, … . The bound S guarantees the signs of all minors. W guarantees the rank. N* is the first stage from which the matrix is always defined and its rank always agrees with the field rank. For [T](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/rank?example=4), S = 4, W = 1 and N* = 0.
- The diagrams are schematic. Exact values use integers and fractions. Screen coordinates, projections and approximations marked ≈ use floating point. The interval for e is a supplementary example.

### Verification and sharing

**Verify** checks the claims named in the current experiment. **Evidence** shows the generated program. The `theorem` lines give the precise scope of the check. Copy the input to the [interpreter](../interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html#en) of the same edition to repeat it. The check does not certify the illustrations, commentary or every value on screen.

Checks run in a separate worker. Examples invoking the general results of §35 may take time. A change to the generated input clears the previous verdict. Checks stop after 180 seconds. The interface distinguishes omitted claims, cancellations and incomplete checks. Expression length, expansion and the search for a first stage have separate practical limits.

Under **Share & save**, choose **Opening page** to copy a link to the first experiment in your language. **This experiment** includes your current experiment and inputs. For example, you can share [a matrix whose rank falls only at stage 2](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/en/#en/rank). Check your inputs before sharing. The link carries no local file path or verification result.

Some services remove the part beginning with `#` or limit link length. For longer inputs, save a JSON record. It includes your inputs and any checked program. Opening the record restores only the inputs. A fresh check regenerates the program and compares it with the saved one. Records from v1.9.4.2, v1.9.4.3 and v1.9.4.4 are also accepted. Figures can be saved as PNG or SVG.

The footer gives the section and PDF page for each experiment. If your PDF reader opens at the beginning, enter the page number shown. **Reconstruction** opens the first related declaration. **Evidence** lists the others. See [About the research](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/blob/main/README.md) and [Papers and resources](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/tree/main/paper_en_v1.9.4.5) on GitHub.

Relative links open the [main paper](../paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5.pdf), [Companion I](../paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_f_en_v1.9.4.5.pdf), [Companion II](../paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_proofs_en_v1.9.4.5.pdf) and [reconstruction](../paper_en_v1.9.4.5/A_New_Foundation_of_Mathematics_en_v1.9.4.5_reconstruction.html) in the sibling distribution folders. The atlas continues to calculate and verify if you move the HTML file on its own. Computation and verification run on your device.

---

## Terms of use · 利用条件

プログラム、組込み検証器、標準ライブラリと形式入力には [MIT License](LICENSE-MIT.txt) を適用します。この README と画面内の操作案内は [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.ja) で利用できます。 [資料別の利用条件](../LICENSE.ja.md)

The [MIT License](LICENSE-MIT.txt) covers the software, embedded verifier, standard library and formal inputs. This README and in-app instructions use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). [Terms by material](../LICENSE.md)

Copyright (c) 2026 Yuta Kimura.
