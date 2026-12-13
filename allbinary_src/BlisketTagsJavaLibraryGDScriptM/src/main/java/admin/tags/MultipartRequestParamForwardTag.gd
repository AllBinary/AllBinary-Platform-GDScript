# Generated Code Do Not Modify
# package admin.tags
class_name MultipartRequestParamForwardTag
extends CustomTagSupport

const jinterfaces_MultipartRequestParamForwardTag = " "
const jclassname_MultipartRequestParamForwardTag = "admin.tags.MultipartRequestParamForwardTag"
var page = null
var command = null
var paramVector = null

func jfields_MultipartRequestParamForwardTag():
    return self

func jinit_MultipartRequestParamForwardTag_0():
    super.jinit_CustomTagSupport_0()
    self.jfields_MultipartRequestParamForwardTag()
    return self

func setPage_1(page):
    self.page = page

func setCommand_1(command):
    self.command = command

func setParamVector_1(paramVector):
    self.paramVector = paramVector

func doStartTag_0():
    while true:
        var parentTag = getParent_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ParentInventoryTagHelper.getInstance_0().isValid_2(self, parentTag)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashMap.put_2(AbTagData.PARENT, parentTag)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var multipartRequestParamForwardHelper = MultipartRequestParamForwardHelper.new().jinit_MultipartRequestParamForwardHelper_5(parentTag, self.page, self.command, self.paramVector, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        multipartRequestParamForwardHelper.forward_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return Tag.SKIP_BODY
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return Tag.SKIP_BODY
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return Tag.SKIP_BODY
    if JThrowable.any_pending and JThrowable.pending != null: return 0

