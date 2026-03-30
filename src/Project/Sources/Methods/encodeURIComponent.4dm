//%attributes = {"invisible":true,"preemptive":"capable"}
/**
* https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/encodeURIComponent
*/

#DECLARE($toEncode_t : Text; $exclude_c : Collection) : Text

var $encoded_t; $aChar_t; $notEscape_t; $exclude_t : Text
var $toEncode_c : Collection
var $utf8Code_x : Blob
var $i : Integer

$encoded_t:=""
$notEscape_t:="[A-Z|a-z|0-9|\\-|_|\\.|!|~|\\*|'|\\(|\\)"
If ($exclude_c.length>0)
	$exclude_t:="|"+$exclude_c.join("|")
	$notEscape_t+=$exclude_t
End if 
$notEscape_t+="]"

$toEncode_c:=Split string:C1554($toEncode_t; "")
For each ($aChar_t; $toEncode_c)
	
	If (Match regex:C1019($notEscape_t; $aChar_t; 1)=False:C215)
		
		CONVERT FROM TEXT:C1011($aChar_t; "UTF-8"; $utf8Code_x)
		$aChar_t:=""
		For ($i; 0; BLOB size:C605($utf8Code_x)-1)
			$aChar_t:=$aChar_t+"%"+Uppercase:C13(String:C10($utf8Code_x{$i}; 16))
		End for 
		
	End if 
	
	$encoded_t+=$aChar_t
	
End for each 

return $encoded_t
