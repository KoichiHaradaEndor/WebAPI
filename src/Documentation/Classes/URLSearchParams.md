# WebAPI.URLSearchParams クラス

## 説明

URL 中のクエリー文字列の操作に役立つメソッドを定義するクラスです。

参照: [MDN: URLSearchParams](https://developer.mozilla.org/ja/docs/Web/API/URLSearchParams)

## コンストラクタ

### cs.WebAPI.URLSearchParams.new({options: Variant})

省略可能な `options` には以下のいずれかを渡すことができます：

- 文字列：先頭の "?" は無視され、application/x-www-form-urlencoded 形式 (UTF-8) として解析されます。
- コレクション：キーと値のペアを要素に持つコレクションのコレクション。例: `[["foo"; "1"]; ["bar"; "2"]]`
- オブジェクト：キーを属性名として値を設定したオブジェクト。例: `{foo: "1"; bar: "2"}`

```4d
var $sp_o : cs.WebAPI.URLSearchParams
var $url_o : cs.WebAPI.URL

$sp_o:=cs.WebAPI.URLSearchParams.new()

$url_o:=cs.WebAPI.URL.new("https://example.com?foo=1&bar=2")
$sp_o:=cs.WebAPI.URLSearchParams.new($url_o.search)

$sp_o:=cs.WebAPI.URLSearchParams.new("?foo=1&bar=2")

$sp_o:=cs.WebAPI.URLSearchParams.new([["foo"; "1"]; ["bar"; "2"]])

$sp_o:=cs.WebAPI.URLSearchParams.new({foo: "1"; bar: "2"})
```

## 関数・プロパティ

### size : Integer

検索パラメーター項目数を返します。読み取り専用

### .append(name: Text; value: Variant)

検索パラメーターに新しい値を追加します。同じキーが追加された場合、各値が複数パラメーター文字列に現れます。

`name` には追加する検索パラメーターの名前を渡します。

`value` には追加する検索パラメーターの値を渡します。追加可能な値の型は `Text`, `Integer`, `Real`, `Date`, `Time`, `Boolean`, `Object` および `Collection`です。 

```4d
var $sp_o : cs.WebAPI.URLSearchParams
$sp_o:=cs.WebAPI.URLSearchParams.new()

$sp_o.append("bool"; True)
$sp_o.append("date"; Current date)
$sp_o.append("time"; Current time)
$sp_o.append("object"; {att1: "val1"})
$sp_o.append("collection"; ["foo"; "bar"])
```

### .delete(name: Text{; value: Variant})

指定された検索パラメーターを `URLSearchParams` オブジェクトから削除します。

`name` には削除する検索パラメーター名を渡します。

省略可能な引数 `value` を渡した場合、その名前と値を持つエントリのみが削除されます。

```4d
var $sp_o : cs.WebAPI.URLSearchParams
$sp_o:=cs.WebAPI.URLSearchParams.new("foo=val1&bar=val2&foo=val3")
$sp_o.delete("foo") // bar=val2

$sp_o:=cs.WebAPI.URLSearchParams.new("foo=val1&bar=val2&foo=val3")
$sp_o.delete("foo"; "val3") // foo=val1&bar=val2
```

### .entries(): Collection

`URLSearchParams` オブジェクトに含まれるすべての名前と値を走査できるコレクションを返します。

```4d
var $sp_o : cs.WebAPI.URLSearchParams
$sp_o:=cs.WebAPI.URLSearchParams.new("foo=1&bar=2")
$result_c:=$sp_o.entries()
// $result_c は以下の通り
// [
//  ["foo"; "1"];
//  ["bar"; "2"]
// ]
```

### .forEach(callBack: 4D.Function; thisArg: Object)

`URLSearchParams` オブジェクトに含まれる各項目に `callback` 関数を適用します。

`callback` には適用する `Function` オブジェクトを渡します。以下の引数を受け取ります：

|       |     |
|-------|-----|
| value | 現在参照している検索パラメーター項目の値 |
| key | 現在参照している検索パラメーター項目の名前 |
| object | URLSearchParams オブジェクト |

`thisArg` には、関数実行時に `This` として参照するオブジェクトを渡します。

```4D
var $sp_o : cs.WebAPI.URLSearchParams
$sp_o:=cs.WebAPI.URLSearchParams.new("foo=1&bar=2")
$sp_o.forEach(Formula($3.set($2; $1*2)))
// "foo=11&bar=22"
```

### .get(name: Text): Variant

`URLSearchParams` オブジェクト内で、指定された名前の検索パラメーターのうち最初に見つかった値を返します。検索パラメーターが存在しない場合は `Null` が返されます。

`name` には値を取得する検索パラメーター名を渡します。

```4d
var $sp_o : cs.WebAPI.URLSearchParams
var $value_t: Text
$sp_o:=cs.WebAPI.URLSearchParams.new("foo=1&bar=2&foo=3")
$value_t:=$sp_o.get("foo") // "1"
```

### .getAll(name: Text): Collection

`URLSearchParams` オブジェクト内で、指定された名前の検索パラメーターのすべての値を返します。検索パラメーターが存在しない場合は `Null` が返されます。

`name` には値を取得する検索パラメーター名を渡します。

```4d
var $sp_o : cs.WebAPI.URLSearchParams
var $value_c: Collection
$sp_o:=cs.WebAPI.URLSearchParams.new("foo=1&bar=2&foo=3")
$value_c:=$sp_o.getAll("foo") // ["1"; "3"]
```

### .has(name: Text{; value: Variant}): Boolean

`URLSearchParams` オブジェクト内で、指定された名前、および渡されていれば値との組み合わせ、の検索パラメーターが存在するかを示す真偽値を返します。

`name` には値の有無をテストする検索パラメーター名を渡します。

省略可能な引数 `value` を渡した場合、その名前と値を持つエントリのみがテストされます。

```4d
var $has_b: Boolean
var $sp_o : cs.WebAPI.URLSearchParams
$sp_o:=cs.WebAPI.URLSearchParams.new("foo=1&bar=2")
$has_b:=$sp_o.has("foo") // True
$has_b:=$sp_o.has("bar"; "2") // True
$has_b:=$sp_o.has("bar"; 2) // False
```

### .keys(): Collection

`URLSearchParams` オブジェクトに設定された検索パラメーターのすべての検索パラメーター名のコレクションを返します。。

```4d
var $sp_o : cs.WebAPI.URLSearchParams
var $keys_c: Collection
$sp_o:=cs.WebAPI.URLSearchParams.new("foo=1&bar=2&foo=3")
$keys_c:=$sp_o.keys()
// $keys_c は以下の通り
// ["foo"; "bar"; "foo"]
```

### .set(name: Text; value: Variant)

`URLSearchParams` オブジェクトの既存の検索パラメーターに新しい値を追加するか、まだ存在しない場合は新しく追加します。

`name` には検索パラメーター名を渡します。

`value` には `name` 検索パラメーターに設定する値を渡します。追加可能な値の型は `Text`, `Integer`, `Real`, `Date`, `Time`, `Boolean`, `Object` および `Collection`です。 

`.append` との違いは、指定された検索パラメーターが既に存在する場合でも、`.append` は新しい値を追加するのに対し、`.set` は同じ名前を持つ他のエントリを削除することです。

```4d
var $sp_o : cs.WebAPI.URLSearchParams
$sp_o:=cs.WebAPI.URLSearchParams.new("foo=1&bar=2&foo=3")
$sp_o.set("foo"; "4")
// "foo=4&bar=2"
```

### .sort()

`.sort()` メソッドはこのオブジェクトに含まれるすべてのキー/値のペアをソートします。

```4d
var $sp_o : cs.WebAPI.URLSearchParams
$sp_o:=cs.URLSearchParams.new("foo=1&bar=2")
$sp_o.sort()
// "bar=2&foo=1"
```

### toString(): Text

`.toString()` メソッドはURLでの使用に適したクエリー文字列を返します。名前と値はそれぞれURLエンコード (UTF-8) されます。

```4d
var $url_t: Text
var $sp_o : cs.WebAPI.URLSearchParams
$sp_o:=cs.URLSearchParams.new()
$sp_o.append("prefecture"; "東京都")
$sp_o.append("city"; "千代田区")
$url_t:=$sp_o.toString()
// "prefecture=%E6%9D%B1%E4%BA%AC%E9%83%BD&city=%E5%8D%83%E4%BB%A3%E7%94%B0%E5%8C%BA"
```

### .values(): Collection

`URLSearchParams` オブジェクトに設定された検索パラメーターのすべての値のコレクションを返します。。

```4d
var $sp_o : cs.WebAPI.URLSearchParams
var $values_c: Collection
$sp_o:=cs.WebAPI.URLSearchParams.new("foo=1&bar=2&foo=3")
$values_c:=$sp_o.values()
// $values_c は以下の通り
// ["1"; "2"; "3"]
```
