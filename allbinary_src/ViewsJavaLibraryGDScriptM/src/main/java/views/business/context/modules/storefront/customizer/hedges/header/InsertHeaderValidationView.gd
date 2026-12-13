# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.hedges.header
class_name InsertHeaderValidationView
extends TopBarView

const jinterfaces_InsertHeaderValidationView = " ValidationComponentInterface "
const jclassname_InsertHeaderValidationView = "views.business.context.modules.storefront.customizer.hedges.header.InsertHeaderValidationView"
var logUtil = null
var LOGOPATH = "logo/"

func jfields_InsertHeaderValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InsertHeaderValidationView_1(transformInfoInterface):
    super.jinit_TopBarView_1(transformInfoInterface)
    self.jfields_InsertHeaderValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var multipartRequestHashMap = MultipartRequestParams.new().jinit_MultipartRequestParams_1(getPageContext_0()).toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var storeFrontInterface = StoreFrontFactory.getInstance_1(getWeblisketSession_0().getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var fullPath = (J.jstrs((J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstr(storeFrontInterface.getCurrentHostNamePath_0()))) + J.jstrs(self.LOGOPATH))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    multipartRequestHashMap.put_2(LogoData.getInstance_0().IMAGEPATH, fullPath)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.heading = HeadingValidation.new().jinit_HeadingValidation_1(multipartRequestHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlDoc_0():
    return J.jnil()

func isValid_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("topbarValidation", self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var isValid = self.heading.isValid_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(isValid, true):
            CustomizerUtil.getInstance_0().insert_2(getTransformInfoInterface_0(), self)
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
        stringBuffer.append_1(self.heading.validationInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68781 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68781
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

