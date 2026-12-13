# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
class_name AbSqlRow
extends AbSqlColumn

const jinterfaces_AbSqlRow = " "
const jclassname_AbSqlRow = "org.allbinary.logic.communication.sql.AbSqlRow"
var logUtil = null
var EQUAL_QUOTE = "=\""
var ESCAPE_QUOTES = "\\\""
var GET_ROW = "Row Value: "
var METHOD_GET_ROW = "getRow()"
var METHOD_GET_ROWS = "getRows()"
var METHOD_GET_ALL_ROWS = "getAllRows()"
var METHOD_UPDATE_WHERE = "updateWhere()"
var METHOD_GET_ROWS_WHERE_BETWEEN = "getRowsWhereBetween()"
var METHOD_DELETE_WHERE = "deleteWhere()"
var ROW_VALUE_LABEL = "Row Value: "
var ROW_VALUES_LABEL = "Row Values: "
var NO_RESULTS_IN_RESULT_SET = "No Results in ResultSet"
var COLUMN_NAME_LABEL = "columnName: "
var INSERT_END = "')"

func jfields_AbSqlRow():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AbSqlRow_1(databaseConnectionInfoInterface):
    super.jinit_AbSqlColumn_1(databaseConnectionInfoInterface)
    self.jfields_AbSqlRow()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getValue_1(value):
    if StringValidationUtil.getInstance_0().isEmpty_1(value):
        return self.stringUtil.EMPTY_STRING
    else:
        return value
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func updateWhere_3(key, value, updatedKeyValuePairs):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.UPDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.SET)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var keyArray = updatedKeyValuePairs.keySet_0().toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(keyArray)
        if true:
            var i = 0
            while (i < size):
                var columnName = J.d_toString_0(keyArray[i])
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
                    columnValue = Replace.new().jinit_Replace_2(self.sqlStrings.CLOSE_QUOTE, self.ESCAPE_QUOTES).all_1(columnValue)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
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
            self.logUtil.putF_3((J.jstr(self.SUCCESS_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_UPDATE_WHERE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((self.FAILED_SQL_STATEMENT + stringBuffer), self, self.METHOD_UPDATE_WHERE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateWhere_2(whereKeyValuePairs, updatedKeyValuePairs):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.UPDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.SET)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var keyArray = updatedKeyValuePairs.keySet_0().toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(keyArray)
        if true:
            var i = 0
            while (i < size):
                var columnName = J.d_toString_0(keyArray[i])
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.commonSeps.SPACE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(columnName)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.EQUAL_QUOTE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                    self.logUtil.putF_3((J.jstrs(self.COLUMN_NAME_LABEL) + J.jstrs(columnName)), self, self.METHOD_UPDATE_WHERE)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var columnValue = updatedKeyValuePairs.get_1(columnName)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (columnValue == null):
                    columnValue = self.stringUtil.EMPTY_STRING
                else:
                    columnValue = Replace.new().jinit_Replace_2(self.sqlStrings.CLOSE_QUOTE, self.ESCAPE_QUOTES).all_1(columnValue)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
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
        var set = whereKeyValuePairs.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyArray2 = set.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size2 = J.jlen(keyArray2)
        if true:
            var i = 0
            while (i < size2):
                var key = keyArray2[i]
                var value = whereKeyValuePairs.get_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if true:
                    stringBuffer.append_1(key)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(self.sqlStrings.EQUAL_QUOTE)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(getValue_1(value))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (i < (((int(size2 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                        stringBuffer.append_1(self.sqlStrings.AND)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((J.jstr(self.SUCCESS_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_UPDATE_WHERE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((self.FAILED_SQL_STATEMENT + stringBuffer), self, self.METHOD_UPDATE_WHERE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func deleteWhere_2(key, value):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.DELETE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.WHERE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.EQUAL_QUOTE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((J.jstr(self.SUCCESS_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_DELETE_WHERE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(J.d_toString_0(stringBuffer))), self, self.METHOD_DELETE_WHERE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func deleteWhere_1(keysAndValues):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.DELETE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.WHERE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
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
        executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((J.jstr(self.SUCCESS_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_DELETE_WHERE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(J.d_toString_0(stringBuffer))), self, self.METHOD_DELETE_WHERE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func insert_1(values):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.INSERT_INTO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.sqlStrings.VALUES)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        if true:
            var i = 0
            while (i < (((int(values.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                var value = getValue_1(values.get_1(i))
                if JThrowable.any_pending and JThrowable.pending != null: break
                value = Replace.new().jinit_Replace_2(self.sqlStrings.ESCAPE, self.sqlStrings.DOUBLE_ESCAPE).all_1(value)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(value)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var value = getValue_1(values.get_1((((int(values.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        value = Replace.new().jinit_Replace_2(self.sqlStrings.ESCAPE, self.sqlStrings.DOUBLE_ESCAPE).all_1(value)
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
            self.logUtil.putF_3((J.jstr(self.SUCCESS_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.INSERT)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(J.d_toString_0(stringBuffer))), self, J.jstaticof(AbSqlRow, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getRow_1(keysAndValues):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT_ALL_FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTableName_0())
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
            var index = 0
            while (index < size):
                var key = keyArray[index]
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
                if (index < (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                    stringBuffer.append_1(self.sqlStrings.AND)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((J.jstr(self.sqlStrings.SQL_STATEMENT_LABEL) + J.jstrs(sqlStatement)), self, self.METHOD_GET_ROW)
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
                self.logUtil.putF_3((J.jstrs(self.ROW_VALUE_LABEL) + J.jstrs(J.d_toString_0(result))), self, self.METHOD_GET_ROW)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return result
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.putF_3(self.NO_RESULTS_IN_RESULT_SET, self, self.METHOD_GET_ROW)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jnil()
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((self.FAILED_SQL_STATEMENT + stringBuffer), self, self.METHOD_GET_ROW, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getRows_1(keysAndValues):
    return getRows_2(keysAndValues, StringUtil.getInstance_0().EMPTY_STRING)

func getRows_2(keysAndValues, more):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT_ALL_FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.WHERE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var rows = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var set = keysAndValues.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyArray = set.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(keyArray)
        if true:
            var index = 0
            while (index < size):
                var key = keyArray[index]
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
                if (index < (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                    stringBuffer.append_1(self.sqlStrings.AND)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((self.sqlStrings.SQL_STATEMENT_LABEL + stringBuffer), self, self.METHOD_GET_ROWS)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(more)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rset = executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var resultSetMetaData = rset.getMetaData_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        while rset.next_0():
            var result = self.stdUtil.createHashMap_0()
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
            var resultAsString = J.d_toString_0(result)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3((J.jstrs(self.GET_ROW) + J.jstrs(resultAsString)), self, self.METHOD_GET_ROWS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            rows.add_1(result)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return rows
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((self.FAILED_SQL_STATEMENT + stringBuffer), self, self.METHOD_GET_ROWS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getAllRows_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT_ALL_FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((self.sqlStrings.SQL_STATEMENT_LABEL + stringBuffer), self, self.METHOD_GET_ALL_ROWS)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rows = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rset = executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var resultSetMetaData = rset.getMetaData_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        while rset.next_0():
            var result = self.stdUtil.createHashMap_0()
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
                self.logUtil.putF_3((J.jstrs(self.ROW_VALUES_LABEL) + J.jstrs(J.d_toString_0(result))), self, self.METHOD_GET_ALL_ROWS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            rows.add_1(result)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return rows
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((self.FAILED_SQL_STATEMENT + stringBuffer), self, self.METHOD_GET_ALL_ROWS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getRowsWhereBetween_4(whereKeyValuePairs, betweenColumn, smallest, largest):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT_ALL_FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var rows = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.WHERE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var set = whereKeyValuePairs.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var key = null
        var value = null
        var keyArray = set.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(keyArray)
        if true:
            var index = 0
            while (index < size):
                key = keyArray[index]
                value = whereKeyValuePairs.get_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.EQUAL_QUOTE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(getValue_1(value))
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.AND)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(betweenColumn)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.MORE_THAN_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(smallest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.AND)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(betweenColumn)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.LESS_THAN_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(largest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((J.jstr(self.sqlStrings.SQL_STATEMENT_LABEL) + J.jstrs(sqlStatement)), self, self.METHOD_GET_ROWS_WHERE_BETWEEN)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rset = executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var resultSetMetaData = rset.getMetaData_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = null
        var columnNames = null
        var columnCount = 0
        var columnName = null
        var field = null
        while rset.next_0():
            result = self.stdUtil.createHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            columnNames = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            columnCount = resultSetMetaData.getColumnCount_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 1
                while (index <= columnCount):
                    columnName = resultSetMetaData.getColumnName_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    field = rset.getString_1(columnName)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    result.put_2(columnName, field)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3((J.jstrs(self.ROW_VALUE_LABEL) + J.jstrs(J.d_toString_0(result))), self, self.METHOD_GET_ROWS_WHERE_BETWEEN)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            rows.add_1(result)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return rows
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((self.FAILED_SQL_STATEMENT + stringBuffer), self, self.METHOD_GET_ROWS_WHERE_BETWEEN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getRowsWhereBetween_3(betweenColumn, smallest, largest):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT_ALL_FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var rows = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.WHERE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(betweenColumn)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.MORE_THAN_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(smallest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.AND)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(betweenColumn)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.LESS_THAN_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(largest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((J.jstr(self.sqlStrings.SQL_STATEMENT_LABEL) + J.jstrs(sqlStatement)), self, self.METHOD_GET_ROWS_WHERE_BETWEEN)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rset = executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var resultSetMetaData = rset.getMetaData_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var columnName = null
        var field = null
        var result = null
        var columnNames = null
        var columnCount = 0
        while rset.next_0():
            result = self.stdUtil.createHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            columnNames = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            columnCount = resultSetMetaData.getColumnCount_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 1
                while (index <= columnCount):
                    columnName = resultSetMetaData.getColumnName_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    field = rset.getString_1(columnName)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    result.put_2(columnName, field)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3((J.jstrs(self.ROW_VALUE_LABEL) + J.jstrs(J.d_toString_0(result))), self, self.METHOD_GET_ROWS_WHERE_BETWEEN)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            rows.add_1(result)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return rows
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((self.FAILED_SQL_STATEMENT + stringBuffer), self, self.METHOD_GET_ROWS_WHERE_BETWEEN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

