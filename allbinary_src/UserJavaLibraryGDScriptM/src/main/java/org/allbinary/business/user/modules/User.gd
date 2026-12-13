# Generated Code Do Not Modify
# package org.allbinary.business.user.modules
class_name User
extends JObject

const jinterfaces_User = " UserInterface "
const jclassname_User = "org.allbinary.business.user.modules.User"
var logUtil = null
var userName = null
var prefixName = null
var firstName = null
var lastName = null
var middleName = null
var suffixName = null
var company = null
var positionAtCompany = null
var mainEmail = null
var secondaryEmail = null
var homePhone = null
var cellPhone = null
var workPhone = null
var otherContact = null
var electronicDevice = null
var fax = null
var role = null
var encryption = null
var secret = null
var password = null
var enable = null
var permissions = null
var userConfigurationInterface = null

func jfields_User():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_User_0():
    super.jinit_JObject_0()
    self.jfields_User()
    self.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.password = Password.new().jinit_Password_1(StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_User_1_HttpServletRequest(request):
    super.jinit_JObject_0()
    self.jfields_User()
    getFormData_1(RequestParams.new().jinit_RequestParams_1(request).toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance_1(getRole_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_User_1_HashMap(userHashMap):
    super.jinit_JObject_0()
    self.jfields_User()
    getFormData_1(userHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance_1(getRole_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_1(userHashMap):
    self.userName = UserName.new().jinit_UserName_1(userHashMap).get_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var passwordString = stringUtil.getNonNull_1(userHashMap.get_1(UserData.PASSWORD))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (stringValidationUtil.isEmpty_1(self.userName) and stringValidationUtil.isEmpty_1(passwordString)):
        self.userName = stringUtil.getNonNull_1(userHashMap.get_1(WeblisketSessionData.REMOVABLEUSERNAME))
        if JThrowable.any_pending and JThrowable.pending != null: return
        passwordString = stringUtil.getNonNull_1(userHashMap.get_1(WeblisketSessionData.REMOVABLEPASSWORD))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var encryption = stringUtil.getNonNull_1(userHashMap.get_1(EntryData.getInstance_0().ENCRYPTION))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var secret = stringUtil.getNonNull_1(userHashMap.get_1(UserData.SECRET))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.password = Password.new().jinit_Password_1(passwordString)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.prefixName = stringUtil.getNonNull_1(userHashMap.get_1(UserData.PREFIXNAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.firstName = stringUtil.getNonNull_1(userHashMap.get_1(UserData.FIRSTNAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.lastName = stringUtil.getNonNull_1(userHashMap.get_1(UserData.LASTNAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.middleName = stringUtil.getNonNull_1(userHashMap.get_1(UserData.MIDDLENAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.suffixName = stringUtil.getNonNull_1(userHashMap.get_1(UserData.SUFFIXNAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.company = stringUtil.getNonNull_1(userHashMap.get_1(UserData.COMPANY))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.positionAtCompany = stringUtil.getNonNull_1(userHashMap.get_1(UserData.POSITIONATCOMPANY))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mainEmail = stringUtil.getNonNull_1(userHashMap.get_1(UserData.MAINEMAIL))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.secondaryEmail = stringUtil.getNonNull_1(userHashMap.get_1(UserData.SECONDARYEMAIL))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.homePhone = stringUtil.getNonNull_1(userHashMap.get_1(UserData.HOMEPHONE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cellPhone = stringUtil.getNonNull_1(userHashMap.get_1(UserData.CELLPHONE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workPhone = stringUtil.getNonNull_1(userHashMap.get_1(UserData.WORKPHONE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.otherContact = stringUtil.getNonNull_1(userHashMap.get_1(UserData.OTHERCONTACT))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.electronicDevice = stringUtil.getNonNull_1(userHashMap.get_1(UserData.ELECTRONICDEVICE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fax = stringUtil.getNonNull_1(userHashMap.get_1(UserData.FAX))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.role = UserRoleB.getRole_1(userHashMap.get_1(J.d_toString_0(UserRoleData.NAME)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.permissions = stringUtil.getNonNull_1(userHashMap.get_1(UserData.PERMISSIONS))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((not stringValidationUtil.isEmpty_1(self.permissions)) and (J.s_compareTo_1(self.permissions, StoreFrontData.getInstance_0().NAME) == 0)):
        self.permissions = stringUtil.getNonNull_1(userHashMap.get_1(StoreFrontData.getInstance_0().NAME))
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (self.permissions == null):
        self.permissions = "No Permissions"
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.enable = stringUtil.getNonNull_1(userHashMap.get_1(EntryData.getInstance_0().ENABLE))
    if JThrowable.any_pending and JThrowable.pending != null: return

func isValid_0():
    while true:
        var valid = true
        if (not J.d_booleanValue_0(UserName.getInstance_0().isValid_1(self.userName))):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not J.d_booleanValue_0(self.password.isValid_0())):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringValidationUtil = StringValidationUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(self.firstName, 1, UserData.MAXLEN)):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(self.lastName, 1, UserData.MAXLEN)):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((not stringValidationUtil.isValidRequired_3(self.mainEmail, 1, UserData.MAXLEN)) or (J.s_indexOf_1(self.mainEmail, "@") == (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        return valid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VALIDATIONERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4("Failed to validate form", self, commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringValidationUtil = StringValidationUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(UserName.getValidationInfo_1(self.userName))
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.password.getValidationInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(self.firstName, 1, UserData.MAXLEN)):
            stringBuffer.append_1("Please enter a valid First Name.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(self.lastName, 1, UserData.MAXLEN)):
            stringBuffer.append_1("Please enter a valid Last Name.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((not stringValidationUtil.isValidRequired_3(self.mainEmail, 1, UserData.MAXLEN)) or (J.s_indexOf_1(self.mainEmail, "@") == (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
            stringBuffer.append_1("Please enter a valid email address.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN73720 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN73720
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Validating Form"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func setUserName_1(value):
    self.userName = value

func setPrefixName_1(value):
    self.prefixName = value

func setFirstName_1(value):
    self.firstName = value

func setLastName_1(value):
    self.lastName = value

func setMiddleName_1(value):
    self.middleName = value

func setSuffixName_1(value):
    self.suffixName = value

func setCompany_1(value):
    self.company = value

func setPositionAtCompany_1(value):
    self.positionAtCompany = value

func setMainEmail_1(value):
    self.mainEmail = value

func setSecondaryEmail_1(value):
    self.secondaryEmail = value

func setHomePhone_1(value):
    self.homePhone = value

func setCellPhone_1(value):
    self.cellPhone = value

func setWorkPhone_1(value):
    self.workPhone = value

func setOtherContact_1(value):
    self.otherContact = value

func setElectronicContact_1(value):
    self.electronicDevice = value

func setFax_1(value):
    self.fax = value

func setRole_1(role):
    self.role = role

func setPermissions_1(value):
    self.permissions = value

func setEncryption_1(value):
    self.encryption = value

func setSecret_1(value):
    self.secret = value

func setPassword_1(value):
    self.password.set_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func enable_0():
    setEnable_1("Yes")
    if JThrowable.any_pending and JThrowable.pending != null: return

func disable_0():
    setEnable_1("No")
    if JThrowable.any_pending and JThrowable.pending != null: return

func setEnable_1(enable):
    self.enable = enable

func getUserName_0():
    return self.userName

func getPrefixName_0():
    return self.prefixName

func getFirstName_0():
    return self.firstName

func getLastName_0():
    return self.lastName

func getMiddleName_0():
    return self.middleName

func getSuffixName_0():
    return self.suffixName

func getCompany_0():
    return self.company

func getPositionAtCompany_0():
    return self.positionAtCompany

func getMainEmail_0():
    return self.mainEmail

func getSecondaryEmail_0():
    return self.secondaryEmail

func getHomePhone_0():
    return self.homePhone

func getCellPhone_0():
    return self.cellPhone

func getWorkPhone_0():
    return self.workPhone

func getOtherContact_0():
    return self.otherContact

func getElectronicContact_0():
    return self.electronicDevice

func getFax_0():
    return self.fax

func getRole_0():
    return self.role

func getPermissions_0():
    return self.permissions

func getEncryption_0():
    return self.encryption

func getSecret_0():
    return self.secret

func getPassword_0():
    return self.password.get_0()

func toVector_0():
    var values = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.userName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.prefixName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.firstName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.lastName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.middleName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.suffixName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.company)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.positionAtCompany)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.mainEmail)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.secondaryEmail)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.homePhone)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.cellPhone)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.workPhone)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.otherContact)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.electronicDevice)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.fax)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(J.d_toString_0(getRole_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userConfigurationDomDocumentMapping = UserConfigurationDomDocumentMapping.new().jinit_UserConfigurationDomDocumentMapping_1(getUserConfigurationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(userConfigurationDomDocumentMapping.toDomDocumentString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.permissions)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.addAllList_1(self.password.toVector_1(self.secret))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.enable)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return values

func toHashMap_0():
    var values = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.USERNAME, self.userName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.PREFIXNAME, self.prefixName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.FIRSTNAME, self.firstName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.LASTNAME, self.lastName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.MIDDLENAME, self.middleName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.SUFFIXNAME, self.suffixName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.COMPANY, self.company)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.POSITIONATCOMPANY, self.positionAtCompany)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.MAINEMAIL, self.mainEmail)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.SECONDARYEMAIL, self.secondaryEmail)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.HOMEPHONE, self.homePhone)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.CELLPHONE, self.cellPhone)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.WORKPHONE, self.workPhone)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.OTHERCONTACT, self.otherContact)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.ELECTRONICDEVICE, self.electronicDevice)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.FAX, self.fax)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (getRole_0() != null):
        values.put_2(J.d_toString_0(UserRoleData.NAME), J.d_toString_0(getRole_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userConfigurationDomDocumentMapping = UserConfigurationDomDocumentMapping.new().jinit_UserConfigurationDomDocumentMapping_1(getUserConfigurationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.CONFIGURATION, userConfigurationDomDocumentMapping.toDomDocumentString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.PERMISSIONS, self.permissions)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.putAll_1(self.password.toHashMap_1(self.secret))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(EntryData.getInstance_0().ENABLE, self.enable)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(EntryData.getInstance_0().LASTMODIFIED, time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return values

func toPasswordHashMap_0():
    return self.password.toHashMap_1(self.secret)

func validateSession_1(weblisketSession):
    weblisketSession.setAuthenticated_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    weblisketSession.setRole_1(getRole_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    weblisketSession.setUserName_1(getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSession_1(weblisketSession):
    pass

func isSessionValid_0():
    return true

func getKey_0():
    return self.userName

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getUserConfigurationInterface_0():
    return self.userConfigurationInterface

func setUserConfigurationInterface_1(userConfigurationInterface):
    self.userConfigurationInterface = userConfigurationInterface

