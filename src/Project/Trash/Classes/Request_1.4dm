property _url : cs:C1710.URL
property _agent : 4D:C1709.HTTPAgent
property _automaticRedirections : Boolean
property _body : Variant
property _certificatesFolder : 4D:C1709.Folder
property _dataType : Text
property _decodeData : Boolean
property _encoding : Text
property _headers : cs:C1710.Headers
property _method : Text
property _minTLSVersion : Text
property _protocol : Text
property _proxyAuthentication : Object
property _returnResponseBody : Boolean
property _serverAuthentication : Object
property _storeCertificateName : Text
property _timeout : Real
property _validateTLSCertificate : Boolean
property _onData : 4D:C1709.Function
property _onError : 4D:C1709.Function
property _onHeaders : 4D:C1709.Function
property _onResponse : 4D:C1709.Function
property _onTerminate : 4D:C1709.Function

Class constructor($input_v : Variant; $options_o : Object)
	
	var $numParams_l : Integer:=Count parameters:C259
	var $valueType_l : Integer
	var $url_o : cs:C1710.URL
	
	If ($numParams_l=0)
		error_throw({message: "Failed to construct 'Request': 1 argument required, but only 0 present."})
		return 
	End if 
	
	//MARK:- Input
	
	//MARK: URL
	$valueType_l:=Value type:C1509($input_v)
	Case of 
		: ($valueType_l=Is text:K8:3)
			Try
				$url_o:=cs:C1710.URL.new($input_v)
			Catch
				error_throw()
				return 
			End try
		: ($valueType_l=Is object:K8:27) && (OB Instance of:C1731($input_v; cs:C1710.URL))
			$url_o:=$input_v
		Else 
			error_throw({message: "Invalid input for Request constructor"})
			return 
	End case 
	
	This:C1470._url:=$url_o
	
	//MARK:- Options
	If ($numParams_l<2)
		return 
	End if 
	
	This:C1470.method:=$options_o.method || HTTP GET method:K71:1  // "Method" must be set before "Body".
	
	This:C1470.agent:=$options_o.agent || Null:C1517
	This:C1470.automaticRedirections:=$options_o.automaticRedirections || True:C214
	This:C1470.body:=$options_o.body || Null:C1517
	This:C1470.certificatesFolder:=$options_o.certificatesFolder || Null:C1517
	This:C1470.dataType:=$options_o.dataType || "auto"
	This:C1470.decodeData:=$options_o.decodeData || False:C215
	This:C1470.encoding:=$options_o.encoding || "UTF-8"
	This:C1470.headers:=$options_o.headers || cs:C1710.Headers.new()
	This:C1470.minTLSVersion:=$options_o.minTLSVersion || "TLSv1_2"
	This:C1470.protocol:=$options_o.protocol || "auto"
	This:C1470.proxyAuthentication:=$options_o.proxyAuthentication || Null:C1517
	This:C1470.returnResponseBody:=$options_o.returnResponseBody || True:C214
	This:C1470.serverAuthentication:=$options_o.serverAuthentication || Null:C1517
	This:C1470.storeCertificateName:=$options_o.storeCertificateName || Null:C1517
	This:C1470.timeout:=$options_o.timeout || Null:C1517
	This:C1470.validateTLSCertificate:=$options_o.validateTLSCertificate || True:C214
	
	This:C1470.onData:=$options_o.onData || Null:C1517
	This:C1470.onError:=$options_o.onError || Null:C1517
	This:C1470.onHeaders:=$options_o.onHeaders || Null:C1517
	This:C1470.onResponse:=$options_o.onResponse || Null:C1517
	This:C1470.onTerminate:=$options_o.onTerminate || Null:C1517
	
	//MARK:- Agent
Function get agent() : 4D:C1709.HTTPAgent
	return This:C1470._agent
	
Function set agent($agent_o : 4D:C1709.HTTPAgent)
	This:C1470._agent:=$agent_o
	
	//MARK:- Automatic Redirections
Function get automaticRedirections() : Boolean
	return This:C1470._automaticRedirections
	
Function set automaticRedirections($autoRedirect_b : Boolean)
	This:C1470._automaticRedirections:=$autoRedirect_b
	
	//MARK:- Body
Function get body() : Variant
	If (This:C1470._method=HTTP GET method:K71:1) || (This:C1470._method=HTTP HEAD method:K71:3)
		return 
	Else 
		return This:C1470._body
	End if 
	
