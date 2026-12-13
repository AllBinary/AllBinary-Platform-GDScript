# Generated Code Do Not Modify
# package org.allbinary.servlet.file
class_name DownloadFileServlet
extends HttpServlet

const jinterfaces_DownloadFileServlet = " "
const jclassname_DownloadFileServlet = "org.allbinary.servlet.file.DownloadFileServlet"
var logUtil = null
var commonStrings = null
var DOWNLOAD = "download"
var DEFAULT_BUFFER_SIZE = 16384

func jfields_DownloadFileServlet():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_DownloadFileServlet_0():
    super.jinit_HttpServlet_0()
    self.jfields_DownloadFileServlet()
    return self

func processRequest_2(request, response):
    var inputStream = null
    while true:
        BlisketServletUtil.getInstance_0().init_1(request)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var requestPath = request.getRequestURI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (requestPath == null):
            response.sendError_1(HttpServletResponse.SC_NOT_FOUND)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return
        if JThrowable.any_pending and JThrowable.pending != null: break
        var beginIndex = J.s_indexOf_1(requestPath, self.DOWNLOAD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var filePath = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (beginIndex >= 0):
            filePath = J.s_substring_1(requestPath, (((int(beginIndex + J.s_length_0(self.DOWNLOAD)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            response.sendError_1(HttpServletResponse.SC_NOT_FOUND)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var file = AbFile.createAbFile_1((J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstrs(filePath)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not file.exists_0()):
            response.sendError_1(HttpServletResponse.SC_NOT_FOUND)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var authenticationHelper = AuthenticationHelperFactory.new().jinit_AuthenticationHelperFactory_0().getInstance_2(hashMap, request)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if authenticationHelper.isAuthenticated_0():
            if AuthenticationHelperUtil.getInstance_0().isAuthorized_2(authenticationHelper, filePath):
                inputStream = CloudStreamUtil.getInstance_0().getFile_1(file)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var contentType = getServletContext_0().getMimeType_1(file.getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (contentType == null):
                    contentType = "application/octet-stream"
                response.reset_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                response.setBufferSize_1(self.DEFAULT_BUFFER_SIZE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                response.setContentType_1(contentType)
                if JThrowable.any_pending and JThrowable.pending != null: break
                response.setHeader_2("Content-Length", J.jstr(file.length_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("attachment; filename=\"")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(file.getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(CommonSeps.getInstance_0().QUOTE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                response.setHeader_2("Content-Disposition", J.d_toString_0(stringBuffer))
                if JThrowable.any_pending and JThrowable.pending != null: break
                StreamUtil.getInstance_0().get_3(inputStream, response.getOutputStream_0(), J.jnewarray(16348, 0))
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                response.sendError_2(HttpServletResponse.SC_UNAUTHORIZED, "You are not Authorized")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            response.sendError_2(HttpServletResponse.SC_UNAUTHORIZED, "Please Login")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "processRequest()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        response.sendError_1(HttpServletResponse.SC_NOT_FOUND)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        StreamUtil.getInstance_0().close_1(response.getOutputStream_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not StreamUtil.getInstance_0().close_1(inputStream)):
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func doGet_2(request, response):
    processRequest_2(request, response)
    if JThrowable.any_pending and JThrowable.pending != null: return

func doPost_2(request, response):
    processRequest_2(request, response)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getServletInfo_0():
    return "Serves Up Cloud Files"

