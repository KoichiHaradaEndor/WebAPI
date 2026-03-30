//%attributes = {}
var $result_l : Integer
var $result_t : Text

var $date_d : Date
var $time_h : Time
var $isoDate_t : Text

$result_l:=date_getTimezoneOffset()
ASSERT:C1129($result_l=(?09:00:00?+0); "date_getTimezoneOffset")

$date_d:=Current date:C33
$time_h:=Current time:C178
$isoDate_t:=String:C10($date_d; ISO date:K1:8; $time_h)
$result_t:=date_rfc1123ToIsoDate(String:C10($date_d; Date RFC 1123:K1:11; $time_h))
ASSERT:C1129($isoDate_t=$result_t; "date_rfc1123ToIsoDate")

$isoDate_t:=String:C10($date_d; ISO date GMT:K1:10; $time_h)
$result_t:=date_rfc1123ToIsoDateGmt(String:C10($date_d; Date RFC 1123:K1:11; $time_h))
ASSERT:C1129($isoDate_t=$result_t; "date_rfc1123ToIsoDateGmt")

$result_t:=encodeURIComponent("あい う%AF")
$result_t:=decodeURIComponent($result_t)
