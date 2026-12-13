# Generated Code Do Not Modify
# package admin.taghelpers
class_name AuthenticationHelper
extends TagHelper

const jinterfaces_AuthenticationHelper = " "
const jclassname_AuthenticationHelper = "admin.taghelpers.AuthenticationHelper"
var logUtil = null
var weblisketSession = null
var authenticated = null
var sessionUserName = null
var role = null
var timeout = null
var attemptsInteger = null

func jfields_AuthenticationHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AuthenticationHelper_2_HashMap_PageContext(hashMap, pageContext):
    self.jinit_AuthenticationHelper_2_HashMap_HttpServletRequest(hashMap, pageContext.getRequest_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_AuthenticationHelper_2_HashMap_HttpServletRequest(hashMap, httpServletRequest):
    super.jinit_TagHelper_0()
    self.jfields_AuthenticationHelper()
    self.weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(hashMap, httpServletRequest)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATION):
        self.logUtil.putF_3(outputSessionInfo_0(), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.authenticated = self.weblisketSession.getAuthentication_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.sessionUserName = self.weblisketSession.getUserName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.role = self.weblisketSession.getRole_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.attemptsInteger = self.weblisketSession.getAttempts_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeout = self.weblisketSession.getTimeout_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func invalidateSession_0():
    while true:
        self.weblisketSession.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68825 = TagSupport.EVAL_BODY_INCLUDE
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68825
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "invalidateSession()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isSessionOld_0():
    if (self.role != null):
        var timeCreated = self.weblisketSession.getCreationTime_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var sessionTimout = self.role.getSessionTimeout_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var timeFirst = (calendar.getTimeInMillis_0() - sessionTimout)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (timeFirst > timeCreated):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATION):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1("Session Is Old - Timeout: ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.appendlong_1(sessionTimout)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(" Eval: ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.appendlong_1(timeFirst)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(" > ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.appendlong_1(timeCreated)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "isSessionOld()")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATION):
            self.logUtil.putF_3("Role Is Not In Session", self, "isSessionOld()")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return isRarelyUsedSession_0()

func isRarelyUsedSession_0():
    if (self.role != null):
        var timeCreated = self.weblisketSession.getCreationTime_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var lastAccess = self.weblisketSession.getLastAccessedTime_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var inactivityAllowed = self.role.getSessionInactivityTimeout_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var timeFirst = (calendar.getTimeInMillis_0() - lastAccess)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATION):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Session Is Rarely Used - Timeout: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.appendlong_1(lastAccess)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(" Eval: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.appendlong_1(timeFirst)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(" > ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.appendlong_1(inactivityAllowed)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "isRarelyUsedSession()")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATION):
            self.logUtil.putF_3("Role Is Not In Session", self, "isRarelyUsedSession()")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return false

func validRole_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Trying New login<p/>")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70617 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70617
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to set valid role"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "validRole()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func invalidRole_0():
    while true:
        self.weblisketSession.setAuthenticated_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Sorry your username and password is invalid on this page. ")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Trying New login<p/>")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70997 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70997
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to set role invalid"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "invalidRole()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isAuthenticated_0():
    if BooleanUtil.getInstance_0().getFromString_1(self.authenticated):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isAuthenticationSessionValid_1(roles):
    while true:
        if (self.role != null):
            if isAuthenticated_0():
                if (self.sessionUserName != null):
                    var basicUserRole = self.role.getBasicUserRole_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var basicUserRoleArray = roles.toArray_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var size = J.jlen(basicUserRoleArray)
                    if true:
                        var index = 0
                        while (index < size):
                            var mustBeOfRole = basicUserRoleArray[index]
                            if basicUserRole.equals_1(mustBeOfRole):
                                if basicUserRole.equals_1(UserRoleFactory.getInstance_0().CUSTOMER):
                                    var userEntityInterface = UserEntityFactory.getInstance_0()
                                    if JThrowable.any_pending and JThrowable.pending != null: break
                                    var userInterface = userEntityInterface.getUser_1(self.sessionUserName)
                                    if JThrowable.any_pending and JThrowable.pending != null: break
                                    if (not J.d_booleanValue_0(userInterface.isSessionValid_0())):
                                        return false
                                    if JThrowable.any_pending and JThrowable.pending != null: break
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                return true
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            index = J.jint(index + 1)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATION):
                self.logUtil.putF_3("Role Is Not In Session", self, "isAuthenticationSessionValid()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "isAuthenticatedSessionValid()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func nextAttempt_0():
    if ((self.attemptsInteger != null) and (J.d_intValue_0(self.attemptsInteger) > 0)):
        self.weblisketSession.setAttempts_1((J.d_intValue_0(self.attemptsInteger) + 1))
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.weblisketSession.setAttempts_1(1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processIfNewLogin_2(userName, password):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR):
            self.logUtil.putF_3((J.jstrs("Starting: ") + J.jstrs(userName)), self, "processIfNewLogin()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((((userName != null) and (J.s_compareTo_1(userName, StringUtil.getInstance_0().EMPTY_STRING) != 0)) and (password != null)) and (J.s_compareTo_1(password, StringUtil.getInstance_0().EMPTY_STRING) != 0)):
            var login = null
            var userEntityInterface = UserEntityFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            login = userEntityInterface.login_2(userName, password)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.s_compareTo_1(login, GLOBALS2.LOGINSUCCESS) == 0):
                var userInterface = userEntityInterface.getUser_1(userName)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if J.d_booleanValue_0(userInterface.isSessionValid_0()):
                    self.weblisketSession.setAttempts_1(0)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return true
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            nextAttempt_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        nextAttempt_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "processIfNewLogin()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func processInvalidation_0():
    while true:
        if BooleanUtil.getInstance_0().getFromString_1(self.timeout):
            invalidateSession_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return true
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            self.weblisketSession.setTimeout_1(BooleanFactory.getInstance_0().TRUE_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATIONERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "processInvalidation()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func outputSessionInfo_0():
    while true:
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var timeCreated = self.weblisketSession.getCreationTime_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var lastAccess = self.weblisketSession.getLastAccessedTime_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1((J.jstrs((J.jstrs("Time Since Last Access: ") + J.jstr(((calendar.getTimeInMillis_0() - lastAccess))))) + J.jstrs("<br/>\n")))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.role != null):
            stringBuffer.append_1("Auth: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.authenticated)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" UserName: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.sessionUserName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" Role: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(J.d_toString_0(self.role))
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("<br/>\n")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Time Left: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendlong_1(((self.role.getSessionTimeout_0() - ((calendar.getTimeInMillis_0() - timeCreated)))))
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("<br/>\n")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Inactivity Time Allowed: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendlong_1(self.role.getSessionTimeout_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("<br/>\n")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Inactivity Time Allowed: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendlong_1(self.role.getSessionInactivityTimeout_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("<br/>\n")
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            stringBuffer.append_1("Role Is Not Set<br/>\n")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN74755 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN74755
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return "Error"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getRole_0():
    return self.role

