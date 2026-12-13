# Generated Code Do Not Modify
# package tags.workflow.processing.basic
class_name BasicWorkFlowTag
extends StoreWorkFlowTag

const jinterfaces_BasicWorkFlowTag = " "
const jclassname_BasicWorkFlowTag = "tags.workflow.processing.basic.BasicWorkFlowTag"
var logUtil = null

func jfields_BasicWorkFlowTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicWorkFlowTag_0():
    super.jinit_StoreWorkFlowTag_0()
    self.jfields_BasicWorkFlowTag()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func doStartTag_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            self.logUtil.putF_3(self.commonStrings.START, self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        getPropertiesHashMap_0().put_2(DynamicObjectData.NAME, "workflows.template.data.BasicStoreWorkFlow")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67575 = super.doStartTag_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67575
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(BasicWorkFlowTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

