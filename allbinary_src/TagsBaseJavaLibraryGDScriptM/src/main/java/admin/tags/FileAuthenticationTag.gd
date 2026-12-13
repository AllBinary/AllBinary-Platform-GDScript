# Generated Code Do Not Modify
# package admin.tags
class_name FileAuthenticationTag
extends CustomTagSupport

const jinterfaces_FileAuthenticationTag = " "
const jclassname_FileAuthenticationTag = "admin.tags.FileAuthenticationTag"
var logUtil = null
var attemptsInteger = null
var weblisketSession = null
var request = null
var command = null
var userName = null
var password = null
var newPassword = null
var authenticated = null
var sessionUserName = null
var role = null
var timeout = null
var roles = null

func jfields_FileAuthenticationTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_FileAuthenticationTag_0():
    super.jinit_CustomTagSupport_0()
    self.jfields_FileAuthenticationTag()
    pass
    return self

func setCommand_1(command):
    self.command = command

func setUserName_1(userName):
    self.userName = userName

func setPassword_1(value):
    self.password = value

func setNewPassword_1(value):
    self.newPassword = value

func setRoles_1(values):
    self.roles = values

func makeSessionValid_2(storedRole, userName):
    self.weblisketSession.setAuthenticated_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.weblisketSession.setRole_1(storedRole)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.weblisketSession.setUserName_1(userName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.request.removeAttribute_1(WeblisketSessionData.REMOVABLEUSERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.request.removeAttribute_1(WeblisketSessionData.REMOVABLEPASSWORD)
    if JThrowable.any_pending and JThrowable.pending != null: return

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

func nextAttempt_0():
    if ((self.attemptsInteger != null) and (J.d_intValue_0(self.attemptsInteger) > 0)):
        self.weblisketSession.setAttempts_1((J.d_intValue_0(self.attemptsInteger) + 1))
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.weblisketSession.setAttempts_1(1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func changePassword_0():
    while true:
        var userName = self.request.getParameter_1(WeblisketSessionData.REMOVABLEUSERNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var password = self.request.getParameter_1(WeblisketSessionData.REMOVABLEPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newPassword = self.request.getParameter_1(WeblisketSessionData.REMOVABLENEWPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newReenteredPassword = self.request.getParameter_1(WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.s_compareTo_1(newPassword, newReenteredPassword) != 0):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var installerInfo = InstallerInfo.new().jinit_InstallerInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if installerInfo.isValid_2(userName, password):
            installerInfo.setPassword_1(newPassword)
            if JThrowable.any_pending and JThrowable.pending != null: break
            installerInfo.write_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.weblisketSession.setUserName_1(userName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.weblisketSession.setPassword_1(newPassword)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return true
        if JThrowable.any_pending and JThrowable.pending != null: break
        return false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "invalidateSession()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func invalidateSession_0():
    while true:
        self.weblisketSession.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70387 = J.d_intValue_0(TagSupport.EVAL_BODY_INCLUDE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70387
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "invalidateSession()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return 0
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return TagSupport.SKIP_BODY
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func isSessionOld_0():
    while true:
        if (self.role != null):
            var timeCreated = self.weblisketSession.getCreationTime_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var sessionTimout = self.role.getSessionTimeout_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var calendar = Calendar.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var timeFirst = (calendar.getTimeInMillis_0() - sessionTimout)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (timeFirst > timeCreated):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATION):
                    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1("Session Is Old - Timeout: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.appendlong_1(sessionTimout)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" Eval: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.appendlong_1(timeFirst)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" > ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.appendlong_1(timeCreated)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "isSessionOld()")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var jreturnN71305 = J.d_booleanValue_0(true)
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN71305
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().AUTHENTICATION):
                self.logUtil.putF_3("Role Is Not In Session", self, "isSessionOld()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN71339 = J.d_booleanValue_0(isRarelyUsedSession_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN71339
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "isSessionOld()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isRarelyUsedSession_0():
    if (self.role != null):
        var timeCreated = self.weblisketSession.getCreationTime_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var lastAccess = self.weblisketSession.getLastAccessedTime_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var timePassed = self.role.getSessionInactivityTimeout_0()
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
            stringBuffer.appendlong_1(timePassed)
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

func isRoleValid_0():
    while true:
        makeSessionValid_2(BasicUserRoleFactory.getInstance_0().INSTALLER, self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN72356 = J.d_booleanValue_0(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN72356
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "isRoleValid()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func validRole_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Trying New login<p>")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN72663 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN72663
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to set valid role"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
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
        stringBuffer.append_1("Sorry your username and password is invalid on this page.")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Trying New login<p>")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN73054 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN73054
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to set role invalid"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "invalidRole()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isAuthenticationSessionValid_0():
    while true:
        if BooleanUtil.getInstance_0().getFromString_1(self.authenticated):
            var size = self.roles.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index < size):
                    var mustBeOfRole = self.roles.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if ((self.sessionUserName != null) and self.role.equals_1(mustBeOfRole)):
                        var jreturnN73560 = J.d_booleanValue_0(true)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        return jreturnN73560
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN73657 = J.d_booleanValue_0(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN73657
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN73688 = J.d_booleanValue_0(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN73688
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "isAuthenticationSessionValid()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func processIfNewLogin_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Starting for User: ") + J.jstrs(self.userName))) + J.jstrs(" Attempt: "))) + J.jstr(self.weblisketSession.getAttempts_0())), self, "processIfNewLogin()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((((self.userName != null) and (J.s_compareTo_1(self.userName, StringUtil.getInstance_0().EMPTY_STRING) != 0)) and (self.password != null)) and (J.s_compareTo_1(self.password, StringUtil.getInstance_0().EMPTY_STRING) != 0)):
            var login = null
            var installerInfo = InstallerInfo.new().jinit_InstallerInfo_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if installerInfo.isValid_2(self.userName, self.password):
                login = GLOBALS2.LOGINSUCCESS
            else:
                login = GLOBALS2.LOGINFAILED
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.s_compareTo_1(login, GLOBALS2.LOGINSUCCESS) == 0):
                self.weblisketSession.setAttempts_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var jreturnN74540 = J.d_booleanValue_0(true)
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN74540
            if JThrowable.any_pending and JThrowable.pending != null: break
            nextAttempt_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN74586 = J.d_booleanValue_0(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN74586
        if JThrowable.any_pending and JThrowable.pending != null: break
        nextAttempt_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN74632 = J.d_booleanValue_0(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN74632
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "processIfNewLogin()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func processInvalidation_0():
    while true:
        if BooleanUtil.getInstance_0().getFromString_1(self.timeout):
            invalidateSession_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN74934 = J.d_booleanValue_0(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN74934
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            self.weblisketSession.setTimeout_1(BooleanFactory.getInstance_0().TRUE_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN75020 = J.d_booleanValue_0(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN75020
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "isSetToInvalidate()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func doStartTag_0():
    while true:
        var stringUtil = StringUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.request = self.pageContext.getRequest_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.weblisketSession = BasicWeblisketSession.new().jinit_BasicWeblisketSession_1(self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        getFormData_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            self.logUtil.putF_3("Started", self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.command != null):
            if (J.s_compareTo_1(self.command, GLOBALS2.CHANGEPASSWORD) == 0):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                    self.logUtil.putF_3("Change Password", self, self.tagStrings.DO_START_TAG)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (not changePassword_0()):
                    self.pageContext.getOut_0().print_1("Password Change Attempt Failed.<p>")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return J.jstaticof(FileAuthenticationTag, "EVAL_BODY_INCLUDE")
                else:
                    self.pageContext.getOut_0().print_1("Password Changed Successfully.<p>")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return J.jstaticof(FileAuthenticationTag, "SKIP_BODY")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.s_compareTo_1(self.command, WeblisketSessionData.INVALIDATESESSION) == 0):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                    self.logUtil.putF_3("INVALIDATESESSION", self, self.tagStrings.DO_START_TAG)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var jreturnN78239 = invalidateSession_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN78239
            else:
                if isSessionOld_0():
                    if processInvalidation_0():
                        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                            self.logUtil.putF_3("Processing Invalidation", self, self.tagStrings.DO_START_TAG)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.pageContext.getOut_0().print_1("Please login again.<p>")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        if (J.s_compareTo_1(self.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0):
                            return TagSupport.SKIP_BODY
                        else:
                            return TagSupport.EVAL_BODY_INCLUDE
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    else:
                        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                            self.logUtil.putF_3("Preparing session for invalidation", self, self.tagStrings.DO_START_TAG)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        if (J.s_compareTo_1(self.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0):
                            return TagSupport.SKIP_BODY
                        else:
                            return TagSupport.EVAL_BODY_INCLUDE
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if ((((((self.userName == null) or (J.s_compareTo_1(self.userName, stringUtil.EMPTY_STRING) == 0))) and (((self.password == null) or (J.s_compareTo_1(self.password, stringUtil.EMPTY_STRING) == 0)))) and (self.roles != null)) and isAuthenticationSessionValid_0()):
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                        self.logUtil.putF_3("Authenticated session is valid", self, self.tagStrings.DO_START_TAG)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_compareTo_1(self.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0):
                        return TagSupport.EVAL_BODY_INCLUDE
                    else:
                        return TagSupport.SKIP_BODY
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (((self.userName != null) and (self.password != null)) and processIfNewLogin_0()):
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                        self.logUtil.putF_3("Processing new login.", self, self.tagStrings.DO_START_TAG)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if isRoleValid_0():
                        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                            self.logUtil.putF_3("Role is valid - Processing new login", self, self.tagStrings.DO_START_TAG)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.pageContext.getOut_0().print_1(validRole_0())
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        if (J.s_compareTo_1(self.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0):
                            return J.jstaticof(FileAuthenticationTag, "EVAL_BODY_INCLUDE")
                        else:
                            return J.jstaticof(FileAuthenticationTag, "SKIP_BODY")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    else:
                        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                            self.logUtil.putF_3("Role is not valid - Processing new login", self, self.tagStrings.DO_START_TAG)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.pageContext.getOut_0().print_1(invalidRole_0())
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        if (J.s_compareTo_1(self.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0):
                            return J.jstaticof(FileAuthenticationTag, "SKIP_BODY")
                        else:
                            return J.jstaticof(FileAuthenticationTag, "EVAL_BODY_INCLUDE")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                        self.logUtil.putF_3("Invalid Login", self, self.tagStrings.DO_START_TAG)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if ((((self.userName != null) and (J.s_compareTo_1(self.userName, StringUtil.getInstance_0().EMPTY_STRING) != 0)) and (self.password != null)) and (J.s_compareTo_1(self.password, StringUtil.getInstance_0().EMPTY_STRING) != 0)):
                        self.pageContext.getOut_0().print_1("Sorry your username and/or password is invalid.<p>")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1("Major authentication error - userName: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(self.userName)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" Password: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(self.password)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" Command: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(self.command)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.tagStrings.DO_START_TAG)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.s_compareTo_1(self.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0):
                    return TagSupport.SKIP_BODY
                else:
                    return TagSupport.EVAL_BODY_INCLUDE
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(FileAuthenticationTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(FileAuthenticationTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(FileAuthenticationTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

