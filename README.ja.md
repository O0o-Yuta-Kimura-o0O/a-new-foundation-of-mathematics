# 数学の新しい基礎づけ

**f 生成体系**<br>
再帰的構成と有限の計算証跡による数と演算

木村祐太　·　v1.9.4.5　·　[English](README.md)　·　[利用条件](LICENSE.ja.md)

著者のXアカウント（数学・アート専用）　[@0o_jv_vj_zzz](https://x.com/0o_jv_vj_zzz)

**書籍をお持ちの方へ**　奥付と同じ番号を[版一覧](versions/)からお選びください。　[v1.9.4.5 の資料一覧](versions/v1.9.4.5/)　·　[最新版](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/releases/latest)

**零に近づく二つの量のうち、一方がいつも他方の2倍なら、その違いを残したまま計算できるだろうか。**

この研究の出発点は `f()` で 0、`f(f())` で 1、`f(f(f()))` で 2 を書くことにある。同じ記号と括弧で、数を作る手続きも、その計算が正しいことを示す証明も書いていく。

たとえば同じ段 $n$ で $1/(n+1)$ と $2/(n+1)$ を読む。両方が零に近づくが、前者の刻みを $\varepsilon$ とすれば後者は $2\varepsilon$ になる。もう一つの刻み $10^{-n}$ に対応する $\eta$ を加えると、二つの無限小を一つの順序体で扱える。

## どこから始めるか

| やってみたいこと | 入口 |
| --- | --- |
| 図を動かす | [数のアトラスを開く](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/)　·　[6テーマ・19の実験](Visualizer_v1.9.4.5/README.md) |
| 論文を読む | [主論文の PDF](paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5.pdf)　·　[論文と別冊付録 D](#論文と別冊付録-d) |
| 式を計算する | [インタプリタを開く](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html#ja)　·　[最初の計算](#最初の計算) |
| 証明の前提を調べる | [復元照合で逆数の例を開く](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5_%E5%BE%A9%E5%85%83%E7%85%A7%E5%90%88.html#d-462)　·　[読み方](#逆数を例に証明を読む) |
| 全件を機械検証する | [三つの検証方法](#検証できること)　·　[独立検証器](independent_verification_v1.9.4.5_ocaml/) |
| 手元で使う | [v1.9.4.5 の資料一式をダウンロード（ZIP）](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/releases/download/v1.9.4.5/a-new-foundation-of-mathematics-v1.9.4.5.zip)　·　[オフラインでの使い方](#オフラインでの使い方) |

### 図から始める

[中点の実験](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/midpoint)で「中点を置く」を押す。0 と ε の間に ε/2 が入る。次に ε の係数を整数に限って、同じ操作を試してほしい。

[行列の階数の実験](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/#ja/rank)では、最初の行列の上の行は $(1,\varepsilon)$、下の行は $(\eta,\eta/3)$ である。行列式は $\eta(1/3-\varepsilon)$。第 0 段から順に、代入した行列の階数は **2、2、1、2、…** と変わる。第 2 段だけ行列式が零になるので、体上の階数 2 と一致し続ける最初の段は 3 である。[主論文 §35.4](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5.pdf#page=141)では、この段を一般の行列について求める。

## 最初の計算

[インタプリタ](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html#ja)の **入力** 欄を次の2行に置き換え、**計算・検証** を押す。

```text
use S1.Ch02;
NAdd N1 N1 == S N1;
```

1行目で第2章の定義を読み込む。2行目の左辺は 1 + 1、右辺は 1 の次の自然数である。「両辺の正規形は一致」と表示される。右辺の `S N1` だけを `N1` に替えて再実行すると、「正規形が異なります」と表示される。

[操作ガイド](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5_reference_guide.html#ja)　·　[入力形式と検証規則の仕様書](interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5_spec_ja.md)　·　[コマンドラインでの実行](interpreter_v1.9.4.5/)

## 論文と別冊付録 D

| 資料 | 内容 | 形式 |
| --- | --- | --- |
| [主論文](paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5.pdf) | 体系の定義と構成。検証器の仕様は 23.5〜23.10 節と 24.9 節 | [PDF](paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5.pdf) · [Markdown](paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5.md) |
| [関連論文 I](paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_f_ja_v1.9.4.5.pdf) | 数・演算・命題・証明を `f` と括弧で表した 307 点の標本 | [PDF](paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_f_ja_v1.9.4.5.pdf) · [Markdown](paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_f_ja_v1.9.4.5.md) |
| [関連論文 II](paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_proofs_ja_v1.9.4.5.pdf) | 55 モジュールの形式証明と、主論文から証明をたどる手順 | [PDF](paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_proofs_ja_v1.9.4.5.pdf) · [Markdown](paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_proofs_ja_v1.9.4.5.md) |
| [別冊付録 D](book_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_book_ja_v1.9.4.5_appendix_D.pdf) | 第 2 段の検証入力。定理名から証明を引ける | [PDF](book_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_book_ja_v1.9.4.5_appendix_D.pdf) · [Markdown](book_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_book_ja_v1.9.4.5_appendix_D.md) |

主論文の付録 A から定理名を引き、関連論文 II または別冊付録 D で証明を読める。両者には同じ 4,936 件の定理宣言がある。書籍の本文はこの配布に含めていない。ここにある資料だけで計算と検証ができる。

## 逆数を例に証明を読む

**分子と分母を交換して掛けたとき、交差積が一致すれば、逆数は必ず定義されるだろうか。** [主論文 §28.7](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5.pdf#page=123) の例を、`B.Ch09` の三つの宣言で調べる。

1. [`Q.mulr.inv.eqv`](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5_%E5%BE%A9%E5%85%83%E7%85%A7%E5%90%88.html#d-462) は、元の分数表示が正当なら、交換した表示との積と 1 の交差積が一致することを示す。元が 0/1 でも交差積は一致するが、交換すると 1/0 になる。
2. [`Q.ok.invr`](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5_%E5%BE%A9%E5%85%83%E7%85%A7%E5%90%88.html#d-452) は、元の分子が零でないという前提を加えて、交換後の表示が正当であることを示す。
3. [`Q.mul.inv.r`](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5_%E5%BE%A9%E5%85%83%E7%85%A7%E5%90%88.html#d-472) は、正規形で分子が零でないという前提の下で、逆数との積が 1 になることを示す。

[復元照合](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5_%E5%BE%A9%E5%85%83%E7%85%A7%E5%90%88.html)で **形式宣言** を選び、`Q.mulr.inv.eqv` または `#462` を入力して Enter を押しても開ける。**二通りに読む** では、文章から読み取った主張と式から復元した主張を別々に書いて比べられる。「条件を外すと反例あり」は、前提を除いた後の主張に対する反例を示す。

## 検証できること

**1　ブラウザで標準ライブラリを検証する。** [インタプリタ](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html#ja)の **全巻一括検証** で **全巻一括検証を実行** を押す。第1段の 29 モジュールと第2段の 55 モジュールを検査する。

| 区分 | モジュール数 | 検査する内容 | 明示仮定に依存する宣言 |
| --- | ---: | ---: | ---: |
| 第1段 | 29 | 1,006 定義 | 対象外 |
| 第2段の本体 | 30 | 4,526 件 | 0 件 |
| 第2段の条件付きモジュール | 25 | 410 件 | 398 件 |

4,936 件は定理宣言の数である。異なるモジュールで同じ名前を使う場合があるため、宣言はモジュール名と定理名の組で特定する。**機械検証の対象は、記載された規則と前提から形式化した結論を導けるかどうかである。** 文章と式の対応、仮定の妥当性、検証器の実装の正しさは、それぞれ別に調べる必要がある。

**2　復元照合を追試する。** [復元照合の「方法と集計」](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5_%E5%BE%A9%E5%85%83%E7%85%A7%E5%90%88.html#i-1)から **追試用の資料を保存（ZIP）** を選ぶ。公開資料一式を展開し、追試用 ZIP 内の `verify_ja_v1.9.4.5` を `paper_ja_v1.9.4.5` と同じ階層に置く。`verify_ja_v1.9.4.5` の中で、Node.js を使って次を実行する。確認に使用した版は Node.js v26.11.1。

```sh
node validate.cjs files
node validate.cjs all
node validate.cjs examples
```

- `files` は論文、別冊付録 D とインタプリタ関係の計 15 ファイルの SHA-256 を照合する。配布資料全体の照合値は [SHA256SUMS](SHA256SUMS) にある。
- `all` は標準ライブラリから 4,936 件を検証し、検証が終わってから保存記録と比べる。
- `examples` は、受理する入力と拒否する入力の 57 組、過去の誤りをもとにした 24 例、補足の 2 入力を検査する。これらは集計の 4,936 件には含めない。

**3　別の実装で確かめる。** [独立検証器の手順](independent_verification_v1.9.4.5_ocaml/使い方.md)に従って Python と OCaml で再検証できる。[検証記録](independent_verification_v1.9.4.5_ocaml/README.md)では、全件の前提と結論が一致した。`B.Ch13.Assm` の `SESr.unit` だけは、証明が使った明示仮定の集合が異なる。[各宣言の依存先](independent_verification_v1.9.4.5_ocaml/results/theorems.tsv)は、その証明で実際に使った仮定を示している。最小限必要な仮定がどれかは、別の問題である。

## オフラインでの使い方

[v1.9.4.5 の公開資料一式（ZIP）](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/releases/download/v1.9.4.5/a-new-foundation-of-mathematics-v1.9.4.5.zip) を展開し、各フォルダを同じ階層に保ったまま、次のファイルをブラウザで開く。

書籍で紹介した **Code → Download ZIP** では、[リポジトリ全体](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/archive/refs/heads/main.zip)を取得できる。複数の版がある場合は、奥付と同じ版番号が付いたフォルダを組み合わせて使う。

- 数のアトラス　`Visualizer_v1.9.4.5/index.html`
- インタプリタ　`interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html`。標準ライブラリ `lambda_interpreter_v1.9.4.5_library.js` を隣に置く。84 モジュールの読込表示が目印になる。
- 復元照合　`paper_ja_v1.9.4.5/A_New_Foundation_of_Mathematics_ja_v1.9.4.5_復元照合.html`。論文と別冊付録 D のフォルダを残しておくと PDF の参照先も開ける。

計算と検証は端末内で行う。上の手順でブラウザから使う場合、Node.js、Python、OCaml のインストールは不要である。

## 引用と誤りの報告

> 木村祐太『数学の新しい基礎づけ　f 生成体系　再帰的構成と有限の計算証跡による数と演算』論文版 v1.9.4.5、2026年12月。[公開資料](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/)

[引用情報](CITATION.cff)も利用できる。特定の主張には節番号や定理名、計算には使用した版と入力式を添えると再現しやすい。

誤記や疑問点は [Issues](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/issues) に日本語または英語でお寄せください。版、言語、資料名、該当箇所と、期待した内容と実際の相違をお知らせください。計算の問題には再現できる短い入力と実行環境が役立ちます。

## 資料を再利用するには

- プログラムと定義・形式証明の入力式には [MIT License](interpreter_v1.9.4.5/LICENSE) を適用します。論文や別冊付録 D のコードにも適用されます。
- README、操作案内、独自の検査資料と結果は [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.ja) で利用できます。
- 書籍・論文・別冊付録 D の本文や図表の権利は著者が留保します。公開資料は無料で読んで追試できます。

[資料別の利用条件と出典の表示例](LICENSE.ja.md)　·　© 2026 木村祐太
