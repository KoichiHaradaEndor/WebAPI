# WebAPI.Headers クラス

## 説明

Headers クラスを使用してHTTPリクエストやレスポンスのヘッダーに、取得・設定・追加・削除など様々な処理を行うことができます。

参照: [MDN: Headers](https://developer.mozilla.org/ja/docs/Web/API/Headers)

MDNの仕様と異なり、本クラスのインスタンスオブジェクトには変更の制限がありません。

## コンストラクタ

### cs.WebAPI.Headers.new()

```4d
var $headers_o : cs.WebAPI.Headers
$headers_o:=cs.WebAPI.Headers.new()
```

## 関数・プロパティ

### .append(name: Text; value: Text)

`Headers` オブジェクトの既存のヘッダーに新しい値を追加するか、まだ存在しない場合は新しく追加します。

`name` にはヘッダー名を渡します。

`value` には `name` ヘッダーに設定する値を渡します。

```4d
var $headers_o : cs.WebAPI.Headers
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.append("Content-Type"; "image/jpeg")
// Content-Type: image/jpeg
```

```4d
var $headers_o : cs.WebAPI.Headers
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.append("Accept-Encoding"; "deflate")
$headers_o.append("Accept-Encoding"; "gzip")
// Accept-Encoding: deflate, gzip
```

```4d
var $headers_o : cs.WebAPI.Headers
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.append("Set-Cookie"; "cookie1=value1")
$headers_o.append("Set-Cookie"; "cookie2=value2")
// Set-Cookie: cookie1=value1, cookie2=value2
```

### .delete(name: Text)

指定されたヘッダーを `Headers` オブジェクトから削除します。

`name` には削除するヘッダー名を渡します。

```4d
var $headers_o : cs.WebAPI.Headers
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.delete("Content-Type")
```

### .entries(): Collection

`Headers` オブジェクトに含まれるすべての名前と値を走査できるコレクションを返します。

```4d
var $headers_o : cs.WebAPI.Headers
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.append("Content-Type"; "text/xml")
$headers_o.append("Vary"; "Accept-Language")
$result_c:=$headers_o.entries()
// $result_c は以下の通り
// [
//  ["Content-Type"; "text/xml"];
//  ["Vary"; "Accept-Language"]
// ]
```

### .forEach(callBack: 4D.Function; thisArg: Object)

`Headers` オブジェクトに含まれる各項目に `callback` 関数を適用します。

`callback` には適用する `Function` オブジェクトを渡します。以下の引数を受け取ります：

|       |     |
|-------|-----|
| value | 現在参照しているヘッダー項目の値 |
| key | 現在参照しているヘッダー項目の名前 |
| object | Headers オブジェクト |

`thisArg` には、関数実行時に `This` として参照するオブジェクトを渡します。

```4D
var $headers_o : cs.WebAPI.Headers
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.append("Content-Type"; "text/xml")
$headers_o.append("Content-Type"; "application/json")
$headers_o.append("Vary"; "Accept-Language")
$headers_o.forEach(Formula(ALERT($2+" ===> "+$1)))
```

### .get(name: Text)

`Headers` オブジェクト内で、指定された名前のヘッダーのすべての値を返します。ヘッダーが存在しない場合は `Null` が返されます。

`name` には値を取得するヘッダー名を渡します。

```4d
var $headers_o : cs.WebAPI.Headers
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.append("Content-Type"; "text/xml")
$headers_o.get("Content-Type")
// "text/xml"
```

### .getSetCookie(): Collection

レスポンスに関連付けられた `Headers` オブジェクト内で、`Set-Cookie` ヘッダーに設定されたすべての値のコレクションを返します。`Set-Cookie` ヘッダーが設定されていない場合、このメソッドは空のコレクションを返します。

```4d
var $headers_o : cs.WebAPI.Headers
var $cookies_c: Collection
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.append("Set-Cookie"; "cookie1=value1")
$headers_o.append("Set-Cookie"; "cookie2=value2")
$cookies_c:=$headers_o.getSetCookie()
// $cookies_c は以下の通り
// ["cookie1=value1"; "cookie2=value2"]
```

### .has(name: Text): Boolean

`Headers` オブジェクト内で、指定された名前のヘッダーが存在するかを示す真偽値を返します。

`name` には値の有無をテストするヘッダー名を渡します。

```4d
var $headers_o : cs.WebAPI.Headers
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.append("Content-Type"; "text/xml")
$headers_o.has("Content-Type")
// True
```

### .keys(): Collection

`Headers` オブジェクトに設定されたヘッダーのすべてのヘッダー名のコレクションを返します。。

```4d
var $headers_o : cs.WebAPI.Headers
var $keys_c: Collection
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.append("Content-Type"; "text/xml")
$headers_o.append("Vary"; "Accept-Language")
$keys_c:=$headers_o.keys()
// $keys_c は以下の通り
// ["Content-Type"; "Vary"]
```

### .set(name: Text; value: Text)

`Headers` オブジェクトの既存のヘッダーに新しい値を追加するか、まだ存在しない場合は新しく追加します。

`name` にはヘッダー名を渡します。

`value` には `name` ヘッダーに設定する値を渡します。

`.append` との違いは、指定されたヘッダーが既に存在する場合、`.append` は新しい値を値集合に追加するのに対し、`.set` は値を新しい値で上書きする点です。

```4d
var $headers_o : cs.WebAPI.Headers
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.set("Content-Type"; "image/jpeg")
// Content-Type: image/jpeg
```

### .values(): Collection

`Headers` オブジェクトに設定されたヘッダーのすべての値のコレクションを返します。。

```4d
var $headers_o : cs.WebAPI.Headers
var $values_c: Collection
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.append("Content-Type"; "text/xml")
$headers_o.append("Vary"; "Accept-Language")
$values_c:=$headers_o.values()
// $values_c は以下の通り
// ["text/xml"; "Accept-Language"]
```

### .toObject(): Object

`Headers` オブジェクトに設定されたすべてのエントリーを、4Dで利用可能なオブジェクトとして返します。

```4d
var $headers4d_o: Object
var $headers_o : cs.WebAPI.Headers
$headers_o:=cs.WebAPI.Headers.new()
$headers_o.append("Content-Type"; "text/xml")
$headers_o.append("Vary"; "Accept-Language")
$headers4d_o:=$headers_o.toObject()
// {
//    "Content-Type" : "text/xml",
//    "Vary" : "Accept-Language",
// }
```