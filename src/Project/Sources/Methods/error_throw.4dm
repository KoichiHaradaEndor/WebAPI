//%attributes = {"invisible":true,"preemptive":"capable"}
/**
* 引数で渡されたエラーオブジェクトを今までのエラースタックに追加してスローする。
*/

#DECLARE($error_v : Variant)

var $errors_c : Collection
var $error_o : Object
var $valueType_l : Integer

$valueType_l:=Value type:C1509($error_v)
Case of 
	: ($valueType_l=Is null:K8:31)
		$errors_c:=Last errors:C1799 || []
	: ($valueType_l=Is object:K8:27)
		$errors_c:=Last errors:C1799 || []
		$errors_c.push($error_v)
	: ($valueType_l=Is collection:K8:32)
		$errors_c:=$error_v
	Else 
		$errors_c:=[]
End case 

For each ($error_o; $errors_c)
	$error_o.deferred:=True:C214
	throw:C1805($error_o)
End for each 
