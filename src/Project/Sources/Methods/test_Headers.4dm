//%attributes = {}
var $headers_o : cs:C1710.Headers
var $result_c : Collection

//MARK:- append
$headers_o:=cs:C1710.Headers.new()
$headers_o.append("Content-Type"; "image/jpeg")
ASSERT:C1129($headers_o.get("Content-Type")="image/jpeg")

$headers_o.append("Accept-Encoding"; "deflate")
$headers_o.append("Accept-Encoding"; "gzip")
ASSERT:C1129($headers_o.get("Accept-Encoding")="deflate, gzip")

$headers_o.append("Set-Cookie"; "cookie1=value1")
$headers_o.append("Set-Cookie"; "cookie2=value2")
ASSERT:C1129($headers_o.getSetCookie().length=2)
ASSERT:C1129($headers_o.getSetCookie()[0]="cookie1=value1")
ASSERT:C1129($headers_o.getSetCookie()[1]="cookie2=value2")
ASSERT:C1129($headers_o.get("Set-Cookie")="cookie1=value1, cookie2=value2")

//MARK:- delete
ASSERT:C1129($headers_o.has("Content-Type")=True:C214)
$headers_o.delete("Content-Type")
ASSERT:C1129($headers_o.has("Content-Type")=False:C215)

$headers_o.delete("Accept-Encoding")
ASSERT:C1129($headers_o.get("Accept-Encoding")="")

$headers_o.delete("Set-Cookie")
ASSERT:C1129($headers_o.has("Set-Cookie")=False:C215)

//MARK:- entries
$headers_o.append("Content-Type"; "text/xml")
$headers_o.append("Vary"; "Accept-Language")
$result_c:=$headers_o.entries()
ASSERT:C1129($result_c[0][0]="Content-Type")
ASSERT:C1129($result_c[0][1]="text/xml")
ASSERT:C1129($result_c[1][0]="Vary")
ASSERT:C1129($result_c[1][1]="Accept-Language")

//MARK:- keys
$result_c:=$headers_o.keys()
ASSERT:C1129($result_c[0]="Content-Type")
ASSERT:C1129($result_c[1]="Vary")

//MARK:- values
$result_c:=$headers_o.values()
ASSERT:C1129($result_c[0]="text/xml")
ASSERT:C1129($result_c[1]="Accept-Language")

//MARK:- set
ASSERT:C1129($headers_o.get("Content-Type")="text/xml")
$headers_o.set("Content-Type"; "application/json")
ASSERT:C1129($headers_o.get("Content-Type")="application/json")

//MARK:- forEach
$headers_o:=cs:C1710.Headers.new()
$headers_o.append("Content-Type"; "text/xml")
$headers_o.append("Content-Type"; "application/json")
$headers_o.append("Vary"; "Accept-Language")
$headers_o.forEach(Formula:C1597(ALERT:C41($2+" ===> "+$1)))

