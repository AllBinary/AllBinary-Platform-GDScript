# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic.title
class_name EditTitleBodyValidationView
extends TitleBodyCustomizerView

const jinterfaces_EditTitleBodyValidationView = " ValidationComponentInterface "
const jclassname_EditTitleBodyValidationView = "views.business.context.modules.storefront.customizer.bodies.generic.title.EditTitleBodyValidationView"
var logUtil = null

func jfields_EditTitleBodyValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_EditTitleBodyValidationView_1(transformInfoInterface):
    super.jinit_TitleBodyCustomizerView_1(transformInfoInterface)
    self.jfields_EditTitleBodyValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var document = CustomizerUtil.getInstance_0().getViewDataForComponentsInObjectConfig_1(getTransformInfoInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.titleBody = TitleBodyValidation.new().jinit_TitleBodyValidation_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var isValid = self.titleBody.isValid_0()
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
        stringBuffer.append_1(self.titleBody.validationInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67955 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67955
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

