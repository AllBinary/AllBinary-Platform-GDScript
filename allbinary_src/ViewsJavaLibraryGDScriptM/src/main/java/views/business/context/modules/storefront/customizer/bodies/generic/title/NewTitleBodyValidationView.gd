# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic.title
class_name NewTitleBodyValidationView
extends TitleBodyCustomizerView

const jinterfaces_NewTitleBodyValidationView = " ValidationComponentInterface "
const jclassname_NewTitleBodyValidationView = "views.business.context.modules.storefront.customizer.bodies.generic.title.NewTitleBodyValidationView"
var logUtil = null

func jfields_NewTitleBodyValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_NewTitleBodyValidationView_1(transformInfoInterface):
    super.jinit_TitleBodyCustomizerView_1(transformInfoInterface)
    self.jfields_NewTitleBodyValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, "NewTitleBodyValidationView()")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.titleBody = TitleBodyValidation.new().jinit_TitleBodyValidation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlDoc_0():
    return J.jnil()

func isValid_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(getTransformInfoInterface_0().getName_0())), self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            CustomizerUtil.getInstance_0().insert_2(getTransformInfoInterface_0(), self.titleBody)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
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
        stringBuffer.append_1(self.titleBody.validationInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68281 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68281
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

func view_0():
    return ValidationOnlyTempUtil.getInstance_0().view_1(self)

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

