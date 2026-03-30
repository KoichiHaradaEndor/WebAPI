/*
* https://developer.mozilla.org/ja/docs/Web/API/URL
*
*  hash : Text URL中'#' に続く、フラグメント識別子の入った文字列
*  host : Text ホスト名、およびポートが指定されている場合は':'とポート番号の入った文字列
*  hostname : Text ホスト名が入った文字列
*  href : Text URL 全体の入った文字列
*  origin : Text スキーム、ホスト名、およびポート番号の入った文字列 (読取専用)
*  password : Text ドメイン名の前に指定されたパスワードの入った文字列
*  pathname : Text 先頭の '/' に続く URL のパス部文字列、ただしクエリ文字列やフラグメントは含まない
*  port : Text URL のポート番号の入った文字列
*  protocol : Text 最後の ':' までを含め、'//' を含まない、URL 中のプロトコルスキームの入った文字列
*  search : Text 先頭の '?' を含む、URL 引数を示す文字列
*  searchParams : cs.URLSearchParams search で見つかった個々のクエリー引数にアクセスするために使用できる URLSearchParams オブジェクト
*  username : Text ドメイン名の前に指定されたユーザー名の入った文字列
*/

property _parsedURL : cs:C1710._ParsedURL

Class constructor($url_t : Text; $base_v : Variant)
	
	var $numParams_l; $valueType_l : Integer
	var $base_t; $targetUrl_t : Text
	
	$numParams_l:=Count parameters:C259
	
	If ($numParams_l<1)
		error_throw({message: "Failed to construct 'URL': at least 1 argument required."})
		return 
	End if 
	
	If ($numParams_l>=2)
		$valueType_l:=Value type:C1509($base_v)
		Case of 
			: ($valueType_l=Is text:K8:3)
				$base_t:=$base_v
			: ($valueType_l=Is object:K8:27) && (OB Instance of:C1731($base_v; cs:C1710.URL))
				$base_t:=$base_v.href
			Else 
				error_throw({message: "Failed to construct 'URL': Invalid base URL"})
				return 
		End case 
	End if 
	
	// base urlが渡されていれば、base urlとurlを合成
	// base urlが渡されていなければ url を解析
	Try
		$targetUrl_t:=(Length:C16($base_t)>0) ? This:C1470._resolve($url_t; $base_t) : $url_t
		This:C1470._parsedURL:=This:C1470._parse($targetUrl_t)
	Catch
		error_throw({message: "Failed to construct 'URL': Invalid URL"})
		return 
	End try
	
	//MARK:- properties
	
	//MARK: hash
Function get hash() : Text
	return This:C1470._parsedURL.hash
	
Function set hash($hash_t : Text)
	This:C1470._parsedURL.hash:=$hash_t
	
	//MARK: host
Function get host() : Text
	// ホスト名、およびポートが指定されている場合は':'とポート番号の入った文字列
	return This:C1470._parsedURL.host
	
Function set host($host_t : Text)
	// hostはhostname{:port} の形式
	
	var $position_l : Integer
	var $hostname_t; $port_t; $pattern_t : Text
	
	$position_l:=Position:C15(":"; $host_t)
	If ($position_l=0)
		$hostname_t:=$host_t
		$port_t:=""
	Else 
		$hostname_t:=Substring:C12($host_t; 1; $position_l-1)
		$port_t:=Substring:C12($host_t; $position_l+1)
	End if 
	
	This:C1470._parsedURL.hostname:=$hostname_t || This:C1470._parsedURL.hostname
	This:C1470._parsedURL.port:=$port_t || This:C1470._parsedURL.port
	
	//MARK: hostname
Function get hostname() : Text
	return This:C1470._parsedURL.hostname
	
Function set hostname($hostname_t : Text)
	This:C1470._parsedURL.hostname:=$hostname_t || This:C1470._parsedURL.hostname
	
	//MARK: href
Function get href() : Text
	// URL 全体の入った文字列
	var $url_t : Text
	
	$url_t:=This:C1470._parsedURL.protocol+"//"
	$url_t+=This:C1470._parsedURL.credential
	$url_t+=This:C1470._parsedURL.host
	$url_t+=This:C1470._parsedURL.pathname
	$url_t+=This:C1470._parsedURL.search
	$url_t+=This:C1470._parsedURL.hash
	return $url_t
	
Function set href($href_t : Text)
	
	Try
		This:C1470._parsedURL:=This:C1470._parse($href_t)
	Catch
		error_throw({message: "Failed to set the 'href' property on 'URL': Invalid URL"})
		return 
	End try
	
	//MARK: origin
Function get origin() : Text
	var $url_t : Text
	
	$url_t:=This:C1470._parsedURL.protocol+"//"
	$url_t+=This:C1470._parsedURL.host
	return $url_t
	
	//MARK: password
