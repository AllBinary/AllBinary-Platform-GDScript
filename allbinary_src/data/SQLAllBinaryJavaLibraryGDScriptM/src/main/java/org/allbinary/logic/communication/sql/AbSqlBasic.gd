# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
class_name AbSqlBasic
extends JObject

const jinterfaces_AbSqlBasic = " "
const jclassname_AbSqlBasic = "org.allbinary.logic.communication.sql.AbSqlBasic"
var logUtil = null
var sqlConnectionPool = null
var databaseConnectionInfoInterface = null
var connectAttemptCounter = 0
var conn = null
var stringUtil = null
var commonStrings = null
var commonSeps = null
var stdUtil = null
var sqlTypeStrings = null
var sqlStrings = null
var INSERT = "insert"
var UPDATE = "update"
var FAILED_SQL_STATEMENT = "Failed\nSQL Statement: "
var SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: "
var METHOD_EXECUTED_SQL_STATEMENT = "executedSQLStatement"
var METHOD_CREATE = "create"
var DATABASE_CREATED_LABEL = "Database Created: "
var DATABASE_CREATION_FAILED_LABEL = "Database Creation Failed: "
var SQL_CONNECTION_FAILED = "SQL Connection Failed"
var SQL_CONNECTION_RETRYING = "SQL Connection Retrying"
var SQL_CONNECTION_RETRY = "SQL Connection Retry"
var METHOD_CREATE_CONNECTION = "createConnection()"
var METHOD_INITIALIZE = "initialize"
var LOAD_JDBC_DRIVER_FAILED_LABEL = "Load JDBC Driver Failed: "

func jfields_AbSqlBasic():
    self.logUtil = LogUtil.getInstance_0()
    self.sqlConnectionPool = SqlConnectionPool.getInstance_0()
    self.stringUtil = StringUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.commonSeps = CommonSeps.getInstance_0()
    self.stdUtil = StdUtil.getInstance_0()
    self.sqlTypeStrings = SqlTypeStrings.getInstance_0()
    self.sqlStrings = SqlStrings.getInstance_0()
    return self

func jinit_AbSqlBasic_1(databaseConnectionInfoInterface):
    super.jinit_JObject_0()
    self.jfields_AbSqlBasic()
    self.databaseConnectionInfoInterface = databaseConnectionInfoInterface
    self.connectAttemptCounter = 0
    self.conn = null
    return self

func executeSQLStatement_1(statement):
    while true:
        initialize_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stmt = self.conn.createStatement_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stmt.execute_1(statement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rset = stmt.getResultSet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stmt.close_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var tempConnection = self.conn
        self.conn = null
        self.sqlConnectionPool.add_2(getDatabaseConnectionInfoInterface_0().getUrl_0(), tempConnection)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return rset
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "SQLException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstrs(self.FAILED_SQL_STATEMENT) + J.jstrs(statement)), self, self.METHOD_EXECUTED_SQL_STATEMENT, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.conn.close_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.conn = null
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func create_1(databaseName):
    while true:
        executeSQLStatement_1((J.jstr(self.sqlStrings.CREATE_DATABASE) + J.jstrs(databaseName)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((J.jstrs(self.DATABASE_CREATED_LABEL) + J.jstrs(databaseName)), self, self.METHOD_CREATE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return (J.jstrs(databaseName) + J.jstr(self.sqlStrings.CREATE_RETURN))
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstrs(self.DATABASE_CREATION_FAILED_LABEL) + J.jstrs(databaseName)), self, self.METHOD_CREATE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstrs(self.DATABASE_CREATION_FAILED_LABEL) + J.jstrs(databaseName))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func createConnection_0():
    while true:
        self.conn = self.sqlConnectionPool.get_1(getDatabaseConnectionInfoInterface_0().getUrl_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "SQLException")):
        var se = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4(self.SQL_CONNECTION_RETRYING, self, self.METHOD_CREATE_CONNECTION, se)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            JThread.currentThread_0().sleep_1(2000)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (self.connectAttemptCounter < 10):
                self.connectAttemptCounter = J.jint(self.connectAttemptCounter + 1)
                initialize_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
                self.logUtil.put_4((J.jstrs(self.SQL_CONNECTION_RETRY) + J.jstrs(se.getMessage_0())), self, self.METHOD_CREATE_CONNECTION, e)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func initialize_0():
    while true:
        if true:
            while true:
                var loader = JThread.currentThread_0().getContextClassLoader_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var jdbcDriverClass = loader.loadClass_1(getDatabaseConnectionInfoInterface_0().getJdbcDriver_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                jdbcDriverClass.newInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                break
            if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var e = JThrowable.take()
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
                    self.logUtil.put_4((J.jstrs(self.LOAD_JDBC_DRIVER_FAILED_LABEL) + J.jstr(getDatabaseConnectionInfoInterface_0().getJdbcDriver_0())), self, self.METHOD_INITIALIZE, e)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        createConnection_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var se = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4(self.SQL_CONNECTION_FAILED, self, self.METHOD_INITIALIZE, se)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getDatabaseConnectionInfoInterface_0():
    return self.databaseConnectionInfoInterface

func setDatabaseConnectionInfoInterface_1(databaseConnectionInfoInterface):
    self.databaseConnectionInfoInterface = databaseConnectionInfoInterface

