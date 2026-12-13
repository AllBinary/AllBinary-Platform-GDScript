# Generated Code Do Not Modify
# package workflows.template.data
class_name Properties
extends JObject

const jinterfaces_Properties = " "
const jclassname_Properties = "workflows.template.data.Properties"
var logUtil = null
var commonStrings = null
var propertiesHashMap = null

func jfields_Properties():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_Properties_0():
    super.jinit_JObject_0()
    self.jfields_Properties()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3("Start/Tag", self, self.commonStrings.CONSTRUCTOR)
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
    return TagSupport.EVAL_PAGE

