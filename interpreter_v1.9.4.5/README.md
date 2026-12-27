# Interpreter · インタプリタ v1.9.4.5

[English overview](../README.md)　·　[日本語の案内](../README.ja.md)

Use this version with the v1.9.4.5 papers and Appendix D.  
論文と別冊付録 D の v1.9.4.5 に対応します。

## Open in a browser · ブラウザで開く

[Launch in English](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html#en) · [日本語で起動](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5.html#ja)　·　[Reference guide](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5_reference_guide.html#en) · [操作ガイド](https://o0o-yuta-kimura-o0o.github.io/a-new-foundation-of-mathematics/interpreter_v1.9.4.5/lambda_interpreter_v1.9.4.5_reference_guide.html#ja)

Replace **Input** with these two lines and choose **Evaluate / Verify**. The message “The normal forms agree” confirms that 1 + 1 equals the successor of 1.

**入力** 欄に次の2行を入れて **計算・検証** を押すと、「両辺の正規形は一致」と表示されます。1 + 1 が 1 の次の自然数に等しいことを確認できます。

```text
use S1.Ch02;
NAdd N1 N1 == S N1;
```

## Run locally · 手元で実行する

[Download the ZIP](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/archive/refs/heads/main.zip) and extract the whole repository. Open [the interpreter](lambda_interpreter_v1.9.4.5.html) in a browser. Keep [the standard library](lambda_interpreter_v1.9.4.5_library.js) beside it. The status line should show 84 modules. The language switch is at the top of the page.

[公開資料の ZIP](https://github.com/O0o-Yuta-Kimura-o0O/a-new-foundation-of-mathematics/archive/refs/heads/main.zip) を展開し、`lambda_interpreter_v1.9.4.5.html` をブラウザで開きます。`lambda_interpreter_v1.9.4.5_library.js` は同じフォルダに置きます。「84 モジュール 読込済み」と表示されれば準備完了です。ページ上部で表示言語を切り替えられます。

[Specification](lambda_interpreter_v1.9.4.5_spec_en.md) · [日本語仕様書](lambda_interpreter_v1.9.4.5_spec_ja.md)

## Command line · コマンドライン

To verify the full library without a browser, run this command in the extracted interpreter folder. It writes the results to a new file named `main.json`. Choose an unused output name for each run.

ブラウザを使わずに全件を検証するには、展開したこのフォルダで次のコマンドを実行します。結果の保存先 `main.json` には、既存のファイルと重ならない名前を指定します。

```sh
node lambda_interpreter_v1.9.4.5_recheck.cjs --all --output main.json
```

Node.js v26.11.1 was used for this check. Expect 84 modules and 4,936 theorem declarations, including 410 in conditional modules. [How to interpret the results](../README.md#what-the-checks-establish)

この版では Node.js v26.11.1 で検査しました。全 84 モジュールで定理宣言は 4,936 件、そのうち条件付きモジュールには 410 件あります。[検証結果の読み方](../README.ja.md#検証できること)

[Node.js entry point · 実行ファイル](lambda_interpreter_v1.9.4.5_recheck.cjs) · [Test inputs · 試験入力](lambda_interpreter_v1.9.4.5_tests.json) · [Reference results · 検証記録](lambda_interpreter_v1.9.4.5_verification.json)

## Terms of use · 利用条件

The [MIT License](LICENSE) covers the interpreter, standard library, checking software, code examples and formal inputs. This README, the reference guide, original test materials and results use [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The author reserves the rights to the prose of this specification, including the book excerpts. You may write, publish and sell your own implementation based on this specification. [Terms by material](../LICENSE.md)

本体、標準ライブラリ、再検査プログラム、コード例と形式入力には [MIT License](LICENSE) を適用します。この案内、リファレンスガイド、独自の検査資料と結果は [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.ja) で利用できます。機能仕様書の説明文には書籍からの抜粋を含み、著者が権利を留保します。この仕様を読んで独自に実装し、その実装を公開・販売できます。 [資料別の利用条件](../LICENSE.ja.md)

Copyright (c) 2026 Yuta Kimura.
