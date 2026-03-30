/**
* https://developer.mozilla.org/ja/docs/Web/API/CookieStore
*
* Set-Cookie
* 属性
* Name : Cookie名
* Value : Cookieにセットする値
* Expires : Cookieの有効期限 <day-name>, <day> <month> <year> <hour>:<minute>:<second> GMT
* Max-Age : Cookieの期限までの秒数
* Domain : Cookieを送信したいサーバーのドメイン名
* Path : Cookieを送信するパスの名前
* Secure : セキュアな通信(HTTPS通信)が行われている場合のみサーバーに対してCookieを送信
* HttpOnly : JavaScript経由(Document.cookieなど)でCookieが取得できないようにする
* SameSite : Webサイト内のリンクを踏んで別のサイトに移動する際に、遷移先サイトのCookieを送信するか否かを指定
* Partitioned : 指定されていればパーティション化されたCookie。デフォルトはFalse。
*
* 内部オブジェクト
* 属性
* name : Cookie名
* value : Cookieにセットする値
* expires : Cookieの有効期限 ローカルISO形式 yyyy-MM-ddThh:mm:ss
* domain : Cookieを送信したいサーバーのドメイン名
* path : Cookieを送信するパスの名前
* secure : セキュアな通信(HTTPS通信)が行われている場合のみサーバーに対してCookieを送信
* 以下は設定できるが実際には考慮されない
* httpOnly : JavaScript経由(Document.cookieなど)でCookieが取得できないようにする
* sameSite : Webサイト内のリンクを踏んで別のサイトに移動する際に、遷移先サイトのCookieを送信するか否かを指定
* partitioned : Trueならパーティション化されたCookie。デフォルトはFalse。
*
* 有効期限について
* Expiresに過去の時間、またはMax-Ageにゼロや負数が指定された場合は、Cookieが期限切れ
* ExpiresとMax-Ageがどちらも指定されている場合は、Max-Ageが優先
*
* ドメインについて
* 指定されていなければ、サーバードメインに一致する場合のみ送信
* 指定されていれば、サーバードメインおよびサーバードメインのサブドメインにも送信
* 
* パスについて
* 指定されていなければ、パスに一致する場合のみ送信
* 指定されていれば、パス配下のリソースの場合に送信
* 
* SameSiteについて
* Strict：リンクを踏んで別サイトに移動する場合はそのサイトのCookieは送信しない
* Lax：GET等の安全なメソッドの場合のみCookieが送信される。POSTの場合は送信されない
* None：どんな場合でもCookieを送信する
*
* 警告 : Cookie Monster Bugには非対応 (.comのようなDomainも受け入れる)
* 注意 : httpOnly, sameSite, およびpartitionedはプロパティ値を登録できるが、get時に考慮されない
*/

property _cookies : Collection

shared singleton Class constructor()
	
	This:C1470._cookies:=New shared collection:C1527
	
Function set($cookie_t : Text; $origin_v : Variant)
	
