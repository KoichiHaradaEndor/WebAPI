//%attributes = {}
var $cs_o : cs:C1710.CookieStore:=cs:C1710.CookieStore.new()
var $cookie_t : Text
var $expire_t : Text

$cs_o._clearAll()

//MARK:- Domain テスト

// Domainなしなので、完全一致するドメインでないとCookie文字列は取得できない
$cs_o.set("cookie1=cookie1-value"; "https://developer.mozilla.org")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org")="cookie1=cookie1-value")
ASSERT:C1129($cs_o.toString("https://developer2.mozilla.org")="")
$cs_o._clearAll()

// Domainを指定しているので、後方一致するドメインに対しCookie文字列を返す
$cs_o.set("cookie1=cookie1-value; Domain=mozilla.org"; "https://developer.mozilla.org")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org")="cookie1=cookie1-value")
ASSERT:C1129($cs_o.toString("https://developer2.mozilla.org")="cookie1=cookie1-value")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.com")="")
$cs_o._clearAll()

//MARK:- Path テスト

// Pathなしなので、Cookieを発行したページのみCookie文字列を返す
$cs_o.set("cookie1=cookie1-value"; "https://developer.mozilla.org/foo")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo")="cookie1=cookie1-value")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo/bar")="")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/bar")="")
$cs_o._clearAll()

// Pathを指定した、そのパスの配下のURLにCookie文字列を返す
$cs_o.set("cookie1=cookie1-value; Path=/foo"; "https://developer.mozilla.org/foo")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo")="cookie1=cookie1-value")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo/bar")="cookie1=cookie1-value")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/bar")="")
$cs_o._clearAll()

// Path=/を指定したので、対象DomainであればCookie文字列を返す
$cs_o.set("cookie1=cookie1-value; Path=/"; "https://developer.mozilla.org/foo")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo")="cookie1=cookie1-value")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo/bar")="cookie1=cookie1-value")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/bar")="cookie1=cookie1-value")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org")="cookie1=cookie1-value")
$cs_o._clearAll()

//MARK:- Expire テスト
$expire_t:=String:C10(Current date:C33; Date RFC 1123:K1:11; Time:C179(Current time:C178+1))  // expire in 1 sec
$cs_o.set("cookie1=cookie1-value; Expires="+$expire_t; "https://developer.mozilla.org")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo")="cookie1=cookie1-value")
DELAY PROCESS:C323(Current process:C322; 60*2)  // wait for 2 sec
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo")="")
$cs_o._clearAll()

$expire_t:=String:C10(Current date:C33; Date RFC 1123:K1:11; Time:C179(Current time:C178+1))  // expire in 1 sec
$cs_o.set("cookie1=cookie1-value; Expires="+$expire_t; "https://developer.mozilla.org")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo")="cookie1=cookie1-value")
$expire_t:=String:C10(Current date:C33; Date RFC 1123:K1:11; Time:C179(Current time:C178-1))  // past due
$cs_o.set("cookie1=cookie1-value; Expires="+$expire_t; "https://developer.mozilla.org")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo")="")
$cs_o._clearAll()

//MARK:- Max-Age テスト
$expire_t:="1"  // expire in 1 sec
$cs_o.set("cookie1=cookie1-value; Max-Age="+$expire_t; "https://developer.mozilla.org")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo")="cookie1=cookie1-value")
DELAY PROCESS:C323(Current process:C322; 60*2)  // wait for 2 sec
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo")="")
$cs_o._clearAll()

$expire_t:="1"  // expire in 1 sec
$cs_o.set("cookie1=cookie1-value; Max-Age="+$expire_t; "https://developer.mozilla.org")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo")="cookie1=cookie1-value")
$expire_t:="0"  // past due
$cs_o.set("cookie1=cookie1-value; Max-Age="+$expire_t; "https://developer.mozilla.org")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org/foo")="")
$cs_o._clearAll()

//MARK:- delete テスト
$cs_o.set("cookie1=cookie1-value"; "https://developer.mozilla.org")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org")="cookie1=cookie1-value")
$cs_o.delete("cookie1"; "https://developer.mozilla.org")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org")="")
$cs_o._clearAll()

//MARK:- 複数cookie
$cs_o.set("cookie1=cookie1-value"; "https://developer.mozilla.org")
$cs_o.set("cookie2=cookie2-value"; "https://developer.mozilla.org")
ASSERT:C1129($cs_o.toString("https://developer.mozilla.org")="cookie1=cookie1-value; cookie2=cookie2-value")


