# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
class_name HttpFileUploadUtil
extends JObject

const jinterfaces_HttpFileUploadUtil = " "
const jclassname_HttpFileUploadUtil = "org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_HttpFileUploadUtil()
    return instance
static func jset_instance(value):
    jclinit_HttpFileUploadUtil()
    instance = value
    return value

static var jclinitstate_HttpFileUploadUtil = false
static func jclinit_HttpFileUploadUtil():
    if jclinitstate_HttpFileUploadUtil:
        return
    jclinitstate_HttpFileUploadUtil = true
    instance = HttpFileUploadUtil.new().jinit_HttpFileUploadUtil_0()

func jfields_HttpFileUploadUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_HttpFileUploadUtil()
    return HttpFileUploadUtil.instance

func jinit_HttpFileUploadUtil_0():
    jclinit_HttpFileUploadUtil()
    super.jinit_JObject_0()
    self.jfields_HttpFileUploadUtil()
    pass
    return self

func isValid_1(anyType):
    if ((anyType != null) and (not ((anyType is String)))):
        if J.jinstanceof(anyType, "FileItem"):
            return true
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Object Not Instance Of FileItem but is: ") + J.jstr(ClassUtil.viewAll_2(anyType, CommonSeps.getInstance_0().NEW_LINE)))))
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

static func log_1_FileItemStream(fileItem):
    jclinit_HttpFileUploadUtil()
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("FileItem Log:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Content Type:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fileItem.getContentType_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Field Name:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fileItem.getFieldName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Name:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fileItem.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Size:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" Not Calculated Yet")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTP):
        logUtil.putF_3(J.d_toString_0(stringBuffer), HttpFileUploadUtil.getInstance_0(), "log()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func log_1_FileItem(fileItem):
    jclinit_HttpFileUploadUtil()
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("FileItem Log:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Content Type:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fileItem.getContentType_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Field Name:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fileItem.getFieldName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Name:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fileItem.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Size:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendlong_1(fileItem.getSize_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        logUtil.putF_3(J.d_toString_0(stringBuffer), HttpFileUploadUtil.getInstance_0(), "log()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

