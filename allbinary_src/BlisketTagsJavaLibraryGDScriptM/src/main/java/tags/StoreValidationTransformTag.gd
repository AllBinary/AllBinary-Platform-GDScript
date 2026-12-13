# Generated Code Do Not Modify
# package tags
class_name StoreValidationTransformTag
extends ValidationTransformTag

const jinterfaces_StoreValidationTransformTag = " "
const jclassname_StoreValidationTransformTag = "tags.StoreValidationTransformTag"
var logUtil = null
var storeName = null

func jfields_StoreValidationTransformTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreValidationTransformTag_0():
    super.jinit_ValidationTransformTag_0()
    self.jfields_StoreValidationTransformTag()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setStoreName_1(value):
    self.storeName = value
    getPropertiesHashMap_0().put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return

func doStartTag_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            self.logUtil.putF_3("Tag Start", self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67530 = super.doStartTag_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67530
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StoreValidationTransformTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

