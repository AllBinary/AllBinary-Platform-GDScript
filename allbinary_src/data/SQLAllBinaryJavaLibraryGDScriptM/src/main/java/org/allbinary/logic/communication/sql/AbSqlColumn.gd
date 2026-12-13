# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
class_name AbSqlColumn
extends AbSqlTable

const jinterfaces_AbSqlColumn = " "
const jclassname_AbSqlColumn = "org.allbinary.logic.communication.sql.AbSqlColumn"
var logUtil = null
var LARGEST_INT_VALUE_IN_COLUMN = "\nLargest Int Value in column: "
var METHOD_GET_LARGETS_INTEGER_IN_COLUMN = "getLargestIntegerInColumn"
var METHOD_GET_COLUMN = "getColumn"
var METHOD_GET_COLUMN_WHERE = "getColumnWhere"
var INVALID_RESULT = "-1"

func jfields_AbSqlColumn():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AbSqlColumn_1(databaseConnectionInfoInterface):
    super.jinit_AbSqlTable_1(databaseConnectionInfoInterface)
    self.jfields_AbSqlColumn()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getLargestIntegerInColumnWhere_3(columnName, key, value):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(columnName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.WHERE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.EQUAL_QUOTE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var sqlStatement = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var largest = 0
        var rset = executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while rset.next_0():
            var intValue = rset.getInt_1(columnName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (intValue > largest):
                largest = intValue
        if JThrowable.any_pending and JThrowable.pending != null: break
        var largestAsString = J.d_toString_0(largest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.sqlStrings.SQL_STATEMENT_LABEL)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(sqlStatement)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.LARGEST_INT_VALUE_IN_COLUMN)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(largestAsString)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return largestAsString
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return self.INVALID_RESULT
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getColumn_1(columnName):
    var column = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(columnName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var sqlStatement = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var rset = executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while rset.next_0():
            var field = J.d_toString_0(rset.getObject_1(columnName))
            if JThrowable.any_pending and JThrowable.pending != null: break
            column.add_1(field)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.sqlStrings.SQL_STATEMENT_LABEL)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(sqlStatement)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.sqlStrings.COLUMN_VALUE)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(J.d_toString_0(column))
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD_GET_COLUMN)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return column
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_GET_COLUMN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return column
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getColumnWhere_3(columnName, key, value):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(columnName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.WHERE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.EQUAL_QUOTE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var sqlStatement = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var column = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var rset = null
    var field = null
    while true:
        rset = executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while rset.next_0():
            field = J.d_toString_0(rset.getObject_1(columnName))
            if JThrowable.any_pending and JThrowable.pending != null: break
            column.add_1(field)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.sqlStrings.SQL_STATEMENT_LABEL)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(sqlStatement)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.sqlStrings.COLUMN_VALUE)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(J.d_toString_0(column))
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD_GET_COLUMN_WHERE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return column
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_GET_COLUMN_WHERE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return column
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

