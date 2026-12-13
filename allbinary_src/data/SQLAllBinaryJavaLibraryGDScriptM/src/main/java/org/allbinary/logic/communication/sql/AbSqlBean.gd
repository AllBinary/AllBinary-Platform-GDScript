# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
class_name AbSqlBean
extends AbSqlRow

const jinterfaces_AbSqlBean = " "
const jclassname_AbSqlBean = "org.allbinary.logic.communication.sql.AbSqlBean"
var logUtil = null
var METHOD_GET_FIELD = "getField"
var METHOD_IS_SUBSET_OF_ENTRY = "isSubsetOfEntry"

func jfields_AbSqlBean():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AbSqlBean_1(databaseConnectionInfoInterface):
    super.jinit_AbSqlRow_1(databaseConnectionInfoInterface)
    self.jfields_AbSqlBean()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getField_3(key, value, requestedField):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(requestedField)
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
        var field = self.stringUtil.EMPTY_STRING
        var rset = executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while rset.next_0():
            field = rset.getString_1(requestedField)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.SQL_STATEMENT_LABEL)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(sqlStatement)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.FIELD_VALUE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(field)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD_GET_FIELD)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return field
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jnil()
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_GET_FIELD, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(sqlStatement))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getField_2(keysAndValues, requestedField):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(requestedField)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.FROM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.WHERE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var field = self.stringUtil.EMPTY_STRING
        var set = keysAndValues.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyArray = set.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(keyArray)
        var key = null
        var value = null
        if true:
            var i = 0
            while (i < size):
                key = keyArray[i]
                value = J.jnewstring(keysAndValues.get_1(key))
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.EQUAL_QUOTE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(value)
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
        var rset = executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while rset.next_0():
            field = rset.getString_1(requestedField)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.SQL_STATEMENT_LABEL)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(sqlStatement)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.sqlStrings.FIELD_VALUE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(field)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD_GET_FIELD)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return field
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jnil()
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_GET_FIELD, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(sqlStatement))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isSubsetOfEntry_3(key, value, columnsAndValues):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.SELECT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var keyArray = columnsAndValues.keySet_0().toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(keyArray)
        stringBuffer.append_1(self.commonSeps.SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(key)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var i = 0
            while (i < size):
                stringBuffer.append_1(self.commonSeps.SPACE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(J.d_toString_0(keyArray[i]))
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.FROM)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(getTableName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.WHERE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(key)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.EQUAL_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(value)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.sqlStrings.CLOSE_QUOTE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rset = executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var columnName = null
        var field = null
        while rset.next_0():
            var keyArray2 = columnsAndValues.keySet_0().toArray_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size2 = J.jlen(keyArray2)
            if true:
                var i = 0
                while (i < size2):
                    columnName = J.d_toString_0(keyArray2[i])
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    field = J.d_toString_0(rset.getObject_1(columnName))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_compareTo_1(field, columnsAndValues.get_1(columnName)) != 0):
                        return GLOBALS2.NOTASUBSET
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    i = J.jint(i + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (rset.getRow_0() != 1):
            return GLOBALS2.NOTASUBSET
        else:
            return GLOBALS2.ISASUBSET
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var sqlStatement = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4((J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(sqlStatement)), self, self.METHOD_IS_SUBSET_OF_ENTRY, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstr(self.FAILED_SQL_STATEMENT) + J.jstrs(sqlStatement))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