/**
* cookie はレスポンスヘッダーのSet-Cookie属性に設定されたCookie文字列
* origin はcookieを受信したURLで、テキストまたはcs.URLオブジェクト
*/
	
	var $cookieOptions_c; $indices_c; $errors_c : Collection
	var $cookieOption_t; $label_t; $value_t; $currentIsoDate_t; $expires_t : Text
	var $cookie_o : Object
	var $position_l; $maxAge_l; $valueType_l; $indexMaxAge_l; $indexExpires_l; $i; $numDays_l; $numSec_l : Integer
	var $date_d : Date
	var $time_h : Time
	var $url_o : cs:C1710.URL
	
	If (Count parameters:C259<2)
		error_throw({message: "2 parameters required."})
	End if 
	
	//MARK:- originの処理
	$valueType_l:=Value type:C1509($origin_v)
	Case of 
		: ($valueType_l=Is text:K8:3)
			Try
				$url_o:=cs:C1710.URL.new($origin_v)
			Catch
				error_throw()
				return 
			End try
			
		: (($valueType_l=Is object:K8:27) && (OB Instance of:C1731($origin_v; cs:C1710.URL)))
			$url_o:=$origin_v
			
		Else 
			return 
	End case 
	
	//MARK:- cookieの処理
	$cookie_o:=New shared object:C1526
	Use ($cookie_o)
		$cookie_o.name:=""
		$cookie_o.value:=""
		$cookie_o.expires:=""
		$cookie_o.domain:=""
		$cookie_o.path:=""
		$cookie_o.secure:=False:C215
		$cookie_o.httpOnly:=False:C215
		$cookie_o.sameSite:="None"
		$cookie_o.partitioned:=False:C215
	End use 
	
	$cookieOptions_c:=Split string:C1554($cookie_t; ";"; sk trim spaces:K86:2+sk ignore empty strings:K86:1)
	If ($cookieOptions_c.length=0)
		return 
	End if 
	
	// 先頭行はname=value
	$cookieOption_t:=$cookieOptions_c[0]
	$position_l:=Position:C15("="; $cookieOption_t; *)
	If ($position_l=0)
		return 
	End if 
	Use ($cookie_o)
		$cookie_o.name:=Substring:C12($cookieOption_t; 1; $position_l-1)
		$cookie_o.value:=Substring:C12($cookieOption_t; $position_l+1)
	End use 
	
	// 残りの行を処理
	$cookieOptions_c.remove(0)
	
	// Max-AgeとExpires両方が設定されていたらMax-Age優先なので、
	// Max-Ageが設定されていたらExpiresは削除
	$indexMaxAge_l:=-1
	$indexExpires_l:=-1
	For ($i; 0; $cookieOptions_c.length-1)
		$cookieOption_t:=$cookieOptions_c[$i]
		$position_l:=Position:C15("="; $cookieOption_t; *)
		If ($position_l=0)
			$label_t:=$cookieOption_t
		Else 
			$label_t:=Substring:C12($cookieOption_t; 1; $position_l-1)
		End if 
		Case of 
			: ($label_t="Expires")
				$indexExpires_l:=$i
			: ($label_t="Max-Age")
				$indexMaxAge_l:=$i
		End case 
	End for 
	If ($indexMaxAge_l>=0) && ($indexExpires_l>=0)
		$cookieOptions_c.remove($indexExpires_l)
	End if 
	
	// Cookieオプションの解析実行
	For each ($cookieOption_t; $cookieOptions_c)
		
		$position_l:=Position:C15("="; $cookieOption_t; *)
		If ($position_l=0)
			$label_t:=$cookieOption_t
			$value_t:=""
		Else 
			$label_t:=Substring:C12($cookieOption_t; 1; $position_l-1)
			$value_t:=Substring:C12($cookieOption_t; $position_l+1)
		End if 
		
		Case of 
			: ($label_t="Expires")
				
				If ($value_t="")
					continue
				End if 
				
				// Cookieの有効期限 <day-name>, <day> <month> <year> <hour>:<minute>:<second> GMT
				// 過去の日付が指定されたらcookie削除
				$currentIsoDate_t:=String:C10(Current date:C33; ISO date GMT:K1:10; Current time:C178)
				$expires_t:=date_rfc1123ToIsoDateGmt($value_t)
				If ($currentIsoDate_t>=$expires_t)
					This:C1470.delete($cookie_o.name; $url_o)
					return 
				End if 
				
				Use ($cookie_o)
					$cookie_o.expires:=$expires_t
				End use 
				
			: ($label_t="Max-Age")
				
				If ($value_t="")
					continue
				End if 
				
				// Cookieの期限までの秒数
				$maxAge_l:=Num:C11($value_t)
				// 0以下が指定されたらcookie削除
				If ($maxAge_l<=0)
					This:C1470.delete($cookie_o.name; $url_o)
					return 
				End if 
				
				// $maxAge_lは秒数なので
				$numDays_l:=$maxAge_l\(24*60*60)  // (24*60*60)の整数割で日数が求められる
				$numSec_l:=$maxAge_l%(24*60*60)  // (24*60*60)のモジューロで残りの秒数が求められる
				$date_d:=Add to date:C393(Current date:C33; 0; 0; $numDays_l)
				$time_h:=Time:C179(Current time:C178+$numSec_l)
				
				Use ($cookie_o)
					$cookie_o.expires:=String:C10($date_d; ISO date GMT:K1:10; $time_h)
				End use 
				
			: ($label_t="Domain")
				
				// Cookieを送信するサーバーのドメイン名
				Case of 
					: ($value_t="")
						// ドメインが空なら完全一致
						$value_t:=$url_o.hostname
					: (Match regex:C1019("\\d+\\.\\d+\\.\\d+\\.\\d"; $value_t; 1))
						// ドメインはIPアドレスなので変更しない
					: (Match regex:C1019("^\\."; $value_t; 1))
						// ドメインは"."で始まっているので変更しない
					Else 
						// ドメインは"."で始まっていないので"."を追加する
						$value_t:="."+$value_t
				End case 
				
				// ドメインが後方一致しなければ登録できない
				If (This:C1470._matchDomain($value_t; $url_o.hostname)=False:C215)
					continue
				End if 
				
				Use ($cookie_o)
					$cookie_o.domain:=$value_t
				End use 
				
			: ($label_t="Path")
				// Cookieを送信するパスの名前
				If ($value_t="")
					// Pathが空ならCookieを設定したURLのパスに完全一致
					$value_t:=$url_o.pathname
				Else 
					// Pathが指定されている
					// パスが前方一致しなければ登録できない
					If (This:C1470._matchPath($value_t; $url_o.pathname)=False:C215)
						continue
					End if 
					If (Match regex:C1019("/$"; $value_t; 1)=False:C215)
						// パスは"/"で終わっていないので"/"を追加する
						$value_t+="/"
					End if 
				End if 
				
				Use ($cookie_o)
					$cookie_o.path:=$value_t
				End use 
				
			: ($label_t="Secure")
				// セキュアな通信(HTTPS通信)が行われている場合のみサーバーに対してCookieを送信
				Use ($cookie_o)
					$cookie_o.secure:=True:C214
				End use 
				
			: ($label_t="HttpOnly")
				// JavaScript経由(Document.cookieなど)でCookieが取得できないようにする
				Use ($cookie_o)
					$cookie_o.httpOnly:=True:C214
				End use 
				
			: ($label_t="SameSite")
				// Webサイト内のリンクを踏んで別のサイトに移動する際に、遷移先サイトのCookieを送信するか否かを指定
				Use ($cookie_o)
					$cookie_o.sameSite:=$value_t
				End use 
				
			: ($label_t="Partitioned")
				// 指定されていればパーティション化されたCookie。デフォルトはFalse。
				Use ($cookie_o)
					$cookie_o.partitioned:=True:C214
				End use 
				
		End case 
		
	End for each 
	
	// Domainが指定されていなかった
	If ($cookie_o.domain="")
		Use ($cookie_o)
			$cookie_o.domain:=$url_o.hostname
		End use 
	End if 
	
	// Pathが指定されていなかった
	If ($cookie_o.path="")
		Use ($cookie_o)
			$cookie_o.path:=$url_o.pathname
		End use 
	End if 
	
	// 既存のcookieリストに存在すれば置き換え、なければ追加
	$indices_c:=This:C1470._cookies.indices("domain === :1 AND path === :2 AND name === :3"; $cookie_o.domain; $cookie_o.path; $cookie_o.name)
	Use (This:C1470._cookies)
		If ($indices_c.length=0)
			This:C1470._cookies.push($cookie_o)
		Else 
			This:C1470._cookies[$indices_c[0]]:=$cookie_o
		End if 
	End use 
	
