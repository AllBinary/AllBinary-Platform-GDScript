# Generated Code Do Not Modify
# package views.admin.storefront
class_name DeleteValidationStoreFrontView
extends StoreFrontComponent

const jinterfaces_DeleteValidationStoreFrontView = " ValidationComponentInterface "
const jclassname_DeleteValidationStoreFrontView = "views.admin.storefront.DeleteValidationStoreFrontView"
var logUtil = null

func jfields_DeleteValidationStoreFrontView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_DeleteValidationStoreFrontView_1(transformInfoInterface):
    super.jinit_StoreFrontComponent_1(transformInfoInterface)
    self.jfields_DeleteValidationStoreFrontView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var valid = true
        if J.jsame(self.newStoreFrontInterface.isNameValid_0(), false):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (StoreFrontFactory.getInstance_1(self.newStoreFrontInterface.getName_0()) == null):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.newStoreFrontInterface = StoreFrontFactory.getInstance_1(self.newStoreFrontInterface.getName_0())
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

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(self.newStoreFrontInterface.isNameValid_0(), false):
            stringBuffer.append_1(self.newStoreFrontInterface.nameValidationInfo_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (StoreFrontFactory.getInstance_1(self.newStoreFrontInterface.getName_0()) == null):
            stringBuffer.append_1((J.jstr(self.newStoreFrontInterface) + J.jstrs(" does not exist.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return "Unkown Error"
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

