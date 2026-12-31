xquery version "3.1";

(:~
 : Renders "pages" by evaluating stored queries, the way templating
 : libraries (TEI Publisher's, precompiled templates) do.
 :
 : deferred-outer.xq calls deferred:render#1 again, and compiling it at
 : runtime analyses deferred:render#1 while deferred:process#1 is still on
 : this module's call stack. eXist then marks the call to deferred:process#1
 : as a tail call in the cached module, so from then on deferred:render#1
 : returns a DeferredFunctionCall, which runs, and raises its error, only
 : when its value is read: after the handler has returned.
 : See error.test.js "deferred errors".
 :)
module namespace deferred = "http://e-editiones.org/roasted/deferred";

declare variable $deferred:pages := repo:get-root() || "/roasted/modules/deferred-";

declare function deferred:render($page as xs:string) {
    deferred:process($page)
};

declare function deferred:process($page as xs:string) {
    util:eval(xs:anyURI("xmldb:exist://" || $deferred:pages || $page || ".xq"), true())
};
