# Generated Code Do Not Modify
# package org.allbinary.data.tables.log
class_name LogTableEntity
extends AbSqlBean

const jinterfaces_LogTableEntity = " LogTableEntityInterface "
const jclassname_LogTableEntity = "org.allbinary.data.tables.log.LogTableEntity"
var tableName = "log"

func jfields_LogTableEntity():
    return self

func jinit_LogTableEntity_0():
    super.jinit_AbSqlBean_1(LogDbInitInfo.new().jinit_LogDbInitInfo_0())
    self.jfields_LogTableEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func createTableStatement_0():
    var abeHttpRequestInfoData = AbeHttpRequestInfoData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE).append_1(self.tableName).append_1(self.sqlStrings.START).append_1(self.sqlStrings.ID).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(abeHttpRequestInfoData.HTTP_USER_AGENT).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(abeHttpRequestInfoData.REMOTE_HOST).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(abeHttpRequestInfoData.REMOTE_ADDRESS).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(abeHttpRequestInfoData.REQUEST_FILE_PATH).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(abeHttpRequestInfoData.REMOTE_PORT).append_1(self.sqlTypeStrings.MAX_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().TIMECREATED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(self.sqlStrings.ID).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func deleteWhere_2(key, value):
    super.deleteWhere_2(key, value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func insert_1(values):
    super.insert_1(values)
    if JThrowable.any_pending and JThrowable.pending != null: return

func dropTable_0():
    return super.dropTable_0()

