# Generated Code Do Not Modify
# package org.allbinary.servlet
class_name MagicalImageServlet
extends HttpServlet

const jinterfaces_MagicalImageServlet = " "
const jclassname_MagicalImageServlet = "org.allbinary.servlet.MagicalImageServlet"
var logUtil = null
var commonStrings = null

func jfields_MagicalImageServlet():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_MagicalImageServlet_0():
    super.jinit_HttpServlet_0()
    self.jfields_MagicalImageServlet()
    return self

func processRequest_2(request, response):
    var inputStream = null
    while true:
        BlisketServletUtil.getInstance_0().init_1(request)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var requestURI = request.getRequestURI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var file = AbFile.createAbFile_1((J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstrs(requestURI)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        inputStream = CloudStreamUtil.getInstance_0().getFileAnyWhere_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var outputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_1(8000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var byteArray = StreamUtil.getInstance_0().getByteArray_3(inputStream, outputStream, J.jnewarray(16384, 0))
        if JThrowable.any_pending and JThrowable.pending != null: break
        response.setContentType_1("image/jpeg;charset=utf-8")
        if JThrowable.any_pending and JThrowable.pending != null: break
        response.getOutputStream_0().write_1(byteArray)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "processRequest()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        StreamUtil.getInstance_0().close_1(response.getOutputStream_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not StreamUtil.getInstance_0().close_1(inputStream)):
            response.sendError_1(HttpServletResponse.SC_NOT_FOUND)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func doGet_2(request, response):
    processRequest_2(request, response)
    if JThrowable.any_pending and JThrowable.pending != null: return

func doPost_2(request, response):
    processRequest_2(request, response)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getServletInfo_0():
    return "Serves Up Image From Local or Cloud"

