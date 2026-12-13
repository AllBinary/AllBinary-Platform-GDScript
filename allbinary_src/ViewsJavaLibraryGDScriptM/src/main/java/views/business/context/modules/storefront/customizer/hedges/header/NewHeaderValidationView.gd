# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.hedges.header
class_name NewHeaderValidationView
extends TopBarView

const jinterfaces_NewHeaderValidationView = " ValidationComponentInterface "
const jclassname_NewHeaderValidationView = "views.business.context.modules.storefront.customizer.hedges.header.NewHeaderValidationView"
var logUtil = null

func jfields_NewHeaderValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_NewHeaderValidationView_1(transformInfoInterface):
    super.jinit_TopBarView_1(transformInfoInterface)
    self.jfields_NewHeaderValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.heading = HeadingValidation.new().jinit_HeadingValidation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlDoc_0():
    return J.jnil()

func isValid_0():
    while true:
        CustomizerUtil.getInstance_0().insert_2(getTransformInfoInterface_0(), self)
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
        stringBuffer.append_1(self.heading.validationInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67984 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67984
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