Function delete($cookieName_t : Text; $url_v : Variant)
	
	var $indices_c; $errors_c : Collection
	var $valueType_l; $index_l; $numParams_l : Integer
	var $url_t : Text
	var $cookie_o : Object
	var $url_o : cs:C1710.URL
	
	$numParams_l:=Count parameters:C259
	If ($numParams_l<1)
		error_throw({message: "At least 1 parameter required."})
		return 
	End if 
	
	$valueType_l:=Value type:C1509($url_v)
	Case of 
		: ($valueType_l=Is text:K8:3)
			$url_t:=$url_v
			Try
				$url_o:=cs:C1710.URL.new($url_t)
			Catch
				error_throw({message: "Failed to parse URL"})
				return 
			End try
			
		: (($valueType_l=Is object:K8:27) && (OB Instance of:C1731($url_v; cs:C1710.URL)))
			$url_o:=$url_v
			
		Else 
			error_throw({message: "Invalid URL"})
			return 
	End case 
	
	$indices_c:=This:C1470._cookies.indices("name === :1"; $cookieName_t)
	If ($indices_c.length=0)
		return 
	End if 
	
	$indices_c:=$indices_c.reverse()  // 大きなインデックスから処理
	For each ($index_l; $indices_c)
		$cookie_o:=This:C1470._cookies[$index_l]
		If (This:C1470._matchDomain($cookie_o.domain; $url_o.hostname)=True:C214)\
			 && (This:C1470._matchPath($cookie_o.path; $url_o.pathname)=True:C214)
			This:C1470._cookies.remove($index_l)
		End if 
		
	End for each 
	
