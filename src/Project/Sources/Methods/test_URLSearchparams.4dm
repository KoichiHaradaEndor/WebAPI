//%attributes = {}
var $sp_o : cs:C1710.URLSearchParams
var $url_o : cs:C1710.URL
var $sp_t; $result_t : Text
var $result_h : Time
var $results_c : Collection

//MARK:- Constructor
$url_o:=cs:C1710.URL.new("https://example.com?foo=1&bar=2")
$sp_o:=cs:C1710.URLSearchParams.new($url_o.search)
ASSERT:C1129($sp_o.toString()="foo=1&bar=2")

$sp_o:=cs:C1710.URLSearchParams.new("?foo=1&bar=2")
ASSERT:C1129($sp_o.toString()="foo=1&bar=2")

$sp_o:=cs:C1710.URLSearchParams.new([\
["foo"; "1"]; \
["bar"; 2]\
])
ASSERT:C1129($sp_o.toString()="foo=1&bar=2")

$sp_o:=cs:C1710.URLSearchParams.new({\
foo: "1"; \
bar: 2\
})
ASSERT:C1129($sp_o.toString()="foo=1&bar=2")

//MARK:- size
ASSERT:C1129($sp_o.size=2)

//MARK:- append
$sp_o.append("bool"; True:C214)
ASSERT:C1129($sp_o.get("bool")=True:C214)

$sp_o.append("date"; !2025-10-22!)
ASSERT:C1129($sp_o.get("date")=!2025-10-22!)

$sp_o.append("time"; ?13:15:30?)
$result_h:=$sp_o.get("time")
ASSERT:C1129($result_h=?13:15:30?)

$sp_o.append("object"; {att1: "val1"})
ASSERT:C1129($sp_o.get("object").att1="val1")

$sp_o.append("collection"; ["val2"; 2; False:C215])
ASSERT:C1129($sp_o.get("collection")[0]="val2")
ASSERT:C1129($sp_o.get("collection")[1]=2)
ASSERT:C1129($sp_o.get("collection")[2]=False:C215)

$sp_o:=cs:C1710.URLSearchParams.new("foo=1&bar=2")
$sp_o.append("foo"; "3")
ASSERT:C1129($sp_o.toString()="foo=1&bar=2&foo=3")

//MARK:- delete
$sp_o:=cs:C1710.URLSearchParams.new("foo=1&bar=2&foo=3")
$sp_o.delete("foo")
ASSERT:C1129($sp_o.toString()="bar=2")
$sp_o.delete("bar"; "1")
ASSERT:C1129($sp_o.toString()="bar=2")
$sp_o.delete("bar"; "2")
ASSERT:C1129($sp_o.toString()="")

//MARK:- entries
$sp_o:=cs:C1710.URLSearchParams.new("foo=1&bar=2")
$results_c:=$sp_o.entries()
ASSERT:C1129($results_c.length=2)
ASSERT:C1129($results_c[0].length=2)
ASSERT:C1129($results_c[0][0]="foo")
ASSERT:C1129($results_c[0][1]="1")
ASSERT:C1129($results_c[1][0]="bar")
ASSERT:C1129($results_c[1][1]="2")

//MARK:- forEach
$sp_o:=cs:C1710.URLSearchParams.new("foo=1&bar=2")
$sp_o.forEach(Formula:C1597($3.set($2; $1*2)))
ASSERT:C1129($sp_o.toString()="foo=11&bar=22")

//MARK:- get
$sp_o:=cs:C1710.URLSearchParams.new("foo=1&bar=2&foo=3")
ASSERT:C1129($sp_o.get("foo")="1")
ASSERT:C1129($sp_o.get("bar")="2")

//MARK:- getAll
$sp_o:=cs:C1710.URLSearchParams.new("foo=1&bar=2&foo=3")
$results_c:=$sp_o.getAll("foo")
ASSERT:C1129($results_c.length=2)
ASSERT:C1129($results_c[0]="1")
ASSERT:C1129($results_c[1]="3")

//MARK:- has
$sp_o:=cs:C1710.URLSearchParams.new("foo=1&bar=2")
$sp_o.append("bar"; 4)
ASSERT:C1129($sp_o.has("foo")=True:C214)
ASSERT:C1129($sp_o.has("fo")=False:C215)
ASSERT:C1129($sp_o.has("bar"; "1")=False:C215)
ASSERT:C1129($sp_o.has("bar"; "2")=True:C214)
ASSERT:C1129($sp_o.has("bar"; "4")=False:C215)
ASSERT:C1129($sp_o.has("bar"; 4)=True:C214)

//MARK:- keys
$sp_o:=cs:C1710.URLSearchParams.new("foo=1&bar=2&foo=3")
$results_c:=$sp_o.keys()
ASSERT:C1129($results_c.length=3)
ASSERT:C1129($results_c[0]="foo")
ASSERT:C1129($results_c[1]="bar")
ASSERT:C1129($results_c[2]="foo")

//MARK:- set
$sp_o:=cs:C1710.URLSearchParams.new()
$sp_o.set("foo"; "1")
$sp_o.set("bar"; 2)
ASSERT:C1129($sp_o.toString()="foo=1&bar=2")

$sp_o:=cs:C1710.URLSearchParams.new("foo=1&bar=2&foo=3")
$sp_o.set("foo"; "4")
ASSERT:C1129($sp_o.toString()="foo=4&bar=2")

//MARK:- sort
$sp_o:=cs:C1710.URLSearchParams.new("foo=1&bar=2")
$sp_o.sort()
ASSERT:C1129($sp_o.toString()="bar=2&foo=1")

//MARK:- toString
$sp_o:=cs:C1710.URLSearchParams.new()
$sp_o.append("姓"; "原田")
$sp_o.append("名"; "光一")
ASSERT:C1129($sp_o.toString()="%E5%A7%93=%E5%8E%9F%E7%94%B0&%E5%90%8D=%E5%85%89%E4%B8%80")

//MARK:- values
$sp_o:=cs:C1710.URLSearchParams.new("foo=1&bar=2&foo=3")
$results_c:=$sp_o.values()
ASSERT:C1129($results_c.length=3)
ASSERT:C1129($results_c[0]="1")
ASSERT:C1129($results_c[1]="2")
ASSERT:C1129($results_c[2]="3")

var $url_t : Text
$sp_o:=cs:C1710.URLSearchParams.new()
$sp_o.append("prefecture"; "東京都")
$sp_o.append("city"; "千代田区")
$url_t:=$sp_o.toString()
SET TEXT TO PASTEBOARD:C523($url_t)
