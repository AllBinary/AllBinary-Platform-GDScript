# Generated Code Do Not Modify
# package views.admin.workflow
class_name NewView
extends WorkFlowView

const jinterfaces_NewView = " ValidationComponentInterface "
const jclassname_NewView = "views.admin.workflow.NewView"
var logUtil = null
var abeClientInformation = null

func jfields_NewView():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_NewView_1(transformInfoInterface):
    super.jinit_WorkFlowView_1(transformInfoInterface)
    self.jfields_NewView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var httpTransformInfoInterface = getTransformInfoInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.workFlowInterface = NewWorkFlowFactory.getInstance_0().getInstance_2(self.abeClientInformation, httpTransformInfoInterface.getPropertiesHashMap_0().get_1(DynamicObjectData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to validate", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Please Contact Administrator")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68356 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68356
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Getting Validation Info"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