Function toString($url_v : Variant) : Text
	
	// サーバーに送信するcookie文字列を返す
	
	var $currentIsoDate_t; $cookie_t; $url_t : Text
	var $cookie_o : Object
	var $valueType_l : Integer
	var $url_o : cs:C1710.URL
	
	$valueType_l:=Value type:C1509($url_v)
	Case of 
		: ($valueType_l=Is text:K8:3)
			$url_t:=$url_v
			Try
				$url_o:=cs:C1710.URL.new($url_t)
			Catch
				error_throw({message: "Failed to parse URL"})
				return 
			End try
			
		: (($valueType_l=Is object:K8:27) && (OB Instance of:C1731($url_v; cs:C1710.URL)))
			$url_o:=$url_v
			
		Else 
			error_throw({message: "Invalid URL"})
			return 
	End case 
	
	For each ($cookie_o; This:C1470._cookies)
		
		// 有効期限テスト
		$currentIsoDate_t:=String:C10(Current date:C33; ISO date GMT:K1:10; Current time:C178)
		Case of 
			: ($cookie_o.expires="")
				// セッションCookie
			: ($currentIsoDate_t>=$cookie_o.expires)
				continue
		End case 
		
		// ドメインテスト
		// Set-CookieでDomainが指定されていなければ完全一致
		// されていれば後方一致
		If (This:C1470._matchDomain($cookie_o.domain; $url_o.hostname)=False:C215)
			continue
		End if 
		
		// パステスト
		// Set-CookieでPathが指定されていなければ完全一致
		// されていればパス配下のリソースの場合に送信
		If (This:C1470._matchPath($cookie_o.path; $url_o.pathname)=False:C215)
			continue
		End if 
		
		// セキュアテスト
		If (($cookie_o.secure) && ($url_o.protocol#"https:"))
			continue
		End if 
		
		// HttpOnly、SameSite、およびPartitionedはテストしない
		
		$cookie_t+=(($cookie_t="") ? "" : "; ")+$cookie_o.name+"="+$cookie_o.value
		
	End for each 
	
	return $cookie_t
	
Function _matchDomain($cookieDomain_t : Text; $serverDomain_t : Text) : Boolean
	
	var $pattern_t : Text
	var $matched_b : Boolean
	
	If (Length:C16($cookieDomain_t)=0)
		return False:C215
	End if 
	
	If ($cookieDomain_t[[1]]=".")
		
		// Domainが"."で始まっていれば後方一致をテスト
		$pattern_t:=Substring:C12($cookieDomain_t; 2)  // 先頭の"."のみ取り除き
		$pattern_t:=Replace string:C233($pattern_t; "."; "\\.")  // それ以外の"."を"\\."に変換
		Case of 
			: (Match regex:C1019("^"+$pattern_t+"$"; $serverDomain_t; 1))
				// 完全一致している
				$matched_b:=True:C214
			: (Match regex:C1019("\\."+$pattern_t+"$"; $serverDomain_t; 1))
				// 後方一致している
				$matched_b:=True:C214
			Else 
				$matched_b:=False:C215
		End case 
		
	Else 
		// Domainが"."で始まっていなければ完全一致をテスト
		$matched_b:=(Compare strings:C1756($cookieDomain_t; $serverDomain_t)=0)
	End if 
	
	return $matched_b
	
Function _matchPath($cookiePath_t : Text; $serverPath_t : Text) : Boolean
	
	var $matched_b : Boolean:=True:C214
	var $pattern_t : Text
	
	If (Match regex:C1019("/$"; $cookiePath_t; 1))
		// Pathが"/"で終わっていれば後方一致をテスト
		// まず最後の"/"を削除
		$cookiePath_t:=Substring:C12($cookiePath_t; 1; Length:C16($cookiePath_t)-1)
		$cookiePath_t+="(/.*)*"
		$pattern_t:="^"+$cookiePath_t
	Else 
		$pattern_t:="^"+$cookiePath_t+"$"  // Pathが"/"で終わっていなければ完全一致をテスト
	End if 
	$matched_b:=Match regex:C1019($pattern_t; $serverPath_t; 1)
	
	return $matched_b
	
shared Function _clearAll()
	// デバッグ用。Cookieを全削除
	This:C1470._cookies:=New shared collection:C1527
	