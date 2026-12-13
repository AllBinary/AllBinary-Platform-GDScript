# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.sales
class_name AffiliateSalesEntity
extends AbSqlBean

const jinterfaces_AffiliateSalesEntity = " AffiliateSalesEntityInterface "
const jclassname_AffiliateSalesEntity = "org.allbinary.data.tables.advertisement.sales.AffiliateSalesEntity"
var logUtil = null
var tableName = "affiliate"

func jfields_AffiliateSalesEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AffiliateSalesEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_AffiliateSalesEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func delete_1(value):
    while true:
        super.deleteWhere_2(StoreFrontData.getInstance_0().NAME, value)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, self.commonStrings.delete)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.delete, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func createTableStatement_0():
    var entryData = EntryData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(entryData.ID).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(StoreFrontData.getInstance_0().NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(GroupData.NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(DynamicObjectData.NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(entryData.TIMECREATED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(entryData.LASTMODIFIED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(entryData.ID).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    var returnStr = super.createTable_1(createTableStatement_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return returnStr

func update_1(updatedValues):
    super.updateWhere_3(EntryData.getInstance_0().ID, updatedValues.get_1(EntryData.getInstance_0().ID), updatedValues)
    if JThrowable.any_pending and JThrowable.pending != null: return

func dropTable_0():
    return super.dropTable_0()

func insert_1(values):
    super.insert_1(values)
    if JThrowable.any_pending and JThrowable.pending != null: return

