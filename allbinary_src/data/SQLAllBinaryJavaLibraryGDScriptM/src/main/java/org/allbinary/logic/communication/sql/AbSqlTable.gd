# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
class_name AbSqlTable
extends AbSqlBasic

const jinterfaces_AbSqlTable = " "
const jclassname_AbSqlTable = "org.allbinary.logic.communication.sql.AbSqlTable"
var logUtil = null
var tableName = null
var METHOD_CREATED_TABLE = "createTable()"
var METHOD_DROP_TABLE = "dropTable()"
var TABLE_CREATION_SUCCESS = "Table Creation Successful: "
var DROPPED_SUCCESS = " Dropped Successfully"

func jfields_AbSqlTable():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AbSqlTable_1(databaseConnectionInfoInterface):
    super.jinit_AbSqlBasic_1(databaseConnectionInfoInterface)
    self.jfields_AbSqlTable()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setTableName_1(tableName):
    self.tableName = tableName

func getTableName_0():
    return self.tableName

func createTable_1(data):
    while true:
        executeSQLStatement_1(data)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs(self.TABLE_CREATION_SUCCESS) + J.jstrs(self.tableName))) + J.jstrs(" with statement: "))) + J.jstrs(data)), self, self.METHOD_CREATED_TABLE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return (J.jstrs(self.tableName) + J.jstr(self.sqlStrings.CREATE_RETURN))
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstrs((J.jstrs((J.jstrs("Table Creation Failed: ") + J.jstrs(self.tableName))) + J.jstrs(" with statement: "))) + J.jstrs(data)), self, self.METHOD_CREATED_TABLE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstrs((J.jstrs("Failed to Create ") + J.jstrs(self.tableName))) + J.jstrs(" table."))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func dropTable_0():
    var sqlStatement = (J.jstr(self.sqlStrings.DROP_TABLE) + J.jstrs(self.tableName))
    while true:
        executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((J.jstr(self.SUCCESS_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_DROP_TABLE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return (J.jstrs(self.tableName) + J.jstrs(self.DROPPED_SUCCESS))
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_DROP_TABLE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstrs((J.jstrs("Failed to Drop ") + J.jstrs(self.tableName))) + J.jstrs(" table."))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

