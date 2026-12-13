# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
class_name AbFileUploadFactory
extends JObject

const jinterfaces_AbFileUploadFactory = " "
const jclassname_AbFileUploadFactory = "org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_AbFileUploadFactory()
    return instance
static func jset_instance(value):
    jclinit_AbFileUploadFactory()
    instance = value
    return value

static var jclinitstate_AbFileUploadFactory = false
static func jclinit_AbFileUploadFactory():
    if jclinitstate_AbFileUploadFactory:
        return
    jclinitstate_AbFileUploadFactory = true
    instance = AbFileUploadFactory.new().jinit_AbFileUploadFactory_0()

func jfields_AbFileUploadFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_AbFileUploadFactory()
    return AbFileUploadFactory.instance

func jinit_AbFileUploadFactory_0():
    jclinit_AbFileUploadFactory()
    super.jinit_JObject_0()
    self.jfields_AbFileUploadFactory()
    pass
    return self

func getFileItemStreamList_1(httpServletRequest):
    while true:
        var fileUpload = AbFileUpload.new().jinit_AbFileUpload_1(AbFileItemFactory.new().jinit_AbFileItemFactory_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var iterator = fileUpload.getItemIterator_1(httpServletRequest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var items = ArrayList.new().jinit_ArrayList_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        while iterator.hasNext_0():
            var fileItemStream = iterator.next_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            HttpFileUploadUtil.log_1(fileItemStream)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var fileItem = AbFileItem.new().jinit_AbFileItem_3(fileItemStream.getName_0(), fileItemStream.getFieldName_0(), FileItemUtil.getInstance_0().getBytes_1(fileItemStream))
            if JThrowable.any_pending and JThrowable.pending != null: break
            items.add_1(fileItem)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return items
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "get()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getFileItemList_1(httpServletRequest):
    while true:
        var abFileUpload = AbFileUpload.new().jinit_AbFileUpload_1(AbFileItemFactory.new().jinit_AbFileItemFactory_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN84997 = abFileUpload.parseRequest_1(httpServletRequest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN84997
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "get()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

