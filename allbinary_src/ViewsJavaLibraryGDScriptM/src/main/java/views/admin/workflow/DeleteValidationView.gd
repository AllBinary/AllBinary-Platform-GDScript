# Generated Code Do Not Modify
# package views.admin.workflow
class_name DeleteValidationView
extends WorkFlowView

const jinterfaces_DeleteValidationView = " ValidationComponentInterface "
const jclassname_DeleteValidationView = "views.admin.workflow.DeleteValidationView"
var logUtil = null
var workFlowName = null

func jfields_DeleteValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_DeleteValidationView_1(transformInfoInterface):
    super.jinit_WorkFlowView_1(transformInfoInterface)
    self.jfields_DeleteValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.workFlowName = getPageContext_0().getRequest_0().getParameter_1(WorkFlowData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Name: ") + J.jstrs(self.workFlowName)), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        if (self.workFlowName == null):
            return false
        if (WorkFlowEntityFactory.getInstance_0().create2_0().get_2(self.workFlowName, getWeblisketSession_0().getStoreName_0()) == null):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("WorkFlow does not exist.", self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to validate form", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.workFlowName == null):
            stringBuffer.append_1("WorkFlow name is invalid<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (WorkFlowEntityFactory.getInstance_0().create2_0().get_2(self.workFlowName, getWeblisketSession_0().getStoreName_0()) == null):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("WorkFlow does not exist.", self, "validationInfo()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("WorkFlow does not exist<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68481 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68481
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Validating Form"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

