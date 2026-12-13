# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
class_name AbDatabaseManagement
extends AbSqlBean

const jinterfaces_AbDatabaseManagement = " "
const jclassname_AbDatabaseManagement = "org.allbinary.logic.communication.sql.AbDatabaseManagement"
var logUtil = null
var commonStrings = null
var sqlCommandLog = null
var GRANT_ALL = "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON "
var DOT_STAR = ".*"
var TO = " TO "
var AT_LOCALHOST = "@localhost"
var IDENTIFIED_BY = " IDENTIFIED BY '"
var WITH_GRANT_OPTION = "' WITH GRANT OPTION"
var FAILED = "Failed"
var GET_HOST_NAME = "getHostName()"
var METHOD_ADD_USER = "addUser()"
var METHOD_ADD_USERS = "addUsers()"
var METHOD_ADD_DB = "addDb()"
var METHOD_ADD_DATABASES = "addDatabases()"
var METHOD_ADD_TABLES = "addTables()"
var UNABLE_TO_CREATE_USER = "Unable to Create User: "
var UNABLE_TO_CREATE_DATABASE = "Unable to Create Database: "
var UNABLE_TO_CREATE_TABLES = "Unable to Create Tables"
var ADD_TABLES_RESULTS_LABEL = "Add Table Results: "

func jfields_AbDatabaseManagement():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.sqlCommandLog = StringMaker.new().jinit_StringMaker_0()
    return self

func jinit_AbDatabaseManagement_1_DatabaseConnectionInfoInterface(databaseConnectionInfoInterface):
    super.jinit_AbSqlBean_1(databaseConnectionInfoInterface)
    self.jfields_AbDatabaseManagement()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_AbDatabaseManagement_1_DbConnectionInfo(connectionInfo):
    super.jinit_AbSqlBean_1(connectionInfo)
    self.jfields_AbDatabaseManagement()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getHostName_0():
    while true:
        var addr = InetAddress.getLocalHost_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67722 = addr.getHostName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67722
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.FAILED, self, self.GET_HOST_NAME, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addDbUser_4(hostName, db, userName, password):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(self.GRANT_ALL)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(db)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(self.DOT_STAR)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(self.TO)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(userName)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(hostName)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(self.IDENTIFIED_BY)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(password)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(self.WITH_GRANT_OPTION)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var sqlStatement = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    self.sqlCommandLog.append_1(sqlStatement)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    self.sqlCommandLog.append_1(self.commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    super.executeSQLStatement_1(sqlStatement)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func addDbUser_3(db, userName, password):
    while true:
        addDbUser_4(self.AT_LOCALHOST, db, userName, password)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hostName = getHostName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (hostName != null):
            addDbUser_4(hostName, db, userName, password)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs(self.UNABLE_TO_CREATE_USER) + J.jstrs(userName)), self, self.METHOD_ADD_USER, e)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func addDb_1(db):
    while true:
        var sqlStatement = (J.jstr(self.sqlStrings.CREATE_DATABASE) + J.jstrs(db))
        self.sqlCommandLog.append_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.sqlCommandLog.append_1(self.commonSeps.NEW_LINE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs(self.UNABLE_TO_CREATE_DATABASE) + J.jstrs(db)), self, self.METHOD_ADD_DB, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

