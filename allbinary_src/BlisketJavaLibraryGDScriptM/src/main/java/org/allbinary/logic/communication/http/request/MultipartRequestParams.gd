# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
class_name MultipartRequestParams
extends RequestParams

const jinterfaces_MultipartRequestParams = " "
const jclassname_MultipartRequestParams = "org.allbinary.logic.communication.http.request.MultipartRequestParams"
var logUtil = null
var special = false

func jfields_MultipartRequestParams():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_MultipartRequestParams_1_HttpServletRequest(request):
    super.jinit_RequestParams_0()
    self.jfields_MultipartRequestParams()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    processMultipartRequest_1(request)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_MultipartRequestParams_1_PageContext(pageContext):
    super.jinit_RequestParams_0()
    self.jfields_MultipartRequestParams()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    processMultipartRequest_1(pageContext.getRequest_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setSpecial_0():
    self.special = true

func processMultipartRequest_1(request):
    while true:
        var specialRequest = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var multipartRequestList = AbFileUploadFactory.getInstance_0().getFileItemStreamList_1(request)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (multipartRequestList != null):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                self.logUtil.putF_3((J.jstrs("FileItem List Size: ") + J.jstr(multipartRequestList.size_0())), self, "processMultipartRequest()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var fileItemArray = multipartRequestList.toArray_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = J.jlen(fileItemArray)
            if true:
                var index = 0
                while (index < size):
                    var fileItem = fileItemArray[index]
                    var name = fileItem.getName_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if StringValidationUtil.getInstance_0().isEmpty_1(name):
                        specialRequest.put_2(fileItem.getFieldName_0(), fileItem.getString_0())
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    else:
                        specialRequest.put_2(fileItem.getFieldName_0(), fileItem)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                self.logUtil.putF_3((J.jstrs("Special Request Data: ") + J.jstrs(J.d_toString_0(specialRequest))), self, "processMultipartRequest()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            setSpecial_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            setMap_1(specialRequest)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "InvalidContentTypeException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
            self.logUtil.putF_3("Using Normal RequestParams", self, "processMultipartRequest()")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        super.setMap_1(request.getParameterMap_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUESTERROR):
            self.logUtil.putF_3("Should Not Occur", self, "processMultipartRequest()")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        super.setMap_1(request.getParameterMap_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func toHashMap_0():
    if self.special:
        return getMap_0()
    else:
        return super.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

