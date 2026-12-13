# Generated Code Do Not Modify
# package tags
class_name HelperTag
extends PropertiesTag

const jinterfaces_HelperTag = " "
const jclassname_HelperTag = "tags.HelperTag"
var logUtil = null
var tagHelperFactoryInterface = null
var anyType = null

func jfields_HelperTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_HelperTag_1(tagHelperFactoryInterface):
    super.jinit_PropertiesTag_0()
    self.jfields_HelperTag()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tagHelperFactoryInterface = tagHelperFactoryInterface
    return self

func setHelper_0():
    if (self.anyType == null):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            self.logUtil.putF_3((J.jstrs("Creating TagHelper with: \n") + J.jstrs(J.d_toString_0(getPropertiesHashMap_0()))), self, "doStartTag")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.anyType = self.tagHelperFactoryInterface.getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getHelper_0():
    return self.anyType

func doEndTag_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3("Tag Ended", self, "doEndTag")
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    self.anyType = null
    return super.doEndTag_0()

