# Generated Code Do Not Modify
# package views.admin.user
class_name UsersValidationView
extends UsersView

const jinterfaces_UsersValidationView = " ValidationComponentInterface "
const jclassname_UsersValidationView = "views.admin.user.UsersValidationView"
var logUtil = null

func jfields_UsersValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_UsersValidationView_1(transformInfoInterface):
    super.jinit_UsersView_1(transformInfoInterface)
    self.jfields_UsersValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var httpTransformInfoInterface = getTransformInfoInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var role = httpTransformInfoInterface.getPropertiesHashMap_0().get_1(J.d_toString_0(UserRoleData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var userRole = UserRoleB.getRole_1(role)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userVector = UserEntityFactory.getInstance_0().getUsersWithRole_1(userRole)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        if (self.userVector.size_0() > 0):
            return true
        else:
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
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
        return "No Users"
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

