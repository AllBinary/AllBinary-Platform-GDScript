# Generated Code Do Not Modify
# package org.allbinary.data.tables.workflow
class_name WorkFlowEntity
extends AbSqlBean

const jinterfaces_WorkFlowEntity = " WorkFlowEntityInterface "
const jclassname_WorkFlowEntity = "org.allbinary.data.tables.workflow.WorkFlowEntity"
var logUtil = null
var abeClientInformation = null
var tableName = "workflows"
var METHOD_GET = "get()"
var METHOD_UPDATE = "update"

func jfields_WorkFlowEntity():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_WorkFlowEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_WorkFlowEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_1(values):
    while true:
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, J.jstaticof(WorkFlowEntity, "INSERT"))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, J.jstaticof(WorkFlowEntity, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func delete_2(name, storeName):
    while true:
        var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        keysAndValues.put_2(WorkFlowData.getInstance_0().NAME, name)
        if JThrowable.any_pending and JThrowable.pending != null: break
        keysAndValues.put_2(StoreFrontData.getInstance_0().NAME, storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.deleteWhere_1(keysAndValues)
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

func get_2(name, storeName):
    while true:
        var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        keysAndValues.put_2(WorkFlowData.getInstance_0().NAME, name)
        if JThrowable.any_pending and JThrowable.pending != null: break
        keysAndValues.put_2(StoreFrontData.getInstance_0().NAME, storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashMap = super.getRow_1(keysAndValues)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69462 = DbWorkFlowFactory.getInstance_0().getInstance_2(self.abeClientInformation, hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69462
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.METHOD_GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.METHOD_GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func get_1(storeName):
    while true:
        var workFlowsVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        keysAndValues.put_2(StoreFrontData.getInstance_0().NAME, storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashMapVector = super.getRows_1(keysAndValues)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = hashMapVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var i = 0
            while (i < size):
                var workFlowHashMap = hashMapVector.get_1(i)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (workFlowHashMap != null):
                    workFlowsVector.add_1(DbWorkFlowFactory.getInstance_0().getInstance_2(self.abeClientInformation, workFlowHashMap))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return workFlowsVector
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.METHOD_GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func update_1(updatedValues):
    while true:
        var wherekeysAndValues = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        wherekeysAndValues.put_2(WorkFlowData.getInstance_0().NAME, updatedValues.get_1(WorkFlowData.getInstance_0().NAME))
        if JThrowable.any_pending and JThrowable.pending != null: break
        wherekeysAndValues.put_2(StoreFrontData.getInstance_0().NAME, updatedValues.get_1(StoreFrontData.getInstance_0().NAME))
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.updateWhere_2(wherekeysAndValues, updatedValues)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.METHOD_UPDATE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func createTableStatement_0():
    var workFlowData = WorkFlowData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE).append_1(self.tableName).append_1(self.sqlStrings.START).append_1(workFlowData.NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(StoreFrontData.getInstance_0().NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(DynamicObjectData.NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(workFlowData.DATA).append_1(self.sqlTypeStrings.BLOB_NOT_NULL).append_1(EntryData.getInstance_0().TIMECREATED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().LASTMODIFIED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(workFlowData.NAME).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func dropTable_0():
    return super.dropTable_0()

