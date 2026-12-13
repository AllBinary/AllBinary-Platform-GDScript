# Generated Code Do Not Modify
# package org.allbinary.business.installer
class_name InitializerData
extends JObject

const jinterfaces_InitializerData = " "
const jclassname_InitializerData = "org.allbinary.business.installer.InitializerData"
var DBUSER = "DBUSER"
var DBPASSWORD = "DBPASSWORD"
var ADMINJDBCDRIVER = "ADMIN_JDBCDRIVER"
var ADMINSCHEMA = "ADMINSCHEMA"
var ADMINSERVER = "ADMINSERVER"
var ADMINPORT = "ADMINPORT"
var CUSTOMERJDBCDRIVER = "CUSTOMER_JDBCDRIVER"
var CUSTOMERNAME = "CUSTOMERNAME"
var CUSTOMERUSERNAME = "CUSTOMERUSERNAME"
var CUSTOMERPASSWORD = "CUSTOMERPASSWORD"
var CUSTOMERSCHEMA = "CUSTOMERSCHEMA"
var CUSTOMERSERVER = "CUSTOMERSERVER"
var CUSTOMERPORT = "CUSTOMERPORT"
var HISTORYJDBCDRIVER = "HISTORY_JDBCDRIVER"
var HISTORYNAME = "HISTORYNAME"
var HISTORYUSERNAME = "HISTORYUSERNAME"
var HISTORYPASSWORD = "HISTORYPASSWORD"
var HISTORYSCHEMA = "HISTORYSCHEMA"
var HISTORYSERVER = "HISTORYSERVER"
var HISTORYPORT = "HISTORYPORT"
var LOGJDBCDRIVER = "LOG_JDBCDRIVER"
var LOGNAME = "LOGNAME"
var LOGUSERNAME = "LOGUSERNAME"
var LOGPASSWORD = "LOGPASSWORD"
var LOGSCHEMA = "LOGSCHEMA"
var LOGSERVER = "LOGSERVER"
var LOGPORT = "LOGPORT"
var INVENTORYJDBCDRIVER = "INVENTORY_JDBCDRIVER"
var INVENTORYNAME = "INVENTORYNAME"
var INVENTORYUSERNAME = "INVENTORYUSERNAME"
var INVENTORYPASSWORD = "INVENTORYPASSWORD"
var INVENTORYSCHEMA = "INVENTORYSCHEMA"
var INVENTORYSERVER = "INVENTORYSERVER"
var INVENTORYPORT = "INVENTORYPORT"
var STATICPAGESJDBCDRIVER = "STATICPAGES_JDBCDRIVER"
var STATICPAGESNAME = "STATICPAGESNAME"
var STATICPAGESUSERNAME = "STATICPAGESUSERNAME"
var STATICPAGESPASSWORD = "STATICPAGESPASSWORD"
var STATICPAGESSCHEMA = "STATICPAGESSCHEMA"
var STATICPAGESSERVER = "STATICPAGESSERVER"
var STATICPAGESPORT = "STATICPAGESPORT"
static var instance = null
static func jget_instance():
    jclinit_InitializerData()
    return instance
static func jset_instance(value):
    jclinit_InitializerData()
    instance = value
    return value

static var jclinitstate_InitializerData = false
static func jclinit_InitializerData():
    if jclinitstate_InitializerData:
        return
    jclinitstate_InitializerData = true
    instance = InitializerData.new().jinit_InitializerData_0()

func jfields_InitializerData():
    return self

func jinit_InitializerData_0():
    jclinit_InitializerData()
    super.jinit_JObject_0()
    self.jfields_InitializerData()
    return self

static func getInstance_0():
    jclinit_InitializerData()
    return InitializerData.instance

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

