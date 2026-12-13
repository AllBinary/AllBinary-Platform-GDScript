# Generated Code Do Not Modify
# package org.allbinary.business.user.username
class_name UserName
extends JObject

const jinterfaces_UserName = " "
const jclassname_UserName = "org.allbinary.business.user.username.UserName"
var logUtil = null
var userName = null
static var instance = null
static func jget_instance():
    jclinit_UserName()
    return instance
static func jset_instance(value):
    jclinit_UserName()
    instance = value
    return value

static var jclinitstate_UserName = false
static func jclinit_UserName():
    if jclinitstate_UserName:
        return
    jclinitstate_UserName = true
    instance = UserName.new().jinit_UserName_0()

func jfields_UserName():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_UserName()
    return UserName.instance

func jinit_UserName_0():
    jclinit_UserName()
    super.jinit_JObject_0()
    self.jfields_UserName()
    pass
    return self

func jinit_UserName_1(hashMap):
    jclinit_UserName()
    super.jinit_JObject_0()
    self.jfields_UserName()
    self.userName = hashMap.get_1(UserData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var jreturnN68097 = isValid_1(self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68097
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to validate form", self, "isUserNameValid()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func get_0():
    return self.userName

func isValid_1(aUserName):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var booleanFactory = BooleanFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var valid = booleanFactory.TRUE
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VALIDATION):
            self.logUtil.putF_3((J.jstrs("UserName: ") + J.jstrs(aUserName)), self, commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not StringValidationUtil.getInstance_0().isValidRequired_3(aUserName, 5, UserData.MAXLEN)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VALIDATION):
                self.logUtil.putF_3("UserName is invalid", self, commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            valid = booleanFactory.FALSE
        if JThrowable.any_pending and JThrowable.pending != null: break
        return valid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to validate form", self, commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func getValidationInfo_1(aUserName):
    jclinit_UserName()
    if (not StringValidationUtil.getInstance_0().isValidRequired_3(aUserName, 5, UserData.MAXLEN)):
        return "Please enter a User Name with more than 5 characters.<br/>"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return StringUtil.getInstance_0().EMPTY_STRING

