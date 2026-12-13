# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.areas
class_name AdvertisementAreasEntity
extends AbSqlBean

const jinterfaces_AdvertisementAreasEntity = " AdvertisementAreasEntityInterface "
const jclassname_AdvertisementAreasEntity = "org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntity"
var logUtil = null
var tableName = "advertisements"

func jfields_AdvertisementAreasEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AdvertisementAreasEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_AdvertisementAreasEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func delete_1(value):
    while true:
        super.deleteWhere_2(EntryData.getInstance_0().ID, value)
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

func get_1(storeName):
    var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(StoreFrontData.getInstance_0().NAME, storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMapVector = super.getRows_1(keysAndValues)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = hashMapVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var hashMap = hashMapVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (hashMap != null):
                vector.add_1(AdvertisementArea.new().jinit_AdvertisementArea_1(hashMap))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

func get_2(storeName, advertisementAreaName):
    var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(StoreFrontData.getInstance_0().NAME, storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(AdvertisementAreaData.getInstance_0().NAME, advertisementAreaName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = super.getRow_1(keysAndValues)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (hashMap != null):
        return AdvertisementArea.new().jinit_AdvertisementArea_1(hashMap)
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func createTableStatement_0():
    var advertisementAreaData = AdvertisementAreaData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTableName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(advertisementAreaData.NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(StoreFrontData.getInstance_0().NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(advertisementAreaData.DESCRIPTION).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(advertisementAreaData.CONSTRAINTS).append_1(self.sqlTypeStrings.BLOB_NOT_NULL).append_1(AdvertisementCampaignData.getInstance_0().NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(EntryData.getInstance_0().TIMECREATED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().LASTMODIFIED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(advertisementAreaData.NAME).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    var returnStr = super.createTable_1(createTableStatement_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return returnStr

func update_1(updatedValues):
    super.updateWhere_3(AdvertisementAreaData.getInstance_0().NAME, updatedValues.get_1(AdvertisementAreaData.getInstance_0().NAME), updatedValues)
    if JThrowable.any_pending and JThrowable.pending != null: return

func dropTable_0():
    return super.dropTable_0()

func insert_1(values):
    super.insert_1(values)
    if JThrowable.any_pending and JThrowable.pending != null: return

