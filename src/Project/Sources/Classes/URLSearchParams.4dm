/*********************************
* https://developer.mozilla.org/ja/docs/Web/API/URLSearchParams
* The URLSearchParams class defines utility methods
* to work with the query string of a URL.
*********************************/

property _params : Collection
// 同一キーで複数の値を登録できるようにするため
// またキーの並び順を考慮するため (sortメソッドがある)
// コレクションを入れ物にする

Class constructor($options_v : Variant)
	
	var $type_l; $position_l; $valueType_l : Integer
	var $search_t; $entry_t; $key_t; $value_t : Text
	var $entries_c; $entry_c : Collection
	var $entries_o : Object
	
	This:C1470._params:=[]
	
	$type_l:=Value type:C1509($options_v)
	
	If ($type_l=Is text:K8:3)
		// "?foo=1&bar=2"
		$search_t:=$options_v
		
		// 先頭の"?"を取り除く
		If (Position:C15("?"; $search_t; *)=1)
			$search_t:=Substring:C12($search_t; 2)
		End if 
		
		$entries_c:=Split string:C1554($search_t; "&")  // ["foo=1";"bar=2"]
		For each ($entry_t; $entries_c)
			$position_l:=Position:C15("="; $entry_t)
			If ($position_l=0)
				$key_t:=$entry_t
				$value_t:=""
			Else 
				$key_t:=Substring:C12($entry_t; 1; $position_l-1)
				$value_t:=Substring:C12($entry_t; $position_l+1)
			End if 
			This:C1470._params.push({key: decodeURIComponent($key_t); value: decodeURIComponent($value_t)})
		End for each 
		return 
	End if   // ($type_l=Is text)
	
	If ($type_l=Is collection:K8:32)
		// [["foo"; "1"]; ["bar"; "2"]]
		$entries_c:=$options_v
		For each ($entry_c; $entries_c)
			If ($entry_c.length#2)
				error_throw({message: "Failed to construct 'URLSearchParams': Sequence initializer must only contain pair elements"})
				return 
			End if 
			$valueType_l:=Value type:C1509($entry_c[0])
			If ($valueType_l#Is text:K8:3)
				error_throw({message: "Failed to construct 'URLSearchParams': The key value must be string type"})
				return 
			End if 
			$valueType_l:=Value type:C1509($entry_c[1])
			If ($valueType_l#Is text:K8:3)\
				 && ($valueType_l#Is longint:K8:6)\
				 && ($valueType_l#Is real:K8:4)\
				 && ($valueType_l#Is date:K8:7)\
				 && ($valueType_l#Is time:K8:8)\
				 && ($valueType_l#Is boolean:K8:9)\
				 && ($valueType_l#Is object:K8:27)\
				 && ($valueType_l#Is collection:K8:32)
				error_throw({message: "Failed to construct 'URLSearchParams': Unsupported value type"})
				return 
			End if 
			This:C1470._params.push({key: $entry_c[0]; value: $entry_c[1]})
		End for each 
		return 
	End if   // ($type_l=Is collection)
	
	If ($type_l=Is object:K8:27)
		// {foo: "1"; bar: "2"}
		$entries_o:=$options_v
		For each ($key_t; $entries_o)
			$valueType_l:=Value type:C1509($entries_o[$key_t])
			If ($valueType_l#Is text:K8:3)\
				 && ($valueType_l#Is longint:K8:6)\
				 && ($valueType_l#Is real:K8:4)\
				 && ($valueType_l#Is date:K8:7)\
				 && ($valueType_l#Is time:K8:8)\
				 && ($valueType_l#Is boolean:K8:9)\
				 && ($valueType_l#Is object:K8:27)\
				 && ($valueType_l#Is collection:K8:32)
				error_throw({message: "Failed to construct 'URLSearchParams': Unsupported value type"})
				return 
			End if 
			This:C1470._params.push({key: $key_t; value: $entries_o[$key_t]})
		End for each 
		return 
	End if   // ($type_l=Is object)
	
Function get size() : Integer
	
	return This:C1470._params.length
	
Function append($key_t : Text; $value_v : Variant)
	
	var $valueType_l : Integer
	
	If (Count parameters:C259<2)
		error_throw({message: "Failed to execute 'append' on 'URLSearchParams': 2 arguments required."})
		return 
	End if 
	
	$valueType_l:=Value type:C1509($value_v)
	If ($valueType_l#Is text:K8:3)\
		 && ($valueType_l#Is longint:K8:6)\
		 && ($valueType_l#Is real:K8:4)\
		 && ($valueType_l#Is date:K8:7)\
		 && ($valueType_l#Is time:K8:8)\
		 && ($valueType_l#Is boolean:K8:9)\
		 && ($valueType_l#Is object:K8:27)\
		 && ($valueType_l#Is collection:K8:32)
		error_throw({message: "Failed to construct 'URLSearchParams': Unsupported value type"})
		return 
	End if 
	
	This:C1470._params.push({key: $key_t; value: $value_v})
	
Function delete($key_t : Text; $value_v : Variant)
	
	var $indices_c : Collection
	var $index_l; $numParams_l; $valueType_l : Integer
	
	$numParams_l:=Count parameters:C259
	Case of 
		: ($numParams_l=0)
			error_throw({message: "Failed to execute 'delete' on 'URLSearchParams': at least 1 argument required."})
			return 
		: ($numParams_l=1)
			$indices_c:=This:C1470._indices($key_t)
		: ($numParams_l=2)
			$indices_c:=This:C1470._indices($key_t; $value_v)
	End case 
	$indices_c:=$indices_c.reverse()
	For each ($index_l; $indices_c)
		This:C1470._params.remove($index_l)
	End for each 
	
Function entries() : Collection
	
	return This:C1470._params.map(Formula:C1597([$1.value.key; $1.value.value]))
	
Function forEach($callBack_o : 4D:C1709.Function; $thisArg_o : Object)
	
	var $entry_o : Object
	
	If (Count parameters:C259<1)
		error_throw({message: "Failed to execute 'forEach' on 'URLSearchParams': at least 1 argument required."})
		return 
	End if 
	
	For each ($entry_o; This:C1470._params)
		If ($thisArg_o=Null:C1517)
			$callBack_o.call(Null:C1517; $entry_o.value; $entry_o.key; This:C1470)
		Else 
			$callBack_o.call($thisArg_o; $entry_o.value; $entry_o.key; This:C1470)
		End if 
	End for each 
	
Function get($key_t : Text) : Variant
	
	var $result_c : Collection
	
	If (Count parameters:C259<1)
		error_throw({message: "Failed to execute 'get' on 'URLSearchParams': 1 argument required."})
		return 
	End if 
	
	$result_c:=This:C1470._params.query("key === :1"; $key_t)
	If ($result_c.length=0)
		return 
	End if 
	
	return $result_c[0].value
	
Function getAll($key_t : Text) : Collection
	
	var $result_c : Collection
	
	If (Count parameters:C259<1)
		error_throw({message: "Failed to execute 'getAll' on 'URLSearchParams': 1 argument required."})
		return 
	End if 
	
	$result_c:=This:C1470._params.query("key === :1"; $key_t)
	return $result_c.map(Formula:C1597($1.value.value))
	
Function has($key_t : Text; $value_v : Variant) : Boolean
	
	var $indices_c : Collection
	var $valueType_l; $numParams_l : Integer
	
	$numParams_l:=Count parameters:C259
	Case of 
		: ($numParams_l=0)
			error_throw({message: "Failed to execute 'has' on 'URLSearchParams': at least 1 argument required."})
			return 
		: ($numParams_l=1)
			$indices_c:=This:C1470._indices($key_t)
		: ($numParams_l=2)
			$indices_c:=This:C1470._indices($key_t; $value_v)
	End case 
	return ($indices_c.length>0)
	
Function keys() : Collection
	
	return This:C1470._params.map(Formula:C1597($1.value.key))
	
Function set($key_t : Text; $value_v : Variant)
	
	var $valueType_l; $index_l : Integer
	var $indices_c : Collection
	
	If (Count parameters:C259<2)
		error_throw({message: "Failed to execute 'set' on 'URLSearchParams': 2 arguments required."})
		return 
	End if 
	
	$valueType_l:=Value type:C1509($value_v)
	If ($valueType_l#Is text:K8:3)\
		 && ($valueType_l#Is longint:K8:6)\
		 && ($valueType_l#Is real:K8:4)\
		 && ($valueType_l#Is date:K8:7)\
		 && ($valueType_l#Is time:K8:8)\
		 && ($valueType_l#Is boolean:K8:9)\
		 && ($valueType_l#Is object:K8:27)\
		 && ($valueType_l#Is collection:K8:32)
		error_throw({message: "Failed to construct 'URLSearchParams': Unsupported value type"})
		return 
	End if 
	
	$indices_c:=This:C1470._indices($key_t)
	
	// 最初に見つかった要素に値をセット
	If ($indices_c.length=0)
		This:C1470.append($key_t; $value_v)
		return 
	End if 
	This:C1470._params[$indices_c[0]].value:=$value_v
	$indices_c.remove(0)
	
	// それ以外の要素は削除
	If ($indices_c.length=0)
		return 
	End if 
	$indices_c.sort(ck descending:K85:8)
	For each ($index_l; $indices_c)
		This:C1470._params.remove($index_l)
	End for each 
	
Function sort()
	
	This:C1470._params:=This:C1470._params.orderBy("key")
	
Function toString() : Text
	
	var $search_t; $value_t : Text
	var $param_o : Object
	
	$search_t:=""
	For each ($param_o; This:C1470._params)
		$value_t:=This:C1470._toString($param_o.value)
		$search_t+=($search_t="") ? "" : "&"
		$search_t+=encodeURIComponent($param_o.key)+"="+encodeURIComponent($value_t)
	End for each 
	return $search_t
	
Function values() : Collection
	
	return This:C1470._params.map(Formula:C1597($1.value.value))
	
Function _toString($value_v : Variant) : Text
	
/**
* 渡された値を文字列に変換する
*/
	
	var $valueType_l : Integer
	
	$valueType_l:=Value type:C1509($value_v)
	
	Case of 
		: ($valueType_l=Is text:K8:3)
			return $value_v
		: ($valueType_l=Is real:K8:4) || ($valueType_l=Is longint:K8:6)
			return String:C10($value_v)
		: ($valueType_l=Is boolean:K8:9)
			return String:C10($value_v)
		: ($valueType_l=Is date:K8:7)
			return String:C10($value_v; "yyyy-MM-dd")
		: ($valueType_l=Is time:K8:8)
			return String:C10($value_v; "HH:mm:ss")
		: ($valueType_l=Is object:K8:27)
			return String:C10(JSON Stringify:C1217($value_v))
		: ($valueType_l=Is collection:K8:32)
			return String:C10(JSON Stringify:C1217($value_v))
		Else 
			error_throw({message: "Failed to construct 'URLSearchParams': Unsupported value type"})
			return 
	End case 
	
Function _indices($key_t : Text; $value_v : Variant) : Collection
	
/**
* _params コレクション内を key もしくは key と　value の組み合わせで検索し、
* 一致するインデックスを返す
*/
	
	var $numParams_l; $valueType_l : Integer
	var $indices_c : Collection
	
	$numParams_l:=Count parameters:C259
	Case of 
		: ($numParams_l=0)
			error_throw({message: "Failed to execute '_indices': at least 1 argument required."})
			return 
		: ($numParams_l=1)
			$indices_c:=This:C1470._params.indices("key === :1"; $key_t)
		: ($numParams_l=2)
			$valueType_l:=Value type:C1509($value_v)
			If ($valueType_l#Is text:K8:3)\
				 && ($valueType_l#Is longint:K8:6)\
				 && ($valueType_l#Is real:K8:4)\
				 && ($valueType_l#Is date:K8:7)\
				 && ($valueType_l#Is time:K8:8)\
				 && ($valueType_l#Is boolean:K8:9)
				error_throw({message: "Unsupported value type"})
				return 
			End if 
			$indices_c:=This:C1470._params.indices("key === :1 AND value === :2"; $key_t; $value_v)
	End case 
	
	return $indices_c
	