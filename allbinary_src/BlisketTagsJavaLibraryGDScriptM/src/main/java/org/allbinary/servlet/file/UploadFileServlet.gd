# Generated Code Do Not Modify
# package org.allbinary.servlet.file
class_name UploadFileServlet
extends HttpServlet

const jinterfaces_UploadFileServlet = " "
const jclassname_UploadFileServlet = "org.allbinary.servlet.file.UploadFileServlet"
var logUtil = null
var commonStrings = null
var requestHashMap = null
var fileName = null

func jfields_UploadFileServlet():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_UploadFileServlet_0():
    super.jinit_HttpServlet_0()
    self.jfields_UploadFileServlet()
    return self

func processRequest_2(request, response):
    var isError = false
    var inputStream = null
    while true:
        BlisketServletUtil.getInstance_0().init_1(request)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.requestHashMap = MultipartRequestParams.new().jinit_MultipartRequestParams_1(request).toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var filePath = self.requestHashMap.get_1(FileUploadData.getInstance_0().UPLOAD_TO_FILE_PATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (filePath == null):
            isError = true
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
                saveFile_1(filePath)
                if JThrowable.any_pending and JThrowable.pending != null: break
                response.setContentType_1("text/plain")
                if JThrowable.any_pending and JThrowable.pending != null: break
                response.getOutputStream_0().write_1(J.s_getBytes_0("OK!"))
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                isError = true
                response.sendError_2(HttpServletResponse.SC_UNAUTHORIZED, "You are not Authorized")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            isError = true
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
        isError = true
        response.sendError_1(HttpServletResponse.SC_NOT_FOUND)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        if (not isError):
            StreamUtil.getInstance_0().close_1(response.getOutputStream_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not StreamUtil.getInstance_0().close_1(inputStream)):
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func saveFile_1(filePath):
    var fileOutputStream = null
    while true:
        var fileItem = self.requestHashMap.get_1(FileUploadData.getInstance_0().FILE_DATA)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((fileItem != null) and (fileItem.getSize_0() > 1)):
            self.fileName = HttpRequestUtil.getInstance_0().generateFileName_1(fileItem.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.s_endsWith_1(filePath, "/") or J.s_endsWith_1(filePath, "\\")):
                filePath = (J.jstrs(filePath) + J.jstrs(self.fileName))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var file = AbFile.createAbFile_1((J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstrs(filePath)))
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("Uploaded File: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.fileName)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" New File: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(file.getPath_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "saveFile()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            HttpFileUploadUtil.log_1(fileItem)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var byteArray = fileItem.get_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if file.isFile_0():
                file.delete_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                file.createNewFile_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            fileOutputStream = AbFileOutputStream.createFromAbFile_1(file)
            if JThrowable.any_pending and JThrowable.pending != null: break
            fileOutputStream.write_1(byteArray)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if true:
        if (fileOutputStream != null):
            fileOutputStream.close_0()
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
    return "Upload Cloud Files"