Function get password() : Text
	return This:C1470._parsedURL.password
	
Function set password($password_t : Text)
	This:C1470._parsedURL.password:=$password_t
	
	//MARK: pathname
Function get pathname() : Text
	return This:C1470._parsedURL.pathname
	
Function set pathname($pathname_t : Text)
	This:C1470._parsedURL.pathname:=$pathname_t
	
	//MARK: port
Function get port() : Text
	return This:C1470._parsedURL.port
	
Function set port($port_t : Text)
	This:C1470._parsedURL.hostname:=$port_t
	
	//MARK: protocol
Function get protocol() : Text
	return This:C1470._parsedURL.protocol
	
Function set protocol($protocol_t : Text)
	This:C1470._parsedURL.protocol:=$protocol_t
	
	//MARK: search
Function get search() : Text
	return This:C1470._parsedURL.search
	
Function set search($search_t : Text)
	This:C1470._parsedURL.search:=$search_t
	
	//MARK: searchParams
Function get searchParams() : cs:C1710.URLSearchParams
	return This:C1470._parsedURL.searchParams
	
	//MARK: username
Function get username() : Text
	return This:C1470._parsedURL.username
	
Function set username($username_t : Text)
	This:C1470._parsedURL.username:=$username_t
	
	//MARK:- method
	
	//MARK: toString
Function toString() : Text
	return This:C1470.href
	
	//MARK:- Utility
	
Function _parse($url_t : Text) : cs:C1710._ParsedURL
	
/**
* 与えられたURLを解析し、各コンポーネントに分解する。
* .protocol : Text 最後の ':' までを含め、'//' を含まない、URL 中のプロトコルスキームの入った文字列
* .username : Text ドメイン名の前に指定されたユーザー名の入った文字列
* .password : Text ドメイン名の前に指定されたパスワードの入った文字列
* .hostname : Text ホスト名が入った文字列
* .port : Text URL のポート番号の入った文字列
* .directories : Collection ワーキングディレクトリまでの各ディレクトリ名を要素に持つコレクション
* .resource : Text リソース (ファイル) 名
* .searchParams : cs.URLSearchParams 検索文字列を解析したURLSearchParamsオブジェクト
* .hash : Text 先頭の '#' を含む、フラグメント識別子の入った文字列
* protocol//username:password@hostname:portdirectoriesresourcesearchParamshash
*/
	
	var $protocolPattern_t : Text:="([^:]+:)"
	var $credentialPattern_t : Text:="([^@]*@)*"
	var $hostnamePattern_t : Text:="([^/:#?]+)"
	var $portPattern_t : Text:="(:\\d*)*"
	var $pathnamePattern_t : Text:="(/[^#\\?]*)*"
	var $searchPattern_t : Text:="(\\?[^#]*)*"
	var $hashPattern_t : Text:="(#.*)*"
	
	var $parsedURL_o : cs:C1710._ParsedURL:=cs:C1710._ParsedURL.new()
	
	var $pattern_t; $credential_t; $pathname_t; $search_t; $port_t : Text
	var $pathname_c : Collection
	var $position_l; $i; $numParams_l : Integer
	var $matched_b : Boolean
	
	$numParams_l:=Count parameters:C259
	If ($numParams_l<1)
		error_throw({message: "Failed to parse: at least 1 argument required."})
		return 
	End if 
	
	$pattern_t:="^"+$protocolPattern_t+"//"+$credentialPattern_t+$hostnamePattern_t
	$pattern_t+=$portPattern_t+$pathnamePattern_t+$searchPattern_t+$hashPattern_t+"$"
	
	ARRAY LONGINT:C221($positions_al; 0)
	ARRAY LONGINT:C221($lengths_al; 0)
	$matched_b:=Match regex:C1019($pattern_t; $url_t; 1; $positions_al; $lengths_al)
	
	If ($matched_b=False:C215)
		error_throw({message: "Failed to construct 'URL': Invalid URL"})
		return 
	End if 
	
	//MARK: 分解
	
	// protocol : 最後の ':' までを含め、'//' を含まない、URL 中のプロトコルスキームの入った文字列
	$parsedURL_o.protocol:=Substring:C12($url_t; $positions_al{1}; $lengths_al{1})  // ex. "https:"
	
	// username : ドメイン名の前に指定されたユーザー名の入った文字列
	// password : ドメイン名の前に指定されたパスワードの入った文字列
	$credential_t:=Substring:C12($url_t; $positions_al{2}; $lengths_al{2}-1)  // 最後の@を取り除く
	$position_l:=Position:C15(":"; $credential_t; *)
	If ($position_l=0)
		// ":"がなければすべてユーザー名
		$parsedURL_o.username:=$credential_t
		$parsedURL_o.password:=""
	Else 
		$parsedURL_o.username:=Substring:C12($credential_t; 1; $position_l-1)
		$parsedURL_o.password:=Substring:C12($credential_t; $position_l+1)
	End if 
	
	// hostname : ホスト名が入った文字列
	$parsedURL_o.hostname:=Substring:C12($url_t; $positions_al{3}; $lengths_al{3})
	
	// port : URL のポート番号の入った文字列
	$parsedURL_o.port:=Substring:C12($url_t; $positions_al{4}+1; $lengths_al{4}-1)  // 先頭の:を取り除く
	
	// directories : Collection ワーキングディレクトリまでの各ディレクトリ名を要素に持つコレクション
	// resource : Text リソース名
	$parsedURL_o.pathname:=Substring:C12($url_t; $positions_al{5}; $lengths_al{5})
	
	// searchParams : 検索文字列を解析したURLSearchParamsオブジェクト
	$parsedURL_o.search:=Substring:C12($url_t; $positions_al{6}; $lengths_al{6})
	
	// hash : 先頭の '#' を含む、フラグメント識別子の入った文字列
	$parsedURL_o.hash:=Substring:C12($url_t; $positions_al{7}; $lengths_al{7})
	
	return $parsedURL_o
	
