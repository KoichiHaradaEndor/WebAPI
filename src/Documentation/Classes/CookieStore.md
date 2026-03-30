# WebAPI.CookieStore クラス

## 説明

CookieStore クラスはHTTP通信で使用されるCookieを格納・処理するためのプロパティやメソッドを提供します。

本クラスは共有シングルトンクラスであり、すべてのプロセスでひとつのクラスインスタンスを共有します。

### Set-Cookie ヘッダーについて

| 属性名 | 説名 |
| ---- | ---- |
| Name=Value | Cookie名=Cookieにセットする値 |
| Expires | Cookieの有効期限 &lt;day-name&gt;, &lt;day&gt; &lt;month&gt; &lt;year&gt; &lt;hour&gt;:&lt;minute&gt;:&lt;second&gt; GMT |
| Max-Age | Cookieの期限までの秒数 |
| Domain | Cookieを送信したいサーバーのドメイン名 |
| Path | Cookieを送信するパスの名前 |
| Secure | セキュアな通信(HTTPS通信)が行われている場合のみサーバーに対してCookieを送信 |
| HttpOnly | JavaScript経由(Document.cookieなど)でCookieが取得できないようにする |
| SameSite | Webサイト内のリンクを踏んで別のサイトに移動する際に、遷移先サイトのCookieを送信するか否かを指定 |

### 内部オブジェクト構造

| 属性名 | 説名 |
| ---- | ---- |
| name | Cookie名 |
| value | Cookieにセットする値 |
| expires | Cookieの有効期限 ローカルISO形式 yyyy-MM-ddThh:mm:ss |
| domain | Cookieを送信したいサーバーのドメイン名 |
| path | Cookieを送信するパスの名前 |
| secure | セキュアな通信(HTTPS通信)が行われている場合のみサーバーに対してCookieを送信 |
| httpOnly | JavaScript経由(Document.cookieなど)でCookieが取得できないようにする |
| sameSite | Webサイト内のリンクを踏んで別のサイトに移動する際に、遷移先サイトのCookieを送信するか否かを指定 |

### 有効期限について

Expiresに過去の時間、またはMax-Ageにゼロや負数が指定された場合は、Cookieは期限切れとなる。

ExpiresとMax-Ageがどちらも指定されている場合は、Max-Ageが優先。

### ドメインについて
指定されていなければ、サーバードメインに一致する場合のみ送信。指定されていれば、サーバードメインおよびサーバードメインのサブドメインにも送信。

### パスについて
指定されていなければ、パスに一致する場合のみ送信。指定されていれば、パス配下のリソースの場合に送信。

### HttpOnlyについて

本クラスでは無視されます。

### SameSiteについて

SameSite設定の意味は以下のとおりですが、本クラスでは無視されます。

| 属性名 | 説名 |
| ---- | ---- |
| Strict | リンクを踏んで別サイトに移動する場合はそのサイトのCookieは送信しない |
| Lax | GET等の安全なメソッドの場合のみCookieが送信される。POSTの場合は送信されない |
| None | どんな場合でもCookieを送信する |

__警告 : Cookie Monster Bugには非対応です。 (.comのようなDomainも受け入れます)__

## コンストラクタ

### cs.WebAPI.CookieStore.new()

または `cs.WebAPI.CookieStore.me` でインスタンスが返されます。

## 関数・プロパティ

### .set(cookie: Text; origin: Variant)

.set メンバー関数を使用して、取得した cookie をクラスインスタンスに登録します。

cookie には、レスポンスの Set-Cookie ヘッダーに設定された cookie 値および属性が含まれた文字列を渡します。

origin には、Set-Cookie レスポンスが返されたリクエストの URL を渡します。URL はテキストまたは `cs.WebAPI.URL` オブジェクトです。

### .delete(cookieName: Text; url: Variant)

本関数を使用して、登録済みの cookie をクラスインスタンスから削除します。

cookieName には削除するクッキー名を渡します。

url には、削除する cookie が属する URL を渡します。URL はテキストまたは `cs.WebAPI.URL` オブジェクトです。

この関数を実行すると、

- cookie の name と cookieName が一致する
- cookie の domain と URL の hostname がマッチする
- cookie の path と URL の pathname がマッチする

のすべてを満たす cookie エントリが削除されます。

### .get(url: cs.WebAPI.URL) : Text

url にマッチする cookie 値文字列を返します。複数の cookie がマッチする場合はセミコロンで区切られたリストが返されます。この関数から返された cookie 文字列はそのままリクエストヘッダーの Cookie 属性の値として渡すことができます。
