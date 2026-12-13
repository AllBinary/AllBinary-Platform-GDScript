# Generated Code Do Not Modify
# package servlet.request
class_name RequestHandler
extends HttpServlet

const jinterfaces_RequestHandler = " "
const jclassname_RequestHandler = "servlet.request.RequestHandler"
var logUtil = null

func jfields_RequestHandler():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_RequestHandler_0():
    super.jinit_HttpServlet_0()
    self.jfields_RequestHandler()
    return self

func init_1(config):
    super.init_1(config)
    if JThrowable.any_pending and JThrowable.pending != null: return

func destroy_0():
    pass

func processRequest_2(request, response):
    while true:
        response.setContentType_1("text/html")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var out = response.getWriter_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var workflowInterface = RequestWorkFlowFactory.getInstance_4(request, response, getServletConfig_0(), getServletContext_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (workflowInterface != null):
            out.print_1(workflowInterface.process_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        out.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        out.close_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SERVLETERROR):
            self.logUtil.put_4("Servlet LicensingException", self, "processRequest()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        response.sendRedirect_1(self.abcs.globals.URLGLOBALS.LICENSEERRORPAGE)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SERVLETERROR):
            self.logUtil.put_4("Servlet Exception", self, "processRequest()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        response.sendRedirect_1(self.abcs.globals.URLGLOBALS.ERRORPAGE)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func doGet_2(request, response):
    processRequest_2(request, response)
    if JThrowable.any_pending and JThrowable.pending != null: return

func doPost_2(request, response):
    processRequest_2(request, response)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getServletInfo_0():
    return "WorkFlow Request Handler"

