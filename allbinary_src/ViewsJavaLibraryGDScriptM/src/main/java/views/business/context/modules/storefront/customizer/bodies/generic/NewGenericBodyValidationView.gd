# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic
class_name NewGenericBodyValidationView
extends GenericBodyCustomizerView

const jinterfaces_NewGenericBodyValidationView = " ValidationComponentInterface "
const jclassname_NewGenericBodyValidationView = "views.business.context.modules.storefront.customizer.bodies.generic.NewGenericBodyValidationView"
var logUtil = null

func jfields_NewGenericBodyValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_NewGenericBodyValidationView_1(transformInfoInterface):
    super.jinit_GenericBodyCustomizerView_1(transformInfoInterface)
    self.jfields_NewGenericBodyValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.body = GenericBodyValidation.new().jinit_GenericBodyValidation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlDoc_0():
    return J.jnil()

func isValid_0():
    while true:
        if true:
            CustomizerUtil.getInstance_0().insert_2(getTransformInfoInterface_0(), self.body)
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
        stringBuffer.append_1(self.body.validationInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68013 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68013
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

