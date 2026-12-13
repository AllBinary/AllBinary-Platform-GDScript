# Generated Code Do Not Modify
# package workflows.template.data
class_name BasicWorkFlow
extends JObject

const jinterfaces_BasicWorkFlow = " WorkFlowInterface "
const jclassname_BasicWorkFlow = "workflows.template.data.BasicWorkFlow"
var logUtil = null
var commonStrings = null
var abeClientInformation = null
var validationDomNodeInterface = null
var propertiesHashMap = null
var pageContext = null

func jfields_BasicWorkFlow():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_BasicWorkFlow_2(propertiesHashMap, pageContext):
    super.jinit_JObject_0()
    self.jfields_BasicWorkFlow()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().WORKFLOW):
        self.logUtil.putF_3((J.jstrs("Properties: ") + J.jstrs(J.d_toString_0(propertiesHashMap))), self, "BasicWorkFlow()")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.propertiesHashMap = propertiesHashMap
    self.pageContext = pageContext
    self.validationDomNodeInterface = TransformFactory.getInstance_0().getInstance_3(self.abeClientInformation, propertiesHashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return getPropertiesHashMap_0().get_1(WorkFlowData.getInstance_0().NAME)

func getPropertiesHashMap_0():
    return self.propertiesHashMap

func getPageContext_0():
    return self.pageContext

func process_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().WORKFLOW):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.d_booleanValue_0(self.validationDomNodeInterface.isValid_0()):
        self.pageContext.getOut_0().print_1(self.validationDomNodeInterface.view_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return Integer.valueOf_1(TagSupport.EVAL_BODY_INCLUDE)
    else:
        self.pageContext.getOut_0().print_1(self.validationDomNodeInterface.validationInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return Integer.valueOf_1(TagSupport.SKIP_BODY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

