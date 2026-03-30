property _protocol : Text  // 最後の ':' までを含め、'//' を含まない、URL 中のプロトコルスキームの入った文字列
property _username : Text  // ドメイン名の前に指定されたユーザー名の入った文字列
property _password : Text  // ドメイン名の前に指定されたパスワードの入った文字列
property _hostname : Text  // ホスト名が入った文字列
property _port : Text  // URL のポート番号の入った文字列
property _directories : Collection  // ワーキングディレクトリまでの各ディレクトリ名を要素に持つコレクション
property _resource : Text  // リソース (ファイル) 名
property _searchParams : cs:C1710.URLSearchParams  // 検索文字列を解析したURLSearchParamsオブジェクト
property _hash : Text  // 先頭の '#' を含む、フラグメント識別子の入った文字列

Class constructor()
	
	This:C1470._protocol:=""
	This:C1470._username:=""
	This:C1470._password:=""
	This:C1470._hostname:=""
	This:C1470._port:=""
	This:C1470._directories:=[]
	This:C1470._resource:=""
	This:C1470._searchParams:=cs:C1710.URLSearchParams.new()
	This:C1470._hash:=""
	
	//MARK:- protocol
Function get protocol() : Text
	return This:C1470._protocol
	
Function set protocol($protocol_t : Text)
	This:C1470._protocol:=$protocol_t
	
	//MARK:- credential
Function get username() : Text
	return encodeURIComponent(This:C1470._username)
	
Function set username($username_t : Text)
	This:C1470._username:=decodeURIComponent($username_t)
	
Function get password() : Text
	return encodeURIComponent(This:C1470._password)
	
Function set password($password_t : Text)
	This:C1470._password:=decodeURIComponent($password_t)
	
Function get credential() : Text
	If (Length:C16(This:C1470._username)=0) && (Length:C16(This:C1470._password)=0)
		return ""
	End if 
	return This:C1470.username+":"+This:C1470.password+"@"  // エンコード済
	
	//MARK:- host
Function get hostname() : Text
	return This:C1470._hostname
	
Function set hostname($hostname_t : Text)
	This:C1470._hostname:=$hostname_t
	
Function get port() : Text
	Case of 
		: (This:C1470._protocol="http:") && (This:C1470._port="80")
			return ""
		: (This:C1470._protocol="https:") && (This:C1470._port="443")
			return ""
		Else 
			return This:C1470._port
	End case 
	
Function set port($port_t : Text)
	This:C1470._port:=$port_t
	
Function get host() : Text
	return This:C1470.hostname+(This:C1470.port="" ? "" : ":"+This:C1470.port)
	
	//MARK:- pathname
Function get directories() : Collection
	
	var $directory_t : Text
	var $directories_c : Collection:=[]
	
	$directories_c:=[]
	For each ($directory_t; This:C1470._directories)
		$directories_c.push(encodeURIComponent($directory_t))
	End for each 
	return $directories_c
	
Function set directories($directories_c : Collection)
	
	var $i : Integer
	
	For ($i; 0; $directories_c.length-1)
		$directories_c[$i]:=decodeURIComponent($directories_c[$i])
	End for 
	This:C1470._directories:=$directories_c
	
Function get resource() : Text
	return encodeURIComponent(This:C1470._resource)
	
Function set resource($resource_t : Text)
	This:C1470._resource:=decodeURIComponent($resource_t)
	
Function get pathname() : Text
	
	var $pathname_t : Text
	
	If (This:C1470._directories.length=0)
		$pathname_t:="/"
	Else 
		$pathname_t:=This:C1470.directories.join("/")
	End if 
	$pathname_t+=(Length:C16(This:C1470._resource)=0) ? "" : This:C1470.resource  // エンコード済
	
	return $pathname_t
	
Function set pathname($pathname_t : Text)
	
	var $position_l : Integer
	var $pathname_c : Collection
	
	// ? か # が見つかれば、その前までが pathname
	$position_l:=Position:C15("?"; $pathname_t; *)
	If ($position_l=0)
		$position_l:=Position:C15("#"; $pathname_t; *)
	End if 
	If ($position_l>0)
		$pathname_t:=Substring:C12($pathname_t; 1; $position_l-1)
	End if 
	
	If (Position:C15("/"; $pathname_t; *)#1)  // パス名が/で始まっていなければ追加する
		$pathname_t:="/"+$pathname_t
	End if 
	$pathname_c:=Split string:C1554($pathname_t; "/")
	// "/" => [""; ""]
	// "/foo" => [""; "foo"]
	// "/foo/" => [""; "foo"; ""]
	
	If (Length:C16($pathname_c[$pathname_c.length-1])=0)  // 最後の要素が空文字ならパス名はディレクトリ
		This:C1470.resource:=""  // リソース名は空
	Else   // パス名はリソースなので、最後の要素をresourceにセット
		This:C1470.resource:=$pathname_c[$pathname_c.length-1]
		$pathname_c[$pathname_c.length-1]:=""
	End if 
	
	This:C1470.directories:=$pathname_c
	
	
	//MARK:- search
Function get searchParams() : cs:C1710.URLSearchParams
	return This:C1470._searchParams
	
Function get search() : Text
	
	var $search_t : Text:=(This:C1470._searchParams=Null:C1517) ? "" : This:C1470._searchParams.toString()
	return (Length:C16($search_t)=0) ? "" : "?"+$search_t
	
Function set search($search_t : Text)
	This:C1470._searchParams:=cs:C1710.URLSearchParams.new($search_t)
	
	//MARK:- hash
Function get hash() : Text
	If (Length:C16(This:C1470._hash)=0)
		return ""
	Else 
		return "#"+encodeURIComponent(Substring:C12(This:C1470._hash; 2))
	End if 
	
Function set hash($hash_t : Text)
	If (Length:C16($hash_t)=0)
		This:C1470._hash:=""
	Else 
		// 先頭の#以外をデコード
		This:C1470._hash:="#"+decodeURIComponent(Substring:C12($hash_t; 2))
	End if 
	