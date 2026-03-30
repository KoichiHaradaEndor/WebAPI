//%attributes = {"invisible":true,"preemptive":"capable"}
/**
* ローカルの時差を秒数で返す
*/

#DECLARE() : Integer

var $localDate_t; $gmtDate_t; $gmtTime_t; $isoDateGmt_t : Text
var $current_d : Date
var $offset_l : Integer

$current_d:=Current date:C33
$localDate_t:=Substring:C12(String:C10($current_d; ISO date:K1:8); 1; 10)

$isoDateGmt_t:=String:C10($current_d; ISO date GMT:K1:10)
$gmtDate_t:=Substring:C12($isoDateGmt_t; 1; 10)
$gmtTime_t:=Substring:C12($isoDateGmt_t; 12; 8)
If ($gmtDate_t=$localDate_t)
	// - time
	$offset_l:=-(Time:C179($gmtTime_t)+0)
Else 
	// + time
	$offset_l:=?24:00:00?-Time:C179($gmtTime_t)
End if 

return $offset_l
