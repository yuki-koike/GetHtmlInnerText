# サイト情報取得
- ページ内の同一クラス名が入っているHTMLタグ内テキストをすべて抽出可能
- HTMLタグ、クラスどちらでも指定可能
- 子セレクタ1階層の指定可能
- スピル配列対応

## 使い方

- セルに以下の関数を入力
> GetHtmlInnerText("aaa","bbb","ccc")

- 第一引数：ページURL
- 第二引数：クラス名・要素名（.は不要）
- 第三引数（省略可）：子クラス名・子要素名（.は不要）

### 例
> GetHtmlInnerText("https://www.pixiv.net/tags","tag-list","a")

第一引数のページ内の.tag-list > a に一致するすべての要素内のテキストを抽出して出力

## ファイル
[vba-files\Module\index.bas](https://github.com/yuki-koike/GetHtmlInnerText/blob/master/vba-files/Module/index.bas)

以下のファイルをマクロブックに取り込んでください。