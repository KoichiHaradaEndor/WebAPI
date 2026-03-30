//%attributes = {}
var $url_o; $baseUrl_o : cs:C1710.URL
var $sp_o : cs:C1710.URLSearchParams

//MARK:- Constructor
$url_o:=cs:C1710.URL.new("/"; "https://developer.mozilla.org")
ASSERT:C1129($url_o.href="https://developer.mozilla.org/")

$baseUrl_o:=cs:C1710.URL.new("https://developer.mozilla.org")
ASSERT:C1129($baseUrl_o.href="https://developer.mozilla.org/")

$url_o:=cs:C1710.URL.new("ja/docs"; $baseUrl_o)
ASSERT:C1129($url_o.href="https://developer.mozilla.org/ja/docs")

$url_o:=cs:C1710.URL.new("/ja/docs"; $baseUrl_o)
ASSERT:C1129($url_o.href="https://developer.mozilla.org/ja/docs")

$url_o:=cs:C1710.URL.new("/ja/docs"; "https://developer.mozilla.org/fr-FR/toto")
ASSERT:C1129($url_o.href="https://developer.mozilla.org/ja/docs")

$url_o:=cs:C1710.URL.new(""; "https://example.com/?query=1")
ASSERT:C1129($url_o.href="https://example.com/?query=1")

$url_o:=cs:C1710.URL.new("/a"; "https://example.com/?query=1")
ASSERT:C1129($url_o.href="https://example.com/a")

$url_o:=cs:C1710.URL.new("articles"; "https://developer.mozilla.org/some/path")
ASSERT:C1129($url_o.href="https://developer.mozilla.org/some/articles")

$url_o:=cs:C1710.URL.new("./article"; "https://test.example.org/api/")
ASSERT:C1129($url_o.href="https://test.example.org/api/article")

$url_o:=cs:C1710.URL.new("article"; "https://test.example.org/api/v1")
ASSERT:C1129($url_o.href="https://test.example.org/api/article")

$url_o:=cs:C1710.URL.new("./story/"; "https://test.example.org/api/v2/")
ASSERT:C1129($url_o.href="https://test.example.org/api/v2/story/")

$url_o:=cs:C1710.URL.new("./story"; "https://test.example.org/api/v2/v3")
ASSERT:C1129($url_o.href="https://test.example.org/api/v2/story")

$url_o:=cs:C1710.URL.new("../path"; "https://test.example.org/api/v1/v2/")
ASSERT:C1129($url_o.href="https://test.example.org/api/v1/path")

$url_o:=cs:C1710.URL.new("../../path"; "https://test.example.org/api/v1/v2/v3")
ASSERT:C1129($url_o.href="https://test.example.org/api/path")

$url_o:=cs:C1710.URL.new("../../../../path"; "https://test.example.org/api/v1/v2/")
ASSERT:C1129($url_o.href="https://test.example.org/path")

$url_o:=cs:C1710.URL.new("/some/path"; "https://test.example.org/api/")
ASSERT:C1129($url_o.href="https://test.example.org/some/path")

$url_o:=cs:C1710.URL.new("/"; "https://test.example.org/api/v1/")
ASSERT:C1129($url_o.href="https://test.example.org/")

$url_o:=cs:C1710.URL.new("/article"; "https://example.com/api/v1/")
ASSERT:C1129($url_o.href="https://example.com/article")

//MARK:- properties

//MARK: hash
$url_o:=cs:C1710.URL.new("https://developer.mozilla.org/ja/docs/Web/API/URL/href#Examples")
ASSERT:C1129($url_o.hash="#Examples")

//MARK: host
$url_o:=cs:C1710.URL.new("https://developer.mozilla.org/ja/docs/Web/API/URL/host")
ASSERT:C1129($url_o.host="developer.mozilla.org")

$url_o:=cs:C1710.URL.new("https://developer.mozilla.org:443/ja/docs/Web/API/URL/host")
ASSERT:C1129($url_o.host="developer.mozilla.org")

$url_o:=cs:C1710.URL.new("https://developer.mozilla.org:4097/ja/docs/Web/API/URL/host")
ASSERT:C1129($url_o.host="developer.mozilla.org:4097")

//MARK: hostname
$url_o:=cs:C1710.URL.new("https://developer.mozilla.org/ja/docs/Web/API/URL/hostname")
ASSERT:C1129($url_o.hostname="developer.mozilla.org")

//MARK:- href
$url_o:=cs:C1710.URL.new("https://developer.mozilla.org/ja/docs/Web/API/URL/href")
ASSERT:C1129($url_o.href="https://developer.mozilla.org/ja/docs/Web/API/URL/href")

$url_o:=cs:C1710.URL.new("https://developer.mozilla.org:443/ja/docs/Web/API/URL/href")
ASSERT:C1129($url_o.href="https://developer.mozilla.org/ja/docs/Web/API/URL/href")

//MARK: origin
$url_o:=cs:C1710.URL.new("http://localhost:80/")
ASSERT:C1129($url_o.origin="http://localhost")

$url_o:=cs:C1710.URL.new("https://mozilla.org:8080/")
ASSERT:C1129($url_o.origin="https://mozilla.org:8080")

//MARK: password
$url_o:=cs:C1710.URL.new("https://anonymous:flabada@developer.mozilla.org/ja/docs/Web/API/URL/password")
ASSERT:C1129($url_o.password="flabada")

//MARK: pathname
$url_o:=cs:C1710.URL.new("https://developer.mozilla.org/ja/docs/Web/API/URL/pathname?q=value")
ASSERT:C1129($url_o.pathname="/ja/docs/Web/API/URL/pathname")

//MARK: port
$url_o:=cs:C1710.URL.new("https://example.com:5443/svn/Repos/")
ASSERT:C1129($url_o.port="5443")

$url_o:=cs:C1710.URL.new("http://example.com:8080/svn/Repos/")
ASSERT:C1129($url_o.port="8080")

$url_o:=cs:C1710.URL.new("https://example.com:443/svn/Repos/")
ASSERT:C1129($url_o.port="")

$url_o:=cs:C1710.URL.new("http://example.com:80/svn/Repos/")
ASSERT:C1129($url_o.port="")

$url_o:=cs:C1710.URL.new("https://example.com/svn/Repos/")
ASSERT:C1129($url_o.port="")

$url_o:=cs:C1710.URL.new("http://example.com/svn/Repos/")
ASSERT:C1129($url_o.port="")

//MARK: protocol
$url_o:=cs:C1710.URL.new("https://developer.mozilla.org/ja/docs/Web/API/URL/protocol")
ASSERT:C1129($url_o.protocol="https:")

//MARK: search
$url_o:=cs:C1710.URL.new("https://developer.mozilla.org/ja/docs/Web/API/URL/search?q=123")
ASSERT:C1129($url_o.search="?q=123")

//MARK: searchParams
$url_o:=cs:C1710.URL.new("https://example.com/?name=Jonathan%20Smith&age=18")
$sp_o:=$url_o.searchParams
ASSERT:C1129($sp_o.get("name")="Jonathan Smith")
ASSERT:C1129(Num:C11($sp_o.get("age"))=18)

//MARK: username
$url_o:=cs:C1710.URL.new("https://anonymous:flabada@developer.mozilla.org/ja/docs/Web/API/URL/username")
ASSERT:C1129($url_o.username="anonymous")

//MARK:- methods

//MARK: toString()
$url_o:=cs:C1710.URL.new("https://developer.mozilla.org/ja/docs/Web/API/URL/toString")
ASSERT:C1129($url_o.toString()="https://developer.mozilla.org/ja/docs/Web/API/URL/toString")

