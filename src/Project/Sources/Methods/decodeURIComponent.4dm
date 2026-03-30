//%attributes = {"invisible":true,"preemptive":"capable"}
/**
* This method is used to decode a text encoded with encodeURIComponent.
*/

#DECLARE($toDecode_t : Text) : Text

var $length_l; $i; $upper_l; $lower_l; $charCode_l : Integer
var $decoded_x; $aChar_x : Blob
var $aChar_t; $decodedText_t : Text

SET BLOB SIZE:C606($decoded_x; 0)
$length_l:=Length:C16($toDecode_t)
For ($i; 1; $length_l)
	
	$aChar_t:=$toDecode_t[[$i]]
	Case of 
		: ($aChar_t#"%")
			CONVERT FROM TEXT:C1011($aChar_t; "utf-8"; $aChar_x)
			COPY BLOB:C558($aChar_x; $decoded_x; 0; BLOB size:C605($decoded_x); BLOB size:C605($aChar_x))
		: ($i>($length_l-2))
			// if there are not at least 2 characters after the current position
			// it cannot be %xx
		Else   // ($aChar_t="%")
			$charCode_l:=Num:C11($toDecode_t[[$i+1]]+$toDecode_t[[$i+2]]; 16)
			INSERT IN BLOB:C559($decoded_x; BLOB size:C605($decoded_x); 1; $charCode_l)
			$i+=2
	End case 
	
End for 

$decodedText_t:=Convert to text:C1012($decoded_x; "utf-8")
return $decodedText_t
