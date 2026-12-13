# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
class_name AbResponseHandler
extends JObject

const jinterfaces_AbResponseHandler = " "
const jclassname_AbResponseHandler = "org.allbinary.logic.communication.http.request.AbResponseHandler"
var logUtil = null

func jfields_AbResponseHandler():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AbResponseHandler_0():
    super.jinit_JObject_0()
    self.jfields_AbResponseHandler()
    pass
    return self

static func sendJspTagRedirect_2(pageContext, e):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            logUtil.put_4("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        AbResponseHandler.sendRedirect_2(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance_0().ERRORPAGE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e2 = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LICENSINGERROR):
            logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(JspTagException.new().jinit_JspTagException_0())
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func sendServletRedirect_2(pageContext, e):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            logUtil.put_4("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        AbResponseHandler.sendRedirect_2(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance_0().ERRORPAGE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e2 = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LICENSINGERROR):
            logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(ServletException.new().jinit_ServletException_0())
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func sendJspTagLicensingRedirect_2(pageContext, e):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            logUtil.put_4("Licensing Exception", "AbResponseHandler", "sendJspTagLicensingRedirect()", e)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        AbResponseHandler.sendRedirect_2(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance_0().LICENSEERRORPAGE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e2 = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LICENSINGERROR):
            logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendJspTagLicensingRedirect", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(JspTagException.new().jinit_JspTagException_0())
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func sendServletLicensingRedirect_2(pageContext, e):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            logUtil.put_4("Licensing Exception", "AbResponseHandler", "sendServletLicensingRedirect()", e)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        AbResponseHandler.sendRedirect_2(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance_0().LICENSEERRORPAGE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e2 = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LICENSINGERROR):
            logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendServletLicensingRedirect", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(ServletException.new().jinit_ServletException_0())
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func sendRedirect_2(pageContext, page):
    var request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var response = pageContext.getResponse_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var requestDispatcher = request.getRequestDispatcher_1(page)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if response.isCommitted_0():
        response.sendRedirect_1(page)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        while true:
            requestDispatcher.forward_2(request, response)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            pageContext.getOut_0().print_1((J.jstrs("Error: ") + J.jstrs(page)))
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

