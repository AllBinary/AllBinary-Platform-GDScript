# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic.title
class_name InsertTitleBodyValidationView
extends TitleBodyCustomizerView

const jinterfaces_InsertTitleBodyValidationView = " ValidationComponentInterface "
const jclassname_InsertTitleBodyValidationView = "views.business.context.modules.storefront.customizer.bodies.generic.title.InsertTitleBodyValidationView"
var logUtil = null

func jfields_InsertTitleBodyValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InsertTitleBodyValidationView_1(transformInfoInterface):
    super.jinit_TitleBodyCustomizerView_1(transformInfoInterface)
    self.jfields_InsertTitleBodyValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var requestHashMap = RequestParams.new().jinit_RequestParams_1(getPageContext_0()).toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.titleBody = TitleBodyValidation.new().jinit_TitleBodyValidation_1(requestHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlDoc_0():
    return J.jnil()

func isValid_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("Started Validation", self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var isValid = self.titleBody.isValid_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(isValid, true):
            CustomizerUtil.getInstance_0().insert_2(getTransformInfoInterface_0(), self.titleBody)
            if JThrowable.any_pending and JThrowable.pending != null: break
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
        var jreturnN68357 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68357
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
    while true:
        var jreturnN68658 = StoreCustomizerComponentUtil.getInstance_0().generate_2(self.abeClientInformation, getTransformInfoInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68658
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

