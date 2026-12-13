# Generated Code Do Not Modify
# package org.allbinary.business.installer
class_name Initializer
extends JObject

const jinterfaces_Initializer = " "
const jclassname_Initializer = "org.allbinary.business.installer.Initializer"
var logUtil = null
var userJdbcDriver = null
var userName = null
var userUserName = null
var userPassword = null
var userSchema = null
var userServer = null
var userPort = null
var historyJdbcDriver = null
var historyName = null
var historyUserName = null
var historyPassword = null
var historySchema = null
var historyServer = null
var historyPort = null
var logJdbcDriver = null
var logName = null
var logUserName = null
var logPassword = null
var logSchema = null
var logServer = null
var logPort = null
var inventoryJdbcDriver = null
var inventoryName = null
var inventoryUserName = null
var inventoryPassword = null
var inventorySchema = null
var inventoryServer = null
var inventoryPort = null
var staticPagesJdbcDriver = null
var staticPagesName = null
var staticPagesUserName = null
var staticPagesPassword = null
var staticPagesSchema = null
var staticPagesServer = null
var staticPagesPort = null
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

func jfields_Initializer():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_Initializer_1_Map(map):
    super.jinit_JObject_0()
    self.jfields_Initializer()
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
    getFormData_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Initializer_1_HashMap(initHashMap):
    super.jinit_JObject_0()
    self.jfields_Initializer()
    getFormData_1(initHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_1(hashMap):
    while true:
        var initializerData = InitializerData.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.userJdbcDriver = hashMap.get_1(initializerData.CUSTOMERJDBCDRIVER)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.userName = hashMap.get_1(initializerData.CUSTOMERNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.userUserName = hashMap.get_1(initializerData.CUSTOMERUSERNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.userPassword = hashMap.get_1(initializerData.CUSTOMERPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.userSchema = hashMap.get_1(initializerData.CUSTOMERSCHEMA)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.userServer = hashMap.get_1(initializerData.CUSTOMERSERVER)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.userPort = hashMap.get_1(initializerData.CUSTOMERPORT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.historyJdbcDriver = hashMap.get_1(initializerData.HISTORYJDBCDRIVER)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.historyName = hashMap.get_1(initializerData.HISTORYNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.historyUserName = hashMap.get_1(initializerData.HISTORYUSERNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.historyPassword = hashMap.get_1(initializerData.HISTORYPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.historySchema = hashMap.get_1(initializerData.HISTORYSCHEMA)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.historyServer = hashMap.get_1(initializerData.HISTORYSERVER)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.historyPort = hashMap.get_1(initializerData.HISTORYPORT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logJdbcDriver = hashMap.get_1(initializerData.LOGJDBCDRIVER)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logName = hashMap.get_1(initializerData.LOGNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUserName = hashMap.get_1(initializerData.LOGUSERNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logPassword = hashMap.get_1(initializerData.LOGPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logSchema = hashMap.get_1(initializerData.LOGSCHEMA)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logServer = hashMap.get_1(initializerData.LOGSERVER)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logPort = hashMap.get_1(initializerData.LOGPORT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.inventoryJdbcDriver = hashMap.get_1(initializerData.INVENTORYJDBCDRIVER)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.inventoryName = hashMap.get_1(initializerData.INVENTORYNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.inventoryUserName = hashMap.get_1(initializerData.INVENTORYUSERNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.inventoryPassword = hashMap.get_1(initializerData.INVENTORYPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.inventorySchema = hashMap.get_1(initializerData.INVENTORYSCHEMA)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.inventoryServer = hashMap.get_1(initializerData.INVENTORYSERVER)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.inventoryPort = hashMap.get_1(initializerData.INVENTORYPORT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.staticPagesJdbcDriver = hashMap.get_1(initializerData.STATICPAGESJDBCDRIVER)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.staticPagesName = hashMap.get_1(initializerData.STATICPAGESNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.staticPagesUserName = hashMap.get_1(initializerData.STATICPAGESUSERNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.staticPagesPassword = hashMap.get_1(initializerData.STATICPAGESPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.staticPagesSchema = hashMap.get_1(initializerData.STATICPAGESSCHEMA)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.staticPagesServer = hashMap.get_1(initializerData.STATICPAGESSERVER)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.staticPagesPort = hashMap.get_1(initializerData.STATICPAGESPORT)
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
    if (not isJdbcDriverValid_1(self.userJdbcDriver)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidRequired_3(self.userName, Initializer.MIN, Initializer.MAXDB)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidRequired_3(self.userUserName, Initializer.MIN, Initializer.MAX)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidNotRequired_3(self.userPassword, Initializer.MINPASSWORD, Initializer.MAX)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not isJdbcDriverValid_1(self.historyJdbcDriver)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidRequired_3(self.historyName, Initializer.MIN, Initializer.MAXDB)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidRequired_3(self.historyUserName, Initializer.MIN, Initializer.MAX)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidNotRequired_3(self.historyPassword, Initializer.MINPASSWORD, Initializer.MAX)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not isJdbcDriverValid_1(self.logJdbcDriver)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidRequired_3(self.logName, Initializer.MIN, Initializer.MAXDB)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidRequired_3(self.logUserName, Initializer.MIN, Initializer.MAX)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidNotRequired_3(self.logPassword, Initializer.MINPASSWORD, Initializer.MAX)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not isJdbcDriverValid_1(self.inventoryJdbcDriver)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidRequired_3(self.inventoryName, Initializer.MIN, Initializer.MAXDB)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidRequired_3(self.inventoryUserName, Initializer.MIN, Initializer.MAX)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidNotRequired_3(self.inventoryPassword, Initializer.MINPASSWORD, Initializer.MAX)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not isJdbcDriverValid_1(self.staticPagesJdbcDriver)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidRequired_3(self.staticPagesName, Initializer.MIN, Initializer.MAXDB)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidRequired_3(self.staticPagesUserName, Initializer.MIN, Initializer.MAX)):
        isValid = false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isValidNotRequired_3(self.staticPagesPassword, Initializer.MINPASSWORD, Initializer.MAX)):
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

func getJdbcDriverSolutionInfo_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("1. A JDBC driver you specified is not in your classpath.<br/>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("2. The JDBC driver you specified does not exit.<br/>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Solution: Get a JDBC driver. <br/>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("3. The JDBC driver you specified is not valid.<br/>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Solution: Use a valid JDBC driver.<p/>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func getInvalidInfo_0():
    var isJdbcDriversValid = true
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not isJdbcDriverValid_1(self.userJdbcDriver)):
        isJdbcDriversValid = false
        stringBuffer.append_1(getJdbcDriverValidationInfo_1(self.userJdbcDriver))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.userName, Initializer.MIN, Initializer.MAXDB)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("User db name should be < ") + J.jstr(Initializer.MAXDB))) + J.jstrs(" and > "))) + J.jstr(Initializer.MIN))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.userUserName, Initializer.MIN, Initializer.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("User db username should be < ") + J.jstr(Initializer.MAX))) + J.jstrs(" and > "))) + J.jstr(Initializer.MIN))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.userPassword, Initializer.MINPASSWORD, Initializer.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("User DB password should be < ") + J.jstr(Initializer.MAX))) + J.jstrs(" and > "))) + J.jstr(Initializer.MINPASSWORD))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not isJdbcDriverValid_1(self.historyJdbcDriver)):
        isJdbcDriversValid = false
        stringBuffer.append_1(getJdbcDriverValidationInfo_1(self.historyJdbcDriver))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.historyName, Initializer.MIN, Initializer.MAXDB)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("History db should be < ") + J.jstr(Initializer.MAXDB))) + J.jstrs(" and > "))) + J.jstr(Initializer.MIN))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.historyUserName, Initializer.MIN, Initializer.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("History db username should be < ") + J.jstr(Initializer.MAX))) + J.jstrs(" and > "))) + J.jstr(Initializer.MIN))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.historyPassword, Initializer.MINPASSWORD, Initializer.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("History db password should be < ") + J.jstr(Initializer.MAX))) + J.jstrs(" and > "))) + J.jstr(Initializer.MINPASSWORD))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not isJdbcDriverValid_1(self.logJdbcDriver)):
        isJdbcDriversValid = false
        stringBuffer.append_1(getJdbcDriverValidationInfo_1(self.logJdbcDriver))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.logName, Initializer.MIN, Initializer.MAXDB)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Log db should be < ") + J.jstr(Initializer.MAXDB))) + J.jstrs(" and > "))) + J.jstr(Initializer.MIN))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.logUserName, Initializer.MIN, Initializer.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Log db username should be < ") + J.jstr(Initializer.MAX))) + J.jstrs(" and > "))) + J.jstr(Initializer.MIN))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.logPassword, Initializer.MINPASSWORD, Initializer.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Log db password should be < ") + J.jstr(Initializer.MAX))) + J.jstrs(" and > "))) + J.jstr(Initializer.MINPASSWORD))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not isJdbcDriverValid_1(self.inventoryJdbcDriver)):
        isJdbcDriversValid = false
        stringBuffer.append_1(getJdbcDriverValidationInfo_1(self.inventoryJdbcDriver))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.inventoryName, Initializer.MIN, Initializer.MAXDB)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Inventory db should be < ") + J.jstr(Initializer.MAXDB))) + J.jstrs(" and > "))) + J.jstr(Initializer.MIN))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.inventoryUserName, Initializer.MIN, Initializer.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Inventory db username should be < ") + J.jstr(Initializer.MAX))) + J.jstrs(" and > "))) + J.jstr(Initializer.MIN))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.inventoryPassword, Initializer.MINPASSWORD, Initializer.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Inventory DB password should be < ") + J.jstr(Initializer.MAX))) + J.jstrs(" and > "))) + J.jstr(Initializer.MINPASSWORD))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not isJdbcDriverValid_1(self.staticPagesJdbcDriver)):
        isJdbcDriversValid = false
        stringBuffer.append_1(getJdbcDriverValidationInfo_1(self.staticPagesJdbcDriver))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.staticPagesName, Initializer.MIN, Initializer.MAXDB)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Static Pages db should be < ") + J.jstr(Initializer.MAXDB))) + J.jstrs(" and > "))) + J.jstr(Initializer.MIN))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.staticPagesUserName, Initializer.MIN, Initializer.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Static Pages db username should be < ") + J.jstr(Initializer.MAX))) + J.jstrs(" and > "))) + J.jstr(Initializer.MIN))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.staticPagesPassword, Initializer.MINPASSWORD, Initializer.MAX)):
        stringBuffer.append_1((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Static Pages DB password should be < ") + J.jstr(Initializer.MAX))) + J.jstrs(" and > "))) + J.jstr(Initializer.MINPASSWORD))) + J.jstrs(" characters in length.<br />")))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not isJdbcDriversValid):
        stringBuffer.append_1(getJdbcDriverSolutionInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func set_0():
    self.logUtil.putF_3("Creating DB connection files", self, "set()")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var userDbInitInfo = UserDbInitInfo.new().jinit_UserDbInitInfo_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    userDbInitInfo.setJdbcDriver_1(self.userJdbcDriver)
    if JThrowable.any_pending and JThrowable.pending != null: return
    userDbInitInfo.setName_1(self.userName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    userDbInitInfo.setUserName_1(self.userUserName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    userDbInitInfo.setPassword_1(self.userPassword)
    if JThrowable.any_pending and JThrowable.pending != null: return
    userDbInitInfo.setSchema_1(self.userSchema)
    if JThrowable.any_pending and JThrowable.pending != null: return
    userDbInitInfo.setServer_1(self.userServer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    userDbInitInfo.setPort_1(self.userPort)
    if JThrowable.any_pending and JThrowable.pending != null: return
    userDbInitInfo.setHasRead_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    userDbInitInfo.write_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var historyDbInitInfo = HistoryDbInitInfo.new().jinit_HistoryDbInitInfo_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    historyDbInitInfo.setJdbcDriver_1(self.historyJdbcDriver)
    if JThrowable.any_pending and JThrowable.pending != null: return
    historyDbInitInfo.setName_1(self.historyName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    historyDbInitInfo.setUserName_1(self.historyUserName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    historyDbInitInfo.setPassword_1(self.historyPassword)
    if JThrowable.any_pending and JThrowable.pending != null: return
    historyDbInitInfo.setSchema_1(self.historySchema)
    if JThrowable.any_pending and JThrowable.pending != null: return
    historyDbInitInfo.setServer_1(self.historyServer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    historyDbInitInfo.setPort_1(self.historyPort)
    if JThrowable.any_pending and JThrowable.pending != null: return
    historyDbInitInfo.setHasRead_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    historyDbInitInfo.write_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var logDbInitInfo = LogDbInitInfo.new().jinit_LogDbInitInfo_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    logDbInitInfo.setJdbcDriver_1(self.logJdbcDriver)
    if JThrowable.any_pending and JThrowable.pending != null: return
    logDbInitInfo.setName_1(self.logName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    logDbInitInfo.setUserName_1(self.logUserName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    logDbInitInfo.setPassword_1(self.logPassword)
    if JThrowable.any_pending and JThrowable.pending != null: return
    logDbInitInfo.setSchema_1(self.logSchema)
    if JThrowable.any_pending and JThrowable.pending != null: return
    logDbInitInfo.setServer_1(self.logServer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    logDbInitInfo.setPort_1(self.logPort)
    if JThrowable.any_pending and JThrowable.pending != null: return
    logDbInitInfo.setHasRead_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    logDbInitInfo.write_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var staticPagesDbInitInfo = StaticPagesDbInitInfo.new().jinit_StaticPagesDbInitInfo_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    staticPagesDbInitInfo.setJdbcDriver_1(self.staticPagesJdbcDriver)
    if JThrowable.any_pending and JThrowable.pending != null: return
    staticPagesDbInitInfo.setName_1(self.staticPagesName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    staticPagesDbInitInfo.setUserName_1(self.staticPagesUserName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    staticPagesDbInitInfo.setPassword_1(self.staticPagesPassword)
    if JThrowable.any_pending and JThrowable.pending != null: return
    staticPagesDbInitInfo.setSchema_1(self.staticPagesSchema)
    if JThrowable.any_pending and JThrowable.pending != null: return
    staticPagesDbInitInfo.setServer_1(self.staticPagesServer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    staticPagesDbInitInfo.setPort_1(self.staticPagesPort)
    if JThrowable.any_pending and JThrowable.pending != null: return
    staticPagesDbInitInfo.setHasRead_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    staticPagesDbInitInfo.write_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var inventoryDbInitInfo = InventoryDbInitInfo.new().jinit_InventoryDbInitInfo_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    inventoryDbInitInfo.setJdbcDriver_1(self.inventoryJdbcDriver)
    if JThrowable.any_pending and JThrowable.pending != null: return
    inventoryDbInitInfo.setName_1(self.inventoryName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    inventoryDbInitInfo.setUserName_1(self.inventoryUserName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    inventoryDbInitInfo.setPassword_1(self.inventoryPassword)
    if JThrowable.any_pending and JThrowable.pending != null: return
    inventoryDbInitInfo.setSchema_1(self.inventorySchema)
    if JThrowable.any_pending and JThrowable.pending != null: return
    inventoryDbInitInfo.setServer_1(self.inventoryServer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    inventoryDbInitInfo.setPort_1(self.inventoryPort)
    if JThrowable.any_pending and JThrowable.pending != null: return
    inventoryDbInitInfo.setHasRead_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    inventoryDbInitInfo.write_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3("Created DB connection files", self, "set()")
    if JThrowable.any_pending and JThrowable.pending != null: return

