# Generated Code Do Not Modify
# package views.generic.user
class_name DeleteValidationUserView
extends UserView

const jinterfaces_DeleteValidationUserView = " ValidationComponentInterface "
const jclassname_DeleteValidationUserView = "views.generic.user.DeleteValidationUserView"
var logUtil = null
var userName = null

func jfields_DeleteValidationUserView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_DeleteValidationUserView_1(transformInfoInterface):
    super.jinit_UserView_1(transformInfoInterface)
    self.jfields_DeleteValidationUserView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var httpServletRequest = getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var hashMap = RequestParams.new().jinit_RequestParams_1(httpServletRequest).toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userName = UserName.new().jinit_UserName_1(hashMap).get_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("User Name: ") + J.jstrs(self.userName)), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        if J.jsame(UserName.getInstance_0().isValid_1(self.userName), true):
            self.user = UserEntityFactory.getInstance_0().getUser_1(self.userName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (self.user == null):
                return false
        else:
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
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
        if J.jsame(UserName.getInstance_0().isValid_1(self.userName), true):
            self.user = UserEntityFactory.getInstance_0().getUser_1(self.userName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (self.user == null):
                stringBuffer.append_1("User does not exist.<br />")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            stringBuffer.append_1("User Name is not valid.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68520 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68520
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

