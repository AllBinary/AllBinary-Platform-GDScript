# Generated Code Do Not Modify
# package tags
class_name StoreWorkFlowTag
extends HelperTag

const jinterfaces_StoreWorkFlowTag = " "
const jclassname_StoreWorkFlowTag = "tags.StoreWorkFlowTag"
var logUtil = null
var viewName = null
var viewFile = null

func jfields_StoreWorkFlowTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreWorkFlowTag_0():
    super.jinit_HelperTag_1(StoreTagWorkFlowHelperFactory.new().jinit_StoreTagWorkFlowHelperFactory_0())
    self.jfields_StoreWorkFlowTag()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setName_1(value):
    self.viewName = value
    getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().NAME, self.viewName)
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.PROCESS)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(getHelper_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2(self.commonStrings.PROCESS, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(getHelper_0(), null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67990 = J.d_intValue_0(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67990
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return 0
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        JThrowable.jraise(e)
        return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func doStartTag_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            self.logUtil.putF_3(self.commonStrings.START, self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        setHelper_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68383 = process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68383
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StoreWorkFlowTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StoreWorkFlowTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

