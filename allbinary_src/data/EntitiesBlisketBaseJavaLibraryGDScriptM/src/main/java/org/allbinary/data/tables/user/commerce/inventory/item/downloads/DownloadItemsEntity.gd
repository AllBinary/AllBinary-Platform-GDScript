# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads
class_name DownloadItemsEntity
extends AbSqlBean

const jinterfaces_DownloadItemsEntity = " DownloadItemsEntityInterface "
const jclassname_DownloadItemsEntity = "org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity"
var logUtil = null
var basicItemData = null
var tableName = "downloaditems"

func jfields_DownloadItemsEntity():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_DownloadItemsEntity_0():
    super.jinit_AbSqlBean_1(InventoryDbInitInfo.new().jinit_InventoryDbInitInfo_0())
    self.jfields_DownloadItemsEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_1(values):
    while true:
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, J.jstaticof(DownloadItemsEntity, "INSERT"))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, J.jstaticof(DownloadItemsEntity, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func delete_1(value):
    while true:
        super.deleteWhere_2(DownloadItemData.ID, value)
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

func update_1(updatedValues):
    super.updateWhere_3(DownloadItemData.ID, updatedValues.get_1(DownloadItemData.ID), updatedValues)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getForItem_1(id):
    var returnVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(self.basicItemData.ID, id)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vector = super.getRows_1(keysAndValues)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var hashMap = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            returnVector.add_1(DownloadableItem.new().jinit_DownloadableItem_1(hashMap))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
        self.logUtil.putF_3((J.jstrs("Found: ") + J.jstr(size)), self, "getForItem")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return returnVector

func getForItem_2(id, downloadItemId):
    var returnVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(self.basicItemData.ID, id)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(DownloadItemData.ID, downloadItemId)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vector = super.getRows_1(keysAndValues)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var hashMap = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            returnVector.add_1(DownloadableItem.new().jinit_DownloadableItem_1(hashMap))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
        self.logUtil.putF_3((J.jstrs("Found: ") + J.jstr(size)), self, "getForItem")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return returnVector

func createTableStatement_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE).append_1(self.tableName).append_1(self.sqlStrings.START).append_1(DownloadItemData.ID).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.basicItemData.ID).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().ENABLE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.SPECIAL_NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.VERSION).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.CHANGES).append_1(self.sqlTypeStrings.BLOB_NOT_NULL).append_1(DownloadItemData.SYSTEM).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.PLATFORM).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.LICENSE_FILE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(DownloadItemData.FILE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(DownloadItemData.SIZE).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(DownloadItemData.VALID_TIME).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(DownloadItemData.RETRIES).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().TIMECREATED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().LASTMODIFIED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(DownloadItemData.ID).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func dropTable_0():
    return super.dropTable_0()

