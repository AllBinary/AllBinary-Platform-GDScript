# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.permissions
class_name PermissionItemsEntity
extends AbSqlBean

const jinterfaces_PermissionItemsEntity = " PermissionItemsEntityInterface "
const jclassname_PermissionItemsEntity = "org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntity"
var logUtil = null
var basicItemData = null
var tableName = "permissionitems"

func jfields_PermissionItemsEntity():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_PermissionItemsEntity_0():
    super.jinit_AbSqlBean_1(InventoryDbInitInfo.new().jinit_InventoryDbInitInfo_0())
    self.jfields_PermissionItemsEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_1(values):
    while true:
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, J.jstaticof(PermissionItemsEntity, "INSERT"))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, J.jstaticof(PermissionItemsEntity, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func delete_1(value):
    while true:
        super.deleteWhere_2(self.basicItemData.ID, value)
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
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE).append_1(self.tableName).append_1(self.sqlStrings.START).append_1(self.basicItemData.ID).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.basicItemData.NUMBER).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().ENABLE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(PermissionItemData.WHO).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(PermissionItemData.WHAT).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(PermissionItemData.TYPE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(PermissionItemData.REMOTE_ADDR).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(PermissionItemData.START_TIME).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(PermissionItemData.END_TIME).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.basicItemData.PRICE).append_1(" DECIMAL (11,2) NOT NULL,").append_1(EntryData.getInstance_0().TIMECREATED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().LASTMODIFIED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(self.basicItemData.ID).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func update_1(updatedValues):
    super.updateWhere_3(self.basicItemData.ID, updatedValues.get_1(self.basicItemData.ID), updatedValues)
    if JThrowable.any_pending and JThrowable.pending != null: return

func dropTable_0():
    return super.dropTable_0()

