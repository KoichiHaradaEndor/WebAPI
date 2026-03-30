# WebAPI.HTTPRequest クラス

## 説明

HTTPRequest を行うクラスです。

## コンストラクタ

### cs.WebAPI.HTTPRequest.new()

## 関数・プロパティ

### .fetch(url: Variant; options: Object; waitSec: Integer) : Object

HTTP リクエストを発行し、受信したレスポンスを返します。本関数の実行は同期モードで行われます。

url はリクエスト送信先のアドレスを表すテキストまたは `cs.WebAPI.URL` オブジェクトです。

options はリクエストの属性を格納したオブジェクトです。指定可能な属性については `4D.HTTPRequest` クラスのコンストラクタの options 引数の説明を参照してください。

waitSec を渡した場合、リクエストを送信後最長 waitSec 秒レスポンスを待ちます。その間にレスポンスが返されない場合はレスポンスオブジェクトにエラーが返されます。

戻り値のオブジェクトの構造は以下のとおりです：

```
{
    body: Variant; 
    headers: Object; 
    status: Integer; 
    statusText: Text; 
    rawHeaders: Object
}
```

本関数を使用した場合、cookie は自動で処理されます。リクエスト送信前に `cs.WebAPI.CookieStore` クラスインスタンスを使用してサーバーに送信すべき cookie を取得、リクエストに含めます。レスポンスを取得したら Set-Cookie で返された cookie を `cs.WebAPI.CookieStore` クラスインスタンスに登録します。

options.method で指定された HTTP メソッドが PUT や POST options.body は必須です。body が自動でエンコードされることはありません。事前に開発者がエンコードします。

```4d
var $body_t; $name1_t; $value1_t; $name2_t; $value2_t : Text
$body_t:=encodeURIComponent($name1_t)+"="+encodeURIComponent($value1_t)
$body_t+="&"+encodeURIComponent($name2_t)+"="+encodeURIComponent($value2_t)
```

options.method で指定された HTTP メソッドが GET の場合、検索文字列は URL に含まれます。この処理を行うために `cs.WebAPI.URLSearchParams` クラスを使用することができます。

```4d
var $body_o : Object
var $urlSearchParams_o : cs.WebAPI.URLSearchParams
var $url_o : cs.WebAPI.URL

$body_o:={}
$body_o["data1"]:="value1"
$body_o["data2"]:="value2"

$urlSearchParams_o:=cs.WebAPI.URLSearchParams.new($body_o)

$url_o:=cs.WebAPI.URL.new("http://127.0.0.1/api/v1/query")
$url_o.search:=$urlSearchParams_o.toString()
```

