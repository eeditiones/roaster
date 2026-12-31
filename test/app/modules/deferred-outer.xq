xquery version "3.1";

(: evaluated by deferred:process#1, see deferred.xqm :)
import module namespace deferred = "http://e-editiones.org/roasted/deferred" at "deferred.xqm";

<div>{ deferred:render("inner") }</div>
