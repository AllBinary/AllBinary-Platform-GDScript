# Generated Code Do Not Modify
# package org.allbinary.data.tables.context.module.storefronts
class_name StoreFrontsEntity
extends AbSqlBean

const jinterfaces_StoreFrontsEntity = " StoreFrontsEntityInterface "
const jclassname_StoreFrontsEntity = "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity"
var logUtil = null
var tableName = "storefronts"

func jfields_StoreFrontsEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreFrontsEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_StoreFrontsEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_1(values):
    while true:
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, J.jstaticof(StoreFrontsEntity, "INSERT"))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, J.jstaticof(StoreFrontsEntity, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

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

func getStoreFrontInterface_1(name):
    var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(StoreFrontData.getInstance_0().NAME, name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeHashMap = super.getRow_1(keysAndValues)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (storeHashMap != null):
        return StoreFront.new().jinit_StoreFront_1(storeHashMap)
    else:
        return StoreFront.new().jinit_StoreFront_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getStoreFrontNames_0():
    var storeFrontNames = super.getColumn_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return storeFrontNames

func update_1(updatedValues):
    super.updateWhere_3(StoreFrontData.getInstance_0().NAME, updatedValues.get_1(StoreFrontData.getInstance_0().NAME), updatedValues)
    if JThrowable.any_pending and JThrowable.pending != null: return

func createTableStatement_0():
    var storeFrontData = StoreFrontData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.HOMEHOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.HOMEHOSTNAMEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.HOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.HOSTNAMEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.TESTHOMEHOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.TESTHOMEHOSTNAMEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.TESTHOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.TESTHOSTNAMEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.IMAGEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.STATICPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.CATEGORYPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.INVENTORYCONTROL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.CONFIGURATION)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.SUBSTORES)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.TAGLOCATION)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.PACKAGELOCATION)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.FTP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.FTPPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.FTPUSERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.FTPPASSWORD)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.TESTFTP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.TESTFTPPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.TESTFTPUSERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.TESTFTPPASSWORD)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(EntryData.getInstance_0().TIMECREATED)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(EntryData.getInstance_0().getInstance_0().LASTMODIFIED)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.PRIMARY_KEY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func dropTable_0():
    return super.dropTable_0()