Function set body($body_v : Variant)
	var $valueType_l : Integer
	
	$valueType_l:=Value type:C1509($folder_v)
	If ($valueType_l#Is text:K8:3) && ($valueType_l#Is BLOB:K8:12) && ($valueType_l#Is object:K8:27)
		error_throw({message: "Invalid argument type. Text, Blob or Object type is expected."})
		return 
	End if 
	
	// GETまたはHEADメソッドではbodyはNull
	If (This:C1470._method=HTTP GET method:K71:1) || (This:C1470._method=HTTP HEAD method:K71:3)
		This:C1470._body:=Null:C1517
	Else 
		This:C1470._body:=$body_v
	End if 
	
	//MARK:- Certificates Folder
Function get certificatesFolder() : 4D:C1709.Folder
	return This:C1470._certificatesFolder
	
Function set certificatesFolder($folder_o : 4D:C1709.Folder)
	This:C1470._certificatesFolder:=$folder_o
	
	//MARK:- Data Type
	// レスポンス本文のデータ型
	// "text", "blob", "object", または "auto"
Function get dataType() : Text
	return This:C1470._dataType
	
Function set dataType($dataType_t : Text)
	If ($dataType_t#"text") && ($dataType_t#"blob") && ($dataType_t#"object") && ($dataType_t#"auto")
		error_throw({message: "Invalid dataType. \"text\", \"blob\", \"object\" or \"auto\" is expected."})
		return 
	End if 
	This:C1470._dataType:=$dataType_t || "auto"
	
	//MARK:- Decode Data
Function get decodeData() : Boolean
	return This:C1470._decodeData
	
Function set decodeData($decodeData_b : Boolean)
	This:C1470._decodeData:=$decodeData_b
	
	//MARK:- Encoding
	// リクエストbodyのエンコーディング
Function get encoding() : Text
	return This:C1470._encoding
	
Function set encoding($encoding_t : Text)
	This:C1470._encoding:=$encoding_t || "UTF-8"
	
	//MARK:- Headers
Function get headers() : cs:C1710.Headers
	return This:C1470._headers
	
Function set headers($headers_o : cs:C1710.Headers)
	This:C1470._headers:=$headers_o
	
	//MARK:- Method
Function get method() : Text
	return This:C1470._method
	
Function set method($method_t : Text)
	If (($method_t#HTTP DELETE method:K71:5)\
		 && ($method_t#HTTP GET method:K71:1)\
		 && ($method_t#HTTP HEAD method:K71:3)\
		 && ($method_t#HTTP OPTIONS method:K71:7)\
		 && ($method_t#HTTP POST method:K71:2)\
		 && ($method_t#HTTP PUT method:K71:6)\
		 && ($method_t#HTTP TRACE method:K71:4))
		error_throw({message: "Invalid method. \"DELETE\", \"GET\", \"HEAD\", \"OPTIONS\", \"POST\", \"PUT\" or \"TRACE\" is expected."})
		return 
	End if 
	This:C1470._method:=$method_t
	
	//MARK:- Method
Function get minTLSVersion() : Text
	return This:C1470._minTLSVersion
	
Function set minTLSVersion($minTLSVersion_t : Text)
	If (($minTLSVersion_t#"TLSv1_0")\
		 && ($minTLSVersion_t#"TLSv1_1")\
		 && ($minTLSVersion_t#"TLSv1_2")\
		 && ($minTLSVersion_t#"TLSv1_3"))
		error_throw({message: "Invalid method. \"TLSv1_0\", \"TLSv1_1\", \"TLSv1_2\" or \"TLSv1_3\" is expected."})
		return 
	End if 
	This:C1470._minTLSVersion:=$minTLSVersion_t
	
	//MARK:- Protocol
Function get protocol() : Text
	return This:C1470._protocol
	
Function set protocol($protocol_t : Text)
	If (($protocol_t#"auto")\
		 && ($protocol_t#"HTTP1"))
		error_throw({message: "Invalid protocol. \"auto\" or \"HTTP1\" is expected."})
		return 
	End if 
	This:C1470._protocol:=$protocol_t
	
	//MARK:- Proxy Authentication
Function get proxyAuthentication() : Object
	return This:C1470._proxyAuthentication
	
Function set proxyAuthentication($authentication_o : Object)
	This:C1470._proxyAuthentication:=$authentication_o
	
	//MARK:- Return Response Body
Function get returnResponseBody() : Boolean
	return This:C1470._returnResponseBody
	
Function set returnResponseBody($returnResponseBody_b : Boolean)
	This:C1470._returnResponseBody:=$returnResponseBody_b
	
	//MARK:- Server Authentication
Function get serverAuthentication() : Object
	return This:C1470._serverAuthentication
	
Function set serverAuthentication($authentication_o : Object)
	This:C1470._serverAuthentication:=$authentication_o
	
	//MARK:- Store Certification Name
Function get storeCertificateName() : Text
	return This:C1470._storeCertificateName
	
Function set storeCertificateName($certName_v : Variant)
	If ($certName_v#Null:C1517) && (Value type:C1509($certName_v)=Is text:K8:3)
		This:C1470._storeCertificateName:=$certName_t
	End if 
	
	//MARK:- Timeout
Function get timeout() : Real
	return This:C1470._timeout
	
Function set timeout($timeout_v : Real)
	var $valueType_l : Integer
	
	$valueType_l:=Value type:C1509($timeout_v)
	If ($timeout_v#Null:C1517) && (($valueType_l=Is real:K8:4) || ($valueType_l=Is longint:K8:6))
		This:C1470._timeout:=$timeout_v
	End if 
	
	//MARK:- Validate TLS Certificate
Function get validateTLSCertificate() : Boolean
	return This:C1470._validateTLSCertificate
	
Function set validateTLSCertificate($validateTLSCertificate_b : Boolean)
	This:C1470._validateTLSCertificate:=$validateTLSCertificate_b
	
	//MARK:- onData
Function get onData() : 4D:C1709.Function
	return This:C1470._onData
	
Function set onData($function_o : 4D:C1709.Function)
	This:C1470._onData:=$function_o
	
	//MARK:- onError
Function get onError() : 4D:C1709.Function
	return This:C1470._onError
	
Function set onError($function_o : 4D:C1709.Function)
	This:C1470._onError:=$function_o
	
	//MARK:- onHeaders
Function get onHeaders() : 4D:C1709.Function
	return This:C1470._onHeaders
	
Function set onHeaders($function_o : 4D:C1709.Function)
	This:C1470._onHeaders:=$function_o
	
	//MARK:- onResponse
Function get onResponse() : 4D:C1709.Function
	return This:C1470._onResponse
	
Function set onResponse($function_o : 4D:C1709.Function)
	This:C1470._onResponse:=$function_o
	
	//MARK:- onTerminate
Function get onTerminate() : 4D:C1709.Function
	return This:C1470._onTerminate
	
Function set onTerminate($function_o : 4D:C1709.Function)
	This:C1470._onTerminate:=$function_o
	