# Generated Code Do Not Modify
# package views.admin.workflow
class_name AddValidationView
extends WorkFlowView

const jinterfaces_AddValidationView = " ValidationComponentInterface "
const jclassname_AddValidationView = "views.admin.workflow.AddValidationView"
var logUtil = null
var abeClientInformation = null

func jfields_AddValidationView():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_AddValidationView_1(transformInfoInterface):
    super.jinit_WorkFlowView_1(transformInfoInterface)
    self.jfields_AddValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.workFlowInterface = NewWorkFlowFactory.getInstance_0().getInstance_3(self.abeClientInformation, getPropertiesHashMap_0(), getPageContext_0())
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
        if (WorkFlowEntityFactory.getInstance_0().create2_0().get_2(self.workFlowInterface.getName_0(), getTransformInfoInterface_0().getStoreName_0()) != null):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("Workflow already exist", self, "validationInfo()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68431 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68431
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

