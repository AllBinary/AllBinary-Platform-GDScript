# Generated Code Do Not Modify
# package org.allbinary.business.init
class_name InitSql
extends JObject

const jinterfaces_InitSql = " "
const jclassname_InitSql = "org.allbinary.business.init.InitSql"
var stringUtil = null
var commonSeps = null
var sqlTypeStrings = null
var sqlStrings = null
var stdUtil = null
var INSERT = "insert"
var UPDATE = "update"
var databaseConnectionInfoInterface = null
var userid = null
var password = null
var tableName = null
var conn = null
var useridAndPassword = false
var SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: "
var FAILED_SQL_STATEMENT = "Failed\nSQL Statement: "
var INIT_SQL = "InitSql"
var commonStrings = null
var EQUAL_QUOTE = "=\""
var METHOD_GET_ROW = "getRow()"
var METHOD_UPDATE_WHERE = "updateWhere()"
var ROW_VALUE_LABEL = "Row Value: "
var NO_RESULTS_IN_RESULT_SET = "No Results in ResultSet"
var INSERT_END = "')"

func jfields_InitSql():
    self.stringUtil = StringUtil.getInstance_0()
    self.commonSeps = CommonSeps.getInstance_0()
    self.sqlTypeStrings = SqlTypeStrings.getInstance_0()
    self.sqlStrings = SqlStrings.getInstance_0()
    self.stdUtil = StdUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_InitSql_1(databaseConnectionInfoInterface):
    super.jinit_JObject_0()
    self.jfields_InitSql()
    setDatabaseConnectionInfoInterface_1(databaseConnectionInfoInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setTable_1(tableName):
    self.tableName = tableName

func setDatabaseConnectionInfoInterface_1(databaseConnectionInfoInterface):
    self.databaseConnectionInfoInterface = databaseConnectionInfoInterface

func createTable_1(tableData):
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Creating Table: ")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(tableData)
        if JThrowable.any_pending and JThrowable.pending != null: break
        PreLogUtil.put_3(J.d_toString_0(stringBuffer), self.INIT_SQL, "createTable()")
        if JThrowable.any_pending and JThrowable.pending != null: break
        executeSQLStatement_1(tableData)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self.INIT_SQL, "createTable()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func dropTable_0():
    var sqlStatement = (J.jstr(self.sqlStrings.DROP_TABLE) + J.jstrs(self.tableName))
    while true:
        executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self.INIT_SQL, "dropTables()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getRow_1(keysAndValues):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT_ALL_FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.WHERE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var result = null
        var set = keysAndValues.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyArray = set.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(keyArray)
        if true:
            var i = 0
            while (i < size):
                var key = keyArray[i]
                var value = J.jnewstring(keysAndValues.get_1(key))
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.EQUAL_QUOTE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(getValue_1(value))
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (i < (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                    stringBuffer.append_1(self.sqlStrings.AND)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            PreLogUtil.put_3((J.jstr(self.sqlStrings.SQL_STATEMENT_LABEL) + J.jstrs(sqlStatement)), self.INIT_SQL, self.METHOD_GET_ROW)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rset = executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var resultSetMetaData = rset.getMetaData_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        while rset.next_0():
            result = self.stdUtil.createHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var columnCount = resultSetMetaData.getColumnCount_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 1
                while (index <= columnCount):
                    var columnName = resultSetMetaData.getColumnName_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var field = rset.getString_1(columnName)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    result.put_2(columnName, field)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                PreLogUtil.put_3((J.jstrs(self.ROW_VALUE_LABEL) + J.jstrs(J.d_toString_0(result))), self.INIT_SQL, self.METHOD_GET_ROW)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return result
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            PreLogUtil.put_3(self.NO_RESULTS_IN_RESULT_SET, self.INIT_SQL, self.METHOD_GET_ROW)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jnil()
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            PreLogUtil.putOE_4((J.jstrs(self.FAILED_SQL_STATEMENT) + J.jstr(stringBuffer)), self.INIT_SQL, self.METHOD_GET_ROW, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func updateWhere_3(key, value, updatedKeyValuePairs):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.UPDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.SET)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var columnArray = updatedKeyValuePairs.keySet_0().toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(columnArray)
        if true:
            var i = 0
            while (i < size):
                var columnName = J.d_toString_0(columnArray[i])
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.commonSeps.SPACE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(columnName)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.EQUAL_QUOTE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var columnValue = updatedKeyValuePairs.get_1(columnName)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (columnValue == null):
                    columnValue = self.stringUtil.EMPTY_STRING
                else:
                    pass
                stringBuffer.append_1(getValue_1(columnValue))
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (i < (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                    stringBuffer.append_1(self.commonSeps.COMMA)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.WHERE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(key)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.EQUAL_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(getValue_1(value))
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            PreLogUtil.put_3((J.jstrs(self.SUCCESS_SQL_STATEMENT) + J.jstrs(sqlStatement)), self.INIT_SQL, self.METHOD_UPDATE_WHERE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            PreLogUtil.putOE_4((J.jstrs(self.FAILED_SQL_STATEMENT) + J.jstr(stringBuffer)), self.INIT_SQL, self.METHOD_UPDATE_WHERE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func insert_1(values):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.INSERT_INTO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.VALUES)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var size = values.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var i = 0
            while (i < (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                var value = getValue_1(values.get_1(i))
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(value)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var value = getValue_1(values.get_1((((int(values.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(value)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.INSERT_END)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            PreLogUtil.put_3((J.jstrs(self.SUCCESS_SQL_STATEMENT) + J.jstrs(sqlStatement)), self.INIT_SQL, self.INSERT)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            PreLogUtil.putOE_4((J.jstrs(self.FAILED_SQL_STATEMENT) + J.jstrs(J.d_toString_0(stringBuffer))), self.INIT_SQL, self.INSERT, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getValue_1(value):
    if StringValidationUtil.getInstance_0().isEmpty_1(value):
        return self.stringUtil.EMPTY_STRING
    else:
        return value
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func executeSQLStatement_1(statement):
    while true:
        if (self.conn == null):
            initialize_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stmt = self.conn.createStatement_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stmt.execute_1(statement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rset = stmt.getResultSet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stmt.close_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return rset
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "SQLException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self.INIT_SQL, "executeSQLStatement()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self.INIT_SQL, "executeSQLStatement()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func createConnection_0():
    while true:
        if (self.useridAndPassword == true):
            self.conn = DriverManager.getConnection_3(self.databaseConnectionInfoInterface.getUrl_0(), self.userid, self.password)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            self.conn = DriverManager.getConnection_1(self.databaseConnectionInfoInterface.getUrl_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "SQLException")):
        var se = JThrowable.take()
        PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self.INIT_SQL, "createConnection()", se)
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(se)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func initialize_0():
    while true:
        while true:
            var jdbcDriver = self.databaseConnectionInfoInterface.getJdbcDriver_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Loading DbConnnectionInfo: ").append_1(J.d_getClass_0(self.databaseConnectionInfoInterface).getName_0()).append_1(" Driver: ").append_1(jdbcDriver)), self.INIT_SQL, "initialize()")
            if JThrowable.any_pending and JThrowable.pending != null: break
            Class.forName_1(jdbcDriver).newInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
                PreLogUtil.putOE_4((J.jstrs("LoadDriver Failed: ") + J.jstr(self.databaseConnectionInfoInterface.getJdbcDriver_0())), self.INIT_SQL, "initialize()", e)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            JThrowable.jraise(e)
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.userid == null) and (self.password == null)):
            self.useridAndPassword = true
        createConnection_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var se = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self.INIT_SQL, "initialize()", se)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(se)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getDatabaseConnectionInfoInterface_0():
    return self.databaseConnectionInfoInterface

