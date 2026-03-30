# WebAPI.URL クラス

## 説明

URL を処理する際に便利なユーティリティを提供するクラスです。

### URL について

[mozillaのURLに関する説明](https://developer.mozilla.org/ja/docs/Web/API/URL)

- hash : Text URL中'#' に続く、フラグメント識別子の入った文字列
- host : Text ホスト名、およびポートが指定されている場合は':'とポート番号の入った文字列
- hostname : Text ホスト名が入った文字列
- href : Text URL 全体の入った文字列
- origin : Text スキーム、ホスト名、およびポート番号の入った文字列 (読取専用)
- password : Text ドメイン名の前に指定されたパスワードの入った文字列
- pathname : Text 先頭の '/' に続く URL のパス部文字列、ただしクエリ文字列やフラグメントは含まない
- port : Text URL のポート番号の入った文字列
- protocol : Text 最後の ':' までを含め、'//' を含まない、URL 中のプロトコルスキームの入った文字列
- search : Text 先頭の '?' を含む、URL 引数を示す文字列
- searchParams : cs.URLSearchParams search で見つかった個々のクエリー引数にアクセスするために使用できる URLSearchParams オブジェクト
- username : Text ドメイン名の前に指定されたユーザー名の入った文字列

## コンストラクタ

### cs.WebAPI.URL.new(url: Text; baseUrl: Text)

url には URL 文字列を渡します。

baseUrl を渡した場合、baseUrl と url を合成して　URL を生成します。

url や baseUrl を URL として解釈できない場合、`TypeError` エラーが生成されます。

## 関数・プロパティ

### .hash : Text

URL中'#' に続く、フラグメント識別子の入った文字列を設定・取得します。

### .host : Text

URL中'#' に続く、フラグメント識別子の入った文字列を設定・取得します。

### .hostname : Text

ホスト名、およびポートが指定されている場合は':'とポート番号の入った文字列を設定・取得します。

### .href : Text

URL 全体の入った文字列を設定・取得します。URL として解釈できない場合、`TypeError` エラーが生成されます。

### .origin : Text

スキーム、ホスト名、およびポート番号の入った文字列を取得します。このプロパティは読み込みのみです。

### .password : Text

パスワード文字列を設定・取得します。

### .pathname : Text

先頭の '/' に続く URL のパス部文字列を設定・取得します。ただしクエリ文字列やフラグメントは含みません。

### .port : Text

URL のポート番号の入った文字列を設定・取得します。

### .protocol : Text

最後の ':' までを含め、'//' を含まない、URL 中のプロトコルスキームの入った文字列を設定・取得します。

### .search : Text

先頭の '?' を含む、URL 引数を示す文字列を設定・取得します。

### .searchParams : cs.WebAPI.URLSearchParams

検索文字列部の `cs.WebAPI.URLSearchParams` オブジェクトインスタンスを返します。

### .username : Text

ユーザー名文字列を設定・取得します。

### .toString() : Text

URL 全体の入った文字列を取得します。これは `cs.WebAPI.href` と同じです。
