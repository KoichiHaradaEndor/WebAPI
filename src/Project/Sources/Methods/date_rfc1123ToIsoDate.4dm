//%attributes = {"invisible":true,"preemptive":"capable"}
/**
* RFC1123* 形式の日付をISO Date形式に変換
* *rfc1123 : <day-name>, <day> <month> <year> <hour>:<minute>:<second> GMT
*/

#DECLARE($rfc1123Date_t : Text) : Text

var $whiteSpace_t; $day_t; $month_t; $year_t; $time_t : Text
var $items_c; $monthList_c : Collection
var $date_d : Date
var $time_h : Time
var $monthNum_l; $offset_l : Integer

$whiteSpace_t:=Char:C90(0x0020)

$items_c:=Split string:C1554($rfc1123Date_t; $whiteSpace_t)
$day_t:=$items_c[1]
$month_t:=$items_c[2]
$year_t:=$items_c[3]
$time_t:=$items_c[4]

$monthList_c:=["Jan"; "Feb"; "Mar"; "Apr"; "May"; "Jun"; "Jul"; "Aug"; "Sep"; "Oct"; "Nov"; "Dec"]
$monthNum_l:=$monthList_c.indexOf($month_t)

$date_d:=Date:C102($year_t+"/"+String:C10($monthNum_l+1)+"/"+$day_t)
$offset_l:=date_getTimezoneOffset
$time_h:=Time:C179(Time:C179($time_t)+$offset_l)
Case of 
	: ($time_h>=?24:00:00?)
		$time_h:=$time_h-?24:00:00?
		$date_d:=Add to date:C393($date_d; 0; 0; 1)
	: ($time_h<?00:00:00?)
		$time_h:=?24:00:00?-$time_h
		$date_d:=Add to date:C393($date_d; 0; 0; -1)
End case 

return String:C10($date_d; ISO date:K1:8; $time_h)
