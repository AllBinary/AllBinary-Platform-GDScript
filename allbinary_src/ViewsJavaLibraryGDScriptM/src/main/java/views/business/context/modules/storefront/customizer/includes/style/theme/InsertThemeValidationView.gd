# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.theme
class_name InsertThemeValidationView
extends ThemeCustomizerView

const jinterfaces_InsertThemeValidationView = " ValidationComponentInterface "
const jclassname_InsertThemeValidationView = "views.business.context.modules.storefront.customizer.includes.style.theme.InsertThemeValidationView"
var logUtil = null
var requestHashMap = null

func jfields_InsertThemeValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InsertThemeValidationView_1(transformInfoInterface):
    super.jinit_ThemeCustomizerView_1(transformInfoInterface)
    self.jfields_InsertThemeValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, "started")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.requestHashMap = NameSpaceRequestParams.new().jinit_NameSpaceRequestParams_1(getPageContext_0()).toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, "begin loading theme")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlDoc_0():
    return J.jnil()

func isValid_0():
    while true:
        var isValid = true
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("Started Validation", self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var themeValidation = ThemeValidation.new().jinit_ThemeValidation_2(getTransformInfoInterface_0(), self.requestHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(themeValidation.isValid_0(), false):
            isValid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.validationInterface = themeValidation.getCssStyleValidation_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        isValid = self.validationInterface.isValid_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(isValid, true):
            CustomizerUtil.getInstance_0().insert_2(getTransformInfoInterface_0(), self.validationInterface)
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
        var jreturnN68717 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68717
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
        var jreturnN69022 = StoreCustomizerComponentUtil.getInstance_0().generate_2(self.abeClientInformation, getTransformInfoInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69022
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