Function _resolve($url_t; $base_t) : Text
	
	var $base_o : cs:C1710._ParsedURL
	var $errors_c; $urlDirectories_c; $baseDirectories_c : Collection
	var $targetUrl_t; $pathname_t; $urlDirectory_t; $searchHash_t; $resource_t : Text
	var $position_l : Integer
	
	Try
		$base_o:=This:C1470._parse($base_t)
	Catch
		error_throw()
		return 
	End try
	
	Case of 
		: (Length:C16($url_t)=0)
			// urlが空の場合はbase urlからhashのみ取り除く
			$targetUrl_t:=$base_o.protocol+"//"
			$targetUrl_t+=$base_o.credential
			$targetUrl_t+=$base_o.host
			$targetUrl_t+=$base_o.pathname
			$targetUrl_t+=$base_o.search
			
		: (Position:C15("/"; $url_t; *)=1)
			// urlが / で始まっていれば絶対パスなので、base urlのパス部以下を入れ替え
			$targetUrl_t:=$base_o.protocol+"//"
			$targetUrl_t+=$base_o.credential
			$targetUrl_t+=$base_o.host
			$targetUrl_t+=$url_t
			
			// url は相対パスなので directories と合成
		Else 
			
			// ./ や ../ を処理する
			// ? か # が見つかれば、その前までが pathname
			$position_l:=Position:C15("?"; $url_t; *)
			If ($position_l=0)
				$position_l:=Position:C15("#"; $url_t; *)
			End if 
			If ($position_l=0)
				$pathname_t:=$url_t
				$searchHash_t:=""
			Else 
				$pathname_t:=Substring:C12($url_t; 1; $position_l-1)
				$searchHash_t:=Substring:C12($url_t; $position_l)
			End if 
			$urlDirectories_c:=Split string:C1554($pathname_t; "/")
			
			// 相対パスなので第一要素は空でない
			// 最後の要素が空文字でなければそれはリソース名
			If (Length:C16($urlDirectories_c[$urlDirectories_c.length-1])=0)
				$resource_t:=""
			Else   // 最後の要素が空ならディレクトリ
				$resource_t:=$urlDirectories_c[$urlDirectories_c.length-1]
			End if 
			$urlDirectories_c.remove($urlDirectories_c.length-1)
			
			$baseDirectories_c:=$base_o.directories.copy()
			For each ($urlDirectory_t; $urlDirectories_c)
				Case of 
					: ($urlDirectory_t=".")
						
					: ($urlDirectory_t="..")
						// "/" で[""; ""]だから、baseのdirectories要素数が2より小さくなることはない
						If ($baseDirectories_c.length>2)
							$baseDirectories_c:=$baseDirectories_c.remove($baseDirectories_c.length-2)
						End if 
					Else 
						$baseDirectories_c.insert($baseDirectories_c.length-1; $urlDirectory_t)
				End case 
			End for each 
			
			$targetUrl_t:=$base_o.protocol+"//"
			$targetUrl_t+=$base_o.credential
			$targetUrl_t+=$base_o.host
			If ($baseDirectories_c.length=0)
				$targetUrl_t+="/"
			Else 
				$targetUrl_t+=$baseDirectories_c.join("/")
			End if 
			$targetUrl_t+=$resource_t
			$targetUrl_t+=$searchHash_t
			
	End case 
	
	return $targetUrl_t
	