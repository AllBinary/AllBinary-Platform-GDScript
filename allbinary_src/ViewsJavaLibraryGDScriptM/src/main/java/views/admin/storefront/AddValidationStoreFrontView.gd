# Generated Code Do Not Modify
# package views.admin.storefront
class_name AddValidationStoreFrontView
extends HttpContextView

const jinterfaces_AddValidationStoreFrontView = " ValidationComponentInterface "
const jclassname_AddValidationStoreFrontView = "views.admin.storefront.AddValidationStoreFrontView"
var logUtil = null
var newStoreFrontInterface = null

func jfields_AddValidationStoreFrontView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AddValidationStoreFrontView_1(transformInfoInterface):
    super.jinit_HttpContextView_1(transformInfoInterface)
    self.jfields_AddValidationStoreFrontView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.newStoreFrontInterface = StoreFront.new().jinit_StoreFront_1(getPageContext_0().getRequest_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (self.newStoreFrontInterface.getName_0() == null):
        self.newStoreFrontInterface.setName_1(getWeblisketSession_0().getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var valid = true
        if J.jsame(self.newStoreFrontInterface.isValid_0(), false):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (StoreFrontFactory.getInstance_1(self.newStoreFrontInterface.getName_0()) != null):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if AbFile.createAbFileFromAbPath_1(AbPath.new().jinit_AbPath_2(getStoreViewsPath_0(), StringUtil.getInstance_0().EMPTY_STRING)).isFile_0():
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        return valid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to validate form", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getStoreViewsPath_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(URLGLOBALS.getMainPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.newStoreFrontInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(self.newStoreFrontInterface.isValid_0(), false):
            stringBuffer.append_1(self.newStoreFrontInterface.validationInfo_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (StoreFrontFactory.getInstance_1(self.newStoreFrontInterface.getName_0()) != null):
            stringBuffer.append_1("Store name already used<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if AbFile.createAbFileFromAbPath_1(AbPath.new().jinit_AbPath_2(getStoreViewsPath_0(), StringUtil.getInstance_0().EMPTY_STRING)).isFile_0():
            stringBuffer.append_1("Store name clashes with template name<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70007 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70007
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

func view_0():
    return ValidationOnlyTempUtil.getInstance_0().view_1(self)

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

