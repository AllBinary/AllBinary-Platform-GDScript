# Generated Code Do Not Modify
# package tags
class_name PropertiesTag
extends CommandTag

const jinterfaces_PropertiesTag = " "
const jclassname_PropertiesTag = "tags.PropertiesTag"
var logUtil = null
var propertiesHashMap = null

func jfields_PropertiesTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PropertiesTag_0():
    super.jinit_CommandTag_0()
    self.jfields_PropertiesTag()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.propertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getPropertiesHashMap_0():
    return self.propertiesHashMap

func doEndTag_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3("Tag Ended", self, "doEndTag")
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    self.propertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return J.jstaticof(PropertiesTag, "EVAL_PAGE")

