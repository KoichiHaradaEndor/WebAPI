/*********************************
* https://developer.mozilla.org/ja/docs/Web/API/Headers
* The Headers class allows you to perform various actions 
* on HTTP request and response headers. 
* These actions include retrieving, setting, adding to, 
* and removing headers from the list of the request's headers.
*********************************/

property _headers : Object
property _seperator : Text

Class constructor()
	
	This:C1470._headers:={}
	This:C1470._seperator:=", "
	
Function append($name_t : Text; $value_t : Text)
	
	If (Length:C16($name_t)=0)
		error_throw({message: "Failed to execute 'append' on 'Headers': Invalid name"})
		return 
	End if 
	
	If (This:C1470.has($name_t)=False:C215)
		This:C1470._headers[$name_t]:=[]
	End if 
	This:C1470._headers[$name_t].push($value_t)
	
Function delete($name_t : Text)
	
	OB REMOVE:C1226(This:C1470._headers; $name_t)
	
Function entries() : Collection
	
	var $entries_c : Collection
	var $key_t : Text
	
	$entries_c:=[]
	For each ($key_t; This:C1470._headers)
		$entries_c.push([$key_t; This:C1470._headers[$key_t].join(This:C1470._seperator)])
	End for each 
	return $entries_c
	
Function forEach($callBack_o : 4D:C1709.Function; $thisArg_o : Object)
	
	var $key_t : Text
	
	If (Count parameters:C259<1)
		error_throw({message: "Failed to execute 'forEach' on 'Headers': at least 1 argument required."})
		return 
	End if 
	
	For each ($key_t; This:C1470._headers)
		If ($thisArg_o=Null:C1517)
			$callBack_o.call(Null:C1517; This:C1470._headers[$key_t].join(This:C1470._seperator); $key_t; This:C1470)
		Else 
			$callBack_o.call($thisArg_o; This:C1470._headers[$key_t].join(This:C1470._seperator); $key_t; This:C1470)
		End if 
	End for each 
	
Function get($name_t : Text) : Text
	
	If (Count parameters:C259<1)
		error_throw({message: "Failed to execute 'get' on 'Headers': 1 argument required."})
		return 
	End if 
	
	If (This:C1470.has($name_t)=False:C215)
		return 
	End if 
	
	return This:C1470._headers[$name_t].join(This:C1470._seperator)
	
Function getSetCookie() : Collection
	
	var $name_t : Text
	
	$name_t:="Set-Cookie"
	If (This:C1470.has($name_t)=False:C215)
		return []
	End if 
	
	return This:C1470._headers[$name_t]
	
Function has($name_t : Text) : Boolean
	
	If (Count parameters:C259=0)
		error_throw({message: "Failed to execute 'has' on 'Headers': at least 1 argument required."})
		return 
	End if 
	
	return (This:C1470._headers[$name_t]#Null:C1517)
	
Function keys() : Collection
	
	return OB Keys:C1719(This:C1470._headers)
	
Function set($name_t : Text; $value_t : Text)
	
	If (Length:C16($name_t)=0)
		error_throw({message: "Failed to execute 'set' on 'Headers': Invalid name"})
		return 
	End if 
	
	This:C1470._headers[$name_t]:=[$value_t]
	
Function values() : Collection
	
	var $values_c : Collection
	var $key_t : Text
	
	$values_c:=[]
	For each ($key_t; This:C1470._headers)
		$values_c.push(This:C1470._headers[$key_t].join(This:C1470._seperator))
	End for each 
	return $values_c
	
Function toObject() : Object
	
	var $headers_o : Object:={}
	var $key_t; $cookie_t : Text
	
	For each ($key_t; This:C1470._headers)
		If ($key_t="Set-Cookie")
			$headers_o[$key_t]:=This:C1470.getSetCookie()
		Else 
			$headers_o[$key_t]:=This:C1470.get($key_t)
		End if 
	End for each 
	
	return $headers_o
	