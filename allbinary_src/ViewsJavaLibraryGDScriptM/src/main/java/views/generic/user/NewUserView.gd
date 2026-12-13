# Generated Code Do Not Modify
# package views.generic.user
class_name NewUserView
extends UserView

const jinterfaces_NewUserView = " ValidationComponentInterface "
const jclassname_NewUserView = "views.generic.user.NewUserView"
var logUtil = null

func jfields_NewUserView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_NewUserView_1(transformInfoInterface):
    super.jinit_UserView_1(transformInfoInterface)
    self.jfields_NewUserView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.user = NewUserFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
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
        stringBuffer.append_1("Please Contact Administrator")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67735 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67735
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

