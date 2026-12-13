# Generated Code Do Not Modify
# package org.allbinary.data.tables.transform.info
class_name TransformInfoEntity
extends AbSqlBean

const jinterfaces_TransformInfoEntity = " TransformInfoEntityInterface "
const jclassname_TransformInfoEntity = "org.allbinary.data.tables.transform.info.TransformInfoEntity"
var logUtil = null
var tableName = "transforminfo"
var abeClientInformation = null
var transformInfoFactoryInterface = null
var transformInfoObjectConfigAndManipulatorFactoryInterface = null
var transformInfoObjectConfigGeneratorFactoryInterface = null

func jfields_TransformInfoEntity():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_TransformInfoEntity_3(transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface):
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_TransformInfoEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transformInfoObjectConfigGeneratorFactoryInterface = transformInfoObjectConfigGeneratorFactoryInterface
    self.transformInfoObjectConfigAndManipulatorFactoryInterface = transformInfoObjectConfigAndManipulatorFactoryInterface
    self.transformInfoFactoryInterface = transformInfoFactoryInterface
    return self

func insert_1(values):
    while true:
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, J.jstaticof(TransformInfoEntity, "INSERT"))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, J.jstaticof(TransformInfoEntity, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func delete_1(value):
    while true:
        super.deleteWhere_2(TransformInfoData.getInstance_0().NAME, value)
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

func get_3(name, propertiesHashMap, pageContext):
    var transformInfoData = TransformInfoData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(transformInfoData.NAME, name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = super.getRow_1(keysAndValues)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (hashMap != null):
        var anyType = hashMap.get_1(transformInfoData.OBJECTCONFIG)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (anyType != null):
            var string = anyType
            hashMap.put_2(transformInfoData.OBJECTCONFIG, J.jnewstring(Encoder.decode_1(string)))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var objectData = hashMap.get_1(transformInfoData.DATA)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (objectData != null):
            var string = objectData
            hashMap.put_2(transformInfoData.DATA, J.jnewstring(Encoder.decode_1(string)))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return self.transformInfoFactoryInterface.getInstance_3(hashMap, propertiesHashMap, pageContext)
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getObjectConfigs_1(storeName):
    var objectConfigVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var objectConfigColumnVector = getColumnWhere_3(TransformInfoData.getInstance_0().OBJECTCONFIG, StoreFrontData.getInstance_0().NAME, storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = objectConfigColumnVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var objectConfigString = objectConfigColumnVector.get_1(i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            objectConfigString = J.jnewstring(Encoder.decode_1(objectConfigString))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            objectConfigVector.add_1(self.transformInfoObjectConfigAndManipulatorFactoryInterface.getInstance_3(self.abeClientInformation, self, DomDocumentHelper.create_1(objectConfigString)))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return objectConfigVector

func getNames_1(storeName):
    var viewNameVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var columnVector = getColumnWhere_3(TransformInfoData.getInstance_0().NAME, StoreFrontData.getInstance_0().NAME, storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = columnVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var viewNameString = columnVector.get_1(i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            viewNameVector.add_1(viewNameString)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return viewNameVector

func createTableStatement_0():
    var transformInfoData = TransformInfoData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(transformInfoData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(transformInfoData.OBJECTFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(transformInfoData.OBJECT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(transformInfoData.OBJECTCONFIGFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(transformInfoData.OBJECTCONFIG)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(transformInfoData.TEMPLATEFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(transformInfoData.TEMPLATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(transformInfoData.DATAFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(transformInfoData.DATA)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(EntryData.getInstance_0().LASTMODIFIED)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(EntryData.getInstance_0().TIMECREATED)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.PRIMARY_KEY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(transformInfoData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func update_1(updatedValues):
    super.updateWhere_3(TransformInfoData.getInstance_0().NAME, updatedValues.get_1(TransformInfoData.getInstance_0().NAME), updatedValues)
    if JThrowable.any_pending and JThrowable.pending != null: return

func dropTable_0():
    return super.dropTable_0()

