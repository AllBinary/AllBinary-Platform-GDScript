# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.hedges.header
class_name EditHeaderValidationView
extends TopBarView

const jinterfaces_EditHeaderValidationView = " ValidationComponentInterface "
const jclassname_EditHeaderValidationView = "views.business.context.modules.storefront.customizer.hedges.header.EditHeaderValidationView"
var logUtil = null

func jfields_EditHeaderValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_EditHeaderValidationView_1(transformInfoInterface):
    super.jinit_TopBarView_1(transformInfoInterface)
    self.jfields_EditHeaderValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        self.heading = HeadingValidation.new().jinit_HeadingValidation_1(CustomizerUtil.getInstance_0().getViewDataForComponentsInObjectConfig_1(getTransformInfoInterface_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var isValid = self.heading.isValid_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return isValid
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
        stringBuffer.append_1(self.heading.validationInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67915 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67915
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

