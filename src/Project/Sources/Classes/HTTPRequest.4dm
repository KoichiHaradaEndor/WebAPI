/**
* HTTPRequest を行う基底クラス
*/

Class constructor
	
Function fetch($url_v : Variant; $args_o : Object; $waitSec_l : Integer) : Object
	
/**
* 戻り値オブジェクト構造
* body: Variant; 
* headers: Object; 
* status: Integer; 
* statusText: Text; 
* rawHeaders: Object
*/
	
	var $url_t : Text
	var $options_o : Object
	var $valueType_l : Integer
	
	var $headers_o : Object
	var $cookies_c : Collection
	var $cookie_t : Text
	
	var $url_o : cs:C1710.URL
	var $request_o : 4D:C1709.HTTPRequest
	
	$valueType_l:=Value type:C1509($url_v)
	Case of 
		: ($valueType_l=Is text:K8:3)
			$url_t:=$url_v
			$url_o:=cs:C1710.URL.new($url_t)
		: (($valueType_l=Is object:K8:27) && (OB Instance of:C1731($url_v; cs:C1710.URL)))
			$url_o:=$url_v
			$url_t:=$url_o.href
	End case 
	
	$options_o:={}
	If ($args_o.agent#Null:C1517)
		$options_o.agent:=$args_o.agent
	End if 
	$options_o.automaticRedirections:=$args_o.automaticRedirections || True:C214
	If ($args_o.body#Null:C1517)
		$options_o.body:=$args_o.body
	End if 
	If ($args_o.certificatesFolder#Null:C1517)
		$options_o.certificatesFolder:=$args_o.certificatesFolder
	End if 
	$options_o.dataType:=$args_o.dataType || "auto"
	$options_o.decodeData:=$args_o.decodeData || False:C215
	$options_o.encoding:=$args_o.encoding || "UTF-8"
	Case of 
		: ($args_o.headers=Null:C1517) || (Value type:C1509($args_o.headers)#Is object:K8:27)
			$options_o.headers:={}
		: (OB Instance of:C1731($args_o.headers; cs:C1710.Headers))
			$options_o.headers:=$args_o.headers.toObject()
		Else 
			$options_o.headers:=$args_o.headers
	End case 
	$options_o.method:=$args_o.method || HTTP GET method:K71:1
	$options_o.minTLSVersion:=$args_o.minTLSVersion || "TLSv1_2"
	If ($args_o.onData#Null:C1517)
		$options_o.onData:=$args_o.onData
	End if 
	If ($args_o.onError#Null:C1517)
		$options_o.onError:=$args_o.onError
	End if 
	If ($args_o.onHeaders#Null:C1517)
		$options_o.onHeaders:=$args_o.onHeaders
	End if 
	If ($args_o.onResponse#Null:C1517)
		$options_o.onResponse:=$args_o.onResponse
	End if 
	If ($args_o.onTerminate#Null:C1517)
		$options_o.onTerminate:=$args_o.onTerminate
	End if 
	$options_o.protocol:=$args_o.protocol || "auto"
	If ($args_o.proxyAuthentication#Null:C1517)
		$options_o.proxyAuthentication:=$args_o.proxyAuthentication
	End if 
	If ($args_o.serverAuthentication#Null:C1517)
		$options_o.serverAuthentication:=$args_o.serverAuthentication || Null:C1517
	End if 
	$options_o.returnResponseBody:=$args_o.returnResponseBody || True:C214
	If ($args_o.timeout#Null:C1517)
		$options_o.timeout:=$args_o.timeout
	End if 
	$options_o.validateTLSCertificate:=$args_o.validateTLSCertificate || True:C214
	
	// Cookie
	$cookie_t:=cs:C1710.CookieStore.me.toString($url_o)
	If ($cookie_t#"")
		$options_o.headers["Cookie"]:=$options_o.headers["Cookie"] || ""
		$cookies_c:=Split string:C1554($options_o.headers["Cookie"]; ";"; sk ignore empty strings:K86:1+sk trim spaces:K86:2)
		$cookies_c.push($cookie_t)
		$options_o.headers["Cookie"]:=$cookies_c.join("; ")
	End if 
	
	$request_o:=4D:C1709.HTTPRequest.new($url_t; $options_o)
	If ($waitSec_l=0)
		$request_o.wait()
	Else 
		$request_o.wait($waitSec_l)  // waits for the response max $waitSec_l sec.
	End if 
	
	// リクエストが成立しなかった
	If (($request_o.errors#Null:C1517) && ($request_o.errors.length>0))
		error_throw($request_o.errors)
		return 
	End if 
	
	If (($request_o.response.status>=200) && ($request_o.response.status<300))
		
		// Cookie
		$headers_o:=$request_o.response.headers
		$valueType_l:=Value type:C1509($headers_o["set-cookie"])
		Case of 
			: ($valueType_l=Is text:K8:3)
				cs:C1710.CookieStore.me.set($headers_o["set-cookie"]; $url_o)
				
			: ($valueType_l=Is collection:K8:32)
				For each ($cookie_t; $headers_o["set-cookie"])
					cs:C1710.CookieStore.me.set($cookie_t; $url_o)
				End for each 
				
		End case 
		
	End if 
	
	return $request_o.response
	