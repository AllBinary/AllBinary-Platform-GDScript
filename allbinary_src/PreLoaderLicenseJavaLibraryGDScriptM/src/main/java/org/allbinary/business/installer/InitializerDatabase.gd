# Generated Code Do Not Modify
# package org.allbinary.business.installer
class_name InitializerDatabase
extends JObject

const jinterfaces_InitializerDatabase = " "
const jclassname_InitializerDatabase = "org.allbinary.business.installer.InitializerDatabase"
var logUtil = null
var adminDbUserName = null
var adminDbPassword = null
var adminJdbcDriver = null
var adminSchema = null
var adminServer = null
var adminPort = null
var initDb = null
static var MAXDB = 30
static func jget_MAXDB():
    return MAXDB
static func jset_MAXDB(value):
    MAXDB = value
    return value
static var MAX = 16
static func jget_MAX():
    return MAX
static func jset_MAX(value):
    MAX = value
    return value
static var MIN = 4
static func jget_MIN():
    return MIN
static func jset_MIN(value):
    MIN = value
    return value
static var MINPASSWORD = 0
static func jget_MINPASSWORD():
    return MINPASSWORD
static func jset_MINPASSWORD(value):
    MINPASSWORD = value
    return value

func jfields_InitializerDatabase():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InitializerDatabase_2_AbeClientInformationInterface_Map(abeClientInformation, map):
    super.jinit_JObject_0()
    self.jfields_InitializerDatabase()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var keys = map.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var keyArray = keys.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = J.jlen(keyArray)
    if true:
        var index = 0
        while (index < size):
            var key = keyArray[index]
            var values = map.get_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            hashMap.put_2(J.jnewstring(key), J.jnewstring(values[0]))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1("key: ")
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1(" Value: ")
            if JThrowable.any_pending and JThrowable.pending != null: return self
            stringBuffer.append_1(values[0])
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "getFormData()")
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_2(abeClientInformation, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_InitializerDatabase_2_AbeClientInformationInterface_HashMap(abeClientInformation, initHashMap):
    super.jinit_JObject_0()
    self.jfields_InitializerDatabase()
    getFormData_2(abeClientInformation, initHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_2(abeClientInformation, hashMap):
    while true:
        var initializerData = InitializerData.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        setAdminDbUserName_1(hashMap.get_1(initializerData.DBUSER))
        if JThrowable.any_pending and JThrowable.pending != null: break
        setAdminDbPassword_1(hashMap.get_1(initializerData.DBPASSWORD))
        if JThrowable.any_pending and JThrowable.pending != null: break
        setAdminJdbcDriver_1(hashMap.get_1(initializerData.ADMINJDBCDRIVER))
        if JThrowable.any_pending and JThrowable.pending != null: break
        setAdminSchema_1(hashMap.get_1(initializerData.ADMINSCHEMA))
        if JThrowable.any_pending and JThrowable.pending != null: break
        setAdminServer_1(hashMap.get_1(initializerData.ADMINSERVER))
        if JThrowable.any_pending and JThrowable.pending != null: break
        setAdminPort_1(hashMap.get_1(initializerData.ADMINPORT))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var dbConnectionInfo = DbConnectionInfo.new().jinit_DbConnectionInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var adminDbName = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: break
        dbConnectionInfo.setJdbcDriver_1(getAdminJdbcDriver_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        dbConnectionInfo.setName_1(adminDbName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        dbConnectionInfo.setUserName_1(getAdminDbUserName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        dbConnectionInfo.setPassword_1(getAdminDbPassword_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        dbConnectionInfo.setSchema_1(getAdminSchema_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        dbConnectionInfo.setServer_1(getAdminServer_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        dbConnectionInfo.setPort_1(getAdminPort_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.initDb = DynamicInitDb.new().jinit_DynamicInitDb_2(abeClientInformation, dbConnectionInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Unable to get form data", self, "getFormData()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isJdbcDriverValid_1(jdbcDriverClassPathString):
    while true:
        Class.forName_1(jdbcDriverClassPathString).newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isValid_0():
    var isValid = true
    if (not isJdbcDriverValid_1(self.adminJdbcDriver)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidRequired_3(self.adminDbUserName, InitializerDatabase.MIN, InitializerDatabase.MAX)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidNotRequired_3(self.adminDbPassword, InitializerDatabase.MINPASSWORD, InitializerDatabase.MAX)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return isValid

func getJdbcDriverValidationInfo_1(jdbcDriver):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("The JDBC driver (")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(jdbcDriver)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(") you have provided is not valid.<br/>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func getInvalidInfo_0():
    var isValid = true
    var isJdbcDriversValid = true
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not isJdbcDriverValid_1(self.adminJdbcDriver)):
        isJdbcDriversValid = false
        stringBuffer.append_1(getJdbcDriverValidationInfo_1(getAdminJdbcDriver_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.adminDbUserName, InitializerDatabase.MIN, InitializerDatabase.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Admin username should be < ") + J.jstr(InitializerDatabase.MAX))) + J.jstrs(" and > "))) + J.jstr(InitializerDatabase.MIN))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.adminDbPassword, InitializerDatabase.MINPASSWORD, InitializerDatabase.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Admin password should be < ") + J.jstr(InitializerDatabase.MAX))) + J.jstrs(" and > "))) + J.jstr(InitializerDatabase.MINPASSWORD))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not isJdbcDriversValid):
        stringBuffer.append_1(InitializerData.getInstance_0().getJdbcDriverSolutionInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createUsers_0():
    while true:
        self.initDb.addUsers_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Unable to Create Users", self, "createUsers()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func createDatabases_0():
    while true:
        self.initDb.addDatabases_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Unable to Create Databases", self, "createDatabases()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func createTables_0():
    while true:
        self.initDb.addTables_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Unable to Create Tables", self, "createTables()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getAdminDbUserName_0():
    return self.adminDbUserName

func setAdminDbUserName_1(adminDbUserName):
    self.adminDbUserName = adminDbUserName

func getAdminDbPassword_0():
    return self.adminDbPassword

func setAdminDbPassword_1(adminDbPassword):
    self.adminDbPassword = adminDbPassword

func getAdminJdbcDriver_0():
    return self.adminJdbcDriver

func setAdminJdbcDriver_1(adminJdbcDriver):
    self.adminJdbcDriver = adminJdbcDriver

func getAdminSchema_0():
    return self.adminSchema

func setAdminSchema_1(adminSchema):
    self.adminSchema = adminSchema

func getAdminServer_0():
    return self.adminServer

func setAdminServer_1(adminServer):
    self.adminServer = adminServer

func getAdminPort_0():
    return self.adminPort

func setAdminPort_1(adminPort):
    self.adminPort = adminPort

