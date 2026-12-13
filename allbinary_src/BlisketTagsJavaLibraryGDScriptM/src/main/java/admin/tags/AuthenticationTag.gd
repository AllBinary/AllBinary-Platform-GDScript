# Generated Code Do Not Modify
# package admin.tags
class_name AuthenticationTag
extends CustomTagSupport

const jinterfaces_AuthenticationTag = " "
const jclassname_AuthenticationTag = "admin.tags.AuthenticationTag"
var logUtil = null
var command = null
var userName = null
var password = null
var newPassword = null
var roles = null
var propertiesHashMap = null

func jfields_AuthenticationTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AuthenticationTag_0():
    super.jinit_CustomTagSupport_0()
    self.jfields_AuthenticationTag()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userName = stringUtil.EMPTY_STRING
    self.password = stringUtil.EMPTY_STRING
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

func changePassword_0():
    while true:
        var anyType = AuthenticationRequestHelperFactory.new().jinit_AuthenticationRequestHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("changePassword", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68638 = J.d_booleanValue_0(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68638
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "changePassword()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func newPassword_0():
    while true:
        var anyType = AuthenticationRequestHelperFactory.new().jinit_AuthenticationRequestHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("newPassword", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69144 = J.d_booleanValue_0(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69144
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "newPassword()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func invalidateSession_0():
    while true:
        var anyType = AuthenticationHelperFactory.new().jinit_AuthenticationHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("invalidateSession", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var resultInteger = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69650 = J.d_intValue_0(resultInteger)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69650
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return 0
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "invalidateSession()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return 0
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return TagSupport.SKIP_BODY
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func isSessionOld_0():
    while true:
        var anyType = AuthenticationHelperFactory.new().jinit_AuthenticationHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("isSessionOld", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var resultBoolean = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70168 = J.d_booleanValue_0(resultBoolean)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70168
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "isSessionOld()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isRoleValid_0():
    while true:
        var anyType = AuthenticationRequestHelperFactory.new().jinit_AuthenticationRequestHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var methodParams = [J.d_getClass_0(self.userName), J.d_getClass_0(self.password), J.d_getClass_0(self.roles)]
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("isRoleValid", methodParams)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var methodArgs = [self.userName, self.password, self.roles]
        var resultBoolean = method.invoke_2(anyType, methodArgs)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70852 = J.d_booleanValue_0(resultBoolean)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70852
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "isRoleValid()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func validRole_0():
    while true:
        var anyType = AuthenticationHelperFactory.new().jinit_AuthenticationHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("validRole", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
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
        var anyType = AuthenticationHelperFactory.new().jinit_AuthenticationHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("invalidRole", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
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
        var anyType = AuthenticationHelperFactory.new().jinit_AuthenticationHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var methodParams = [J.d_getClass_0(self.roles)]
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("isAuthenticationSessionValid", methodParams)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var methodArgs = [self.roles]
        var resultBoolean = method.invoke_2(anyType, methodArgs)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN72550 = J.d_booleanValue_0(resultBoolean)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN72550
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "isAuthenticationSessionValid()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func processIfNewLogin_0():
    while true:
        var anyType = AuthenticationHelperFactory.new().jinit_AuthenticationHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var methodParams = [J.d_getClass_0(self.userName), J.d_getClass_0(self.password)]
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("processIfNewLogin", methodParams)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var methodArgs = [self.userName, self.password]
        var resultBoolean = method.invoke_2(anyType, methodArgs)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN73204 = J.d_booleanValue_0(resultBoolean)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN73204
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "processIfNewLogin()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func processInvalidation_0():
    while true:
        var anyType = AuthenticationHelperFactory.new().jinit_AuthenticationHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("processInvalidation", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var resultBoolean = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN73710 = J.d_booleanValue_0(resultBoolean)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN73710
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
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
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            var request = self.pageContext.getRequest_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" Request URI: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(request.getRequestURI_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.command != null):
            self.propertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.s_compareTo_1(self.command, GLOBALS2.NEWPASSWORD) == 0):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                    self.logUtil.putF_3("New Password", self, self.tagStrings.DO_START_TAG)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (not newPassword_0()):
                    self.pageContext.getOut_0().print_1("New Password Request Failed.<p/>")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return J.jstaticof(AuthenticationTag, "EVAL_BODY_INCLUDE")
                else:
                    self.pageContext.getOut_0().print_1("New Password Was Sent.<p/>")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return J.jstaticof(AuthenticationTag, "SKIP_BODY")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.s_compareTo_1(self.command, GLOBALS2.CHANGEPASSWORD) == 0):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                    self.logUtil.putF_3("Change Password", self, self.tagStrings.DO_START_TAG)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (not changePassword_0()):
                    self.pageContext.getOut_0().print_1("Password Change Attempt Failed.<p/>")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return J.jstaticof(AuthenticationTag, "EVAL_BODY_INCLUDE")
                else:
                    self.pageContext.getOut_0().print_1("Password Changed Successfully.<p/>")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return J.jstaticof(AuthenticationTag, "SKIP_BODY")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.s_compareTo_1(self.command, WeblisketSessionData.INVALIDATESESSION) == 0):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                    self.logUtil.putF_3("INVALIDATESESSION", self, self.tagStrings.DO_START_TAG)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var jreturnN76969 = invalidateSession_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN76969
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
                            return J.jstaticof(AuthenticationTag, "EVAL_BODY_INCLUDE")
                        else:
                            return J.jstaticof(AuthenticationTag, "SKIP_BODY")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    else:
                        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                            self.logUtil.putF_3("Role is not valid - Processing new login", self, self.tagStrings.DO_START_TAG)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.pageContext.getOut_0().print_1(invalidRole_0())
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        if (J.s_compareTo_1(self.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0):
                            return J.jstaticof(AuthenticationTag, "SKIP_BODY")
                        else:
                            return J.jstaticof(AuthenticationTag, "EVAL_BODY_INCLUDE")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                        self.logUtil.putF_3("Invalid Login", self, self.tagStrings.DO_START_TAG)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if ((((self.userName != null) and (J.s_compareTo_1(self.userName, stringUtil.EMPTY_STRING) != 0)) and (self.password != null)) and (J.s_compareTo_1(self.password, stringUtil.EMPTY_STRING) != 0)):
                        self.pageContext.getOut_0().print_1("Sorry your username and/or password is invalid.<p/>")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Major authentication error - userName: ").append_1(self.userName).append_1(" Password: ").append_1(self.password).append_1(" Command: ").append_1(self.command)), self, self.tagStrings.DO_START_TAG)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.s_compareTo_1(self.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0):
                    return TagSupport.SKIP_BODY
                else:
                    return TagSupport.EVAL_BODY_INCLUDE
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(AuthenticationTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(AuthenticationTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(AuthenticationTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

