# Generated Code Do Not Modify
# package admin.taghelpers
class_name AuthenticationRequestHelper
extends TagHelper

const jinterfaces_AuthenticationRequestHelper = " "
const jclassname_AuthenticationRequestHelper = "admin.taghelpers.AuthenticationRequestHelper"
var logUtil = null
var abeClientInformation = null
var weblisketSession = null
var request = null

func jfields_AuthenticationRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_AuthenticationRequestHelper_2_HashMap_PageContext(hashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_AuthenticationRequestHelper()
    self.weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(hashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_AuthenticationRequestHelper_2_HashMap_HttpServletRequest(hashMap, httpServletRequest):
    super.jinit_TagHelper_0()
    self.jfields_AuthenticationRequestHelper()
    self.weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(hashMap, httpServletRequest)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = httpServletRequest
    return self

func generateNewPassword_0():
    if ((self.weblisketSession != null) and (self.weblisketSession.getId_0() != null)):
        var startIndex = J.d_length_0(self.weblisketSession.getId_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (startIndex >= 8):
            return J.d_substring_1(self.weblisketSession.getId_0(), (((int(startIndex - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1("Error Generating New Password"))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("No Session Available For Generating New Password"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func newPassword_0():
    while true:
        var userName = self.request.getParameter_1(WeblisketSessionData.REMOVABLEUSERNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var email = self.request.getParameter_1(UserData.MAINEMAIL)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
            self.logUtil.putF_3((J.jstrs("Generating New Password For: ") + J.jstrs(userName)), self, "newPassword()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var userEntityInterface = UserEntityFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var userInterface = userEntityInterface.getUser_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.d_compareTo_1(userInterface.getMainEmail_0(), email) != 0):
            if ((userInterface.getSecondaryEmail_0() != null) and (J.d_compareTo_1(userInterface.getSecondaryEmail_0(), email) != 0)):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
                    self.logUtil.putF_3("Requested Email Is Not In User Profile", self, "newPassword()")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newPassword = generateNewPassword_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        userInterface.setPassword_1(newPassword)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newPasswordHashMap = userInterface.toPasswordHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        UserEntityFactory.getInstance_0().update_2(userName, newPasswordHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        NewPasswordEmail.new().jinit_NewPasswordEmail_3(self.abeClientInformation, userInterface, newPassword).process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
            self.logUtil.putF_3((J.jstrs("Generated New Password For: ") + J.jstrs(userName)), self, "newPassword()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "newPassword()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func changePassword_0():
    while true:
        var userName = self.request.getParameter_1(WeblisketSessionData.REMOVABLEUSERNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var passwordString = self.request.getParameter_1(WeblisketSessionData.REMOVABLEPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newPassword = self.request.getParameter_1(WeblisketSessionData.REMOVABLENEWPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newReenteredPassword = self.request.getParameter_1(WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
            self.logUtil.putF_3((J.jstrs("Changing Password For User: ") + J.jstrs(userName)), self, "changePassword()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var password = Password.new().jinit_Password_1(newPassword)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not J.d_booleanValue_0(password.isValid_0())):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
                self.logUtil.putF_3("New Password Is Not Valid", self, "changePassword()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.s_compareTo_1(newPassword, newReenteredPassword) != 0):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
                self.logUtil.putF_3("New Password Fields Do Not Match", self, "changePassword()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sessionPassword = self.weblisketSession.getPassword_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var userEntityInterface = UserEntityFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var userInterface = userEntityInterface.getUser_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var login = userEntityInterface.login_2(userName, passwordString)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.s_compareTo_1(login, GLOBALS2.LOGINSUCCESS) == 0):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
                self.logUtil.putF_3("Authentication Successful", self, "changePassword()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var newPasswordHashMap = password.toHashMap_1(null)
            if JThrowable.any_pending and JThrowable.pending != null: break
            UserEntityFactory.getInstance_0().update_2(userName, newPasswordHashMap)
            if JThrowable.any_pending and JThrowable.pending != null: break
            NewPasswordEmail.new().jinit_NewPasswordEmail_3(self.abeClientInformation, userInterface, newPassword).process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return true
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
            self.logUtil.putF_3("Authentication Failed", self, "changePassword()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4("Authentication Failed", self, "changePassword()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isRoleValid_3(userName, password, roles):
    while true:
        var userEntityInterface = UserEntityFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var userInterface = userEntityInterface.getUser_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (userInterface.getRole_0() == null):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
                self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Role is null: ") + J.jstrs(userInterface.getRole_0()))) + J.jstrs(" Valid Roles: "))) + J.jstrs(J.d_toString_0(roles))), self, "isRoleValid()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basicUserRoleArray = roles.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(basicUserRoleArray)
        if true:
            var index = 0
            while (index < size):
                var nextRole = basicUserRoleArray[index]
                if J.d_equals_1(userInterface.getRole_0().getBasicUserRole_0(), nextRole):
                    userInterface.validateSession_1(self.weblisketSession)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.request.removeAttribute_1(WeblisketSessionData.REMOVABLEUSERNAME)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.request.removeAttribute_1(WeblisketSessionData.REMOVABLEPASSWORD)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return true
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Role is not valid: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(J.d_toString_0(userInterface.getRole_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" Valid Roles: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(J.d_toString_0(roles))
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "isRoleValid()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "isRoleValid()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

