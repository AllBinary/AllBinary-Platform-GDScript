# Generated Code Do Not Modify
# package org.allbinary.data.tables.generator
class_name IdGeneratorEntity
extends AbSqlBean

const jinterfaces_IdGeneratorEntity = " IdGeneratorEntityInterface "
const jclassname_IdGeneratorEntity = "org.allbinary.data.tables.generator.IdGeneratorEntity"
var logUtil = null
var tableName = "idgenerator"
var tableData = null
var NAME = "NAME"
var VALUE = "VALUE"

func jfields_IdGeneratorEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_IdGeneratorEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_IdGeneratorEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tableData = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.sqlStrings.CREATE_TABLE).append_1(self.tableName).append_1(self.sqlStrings.START).append_1(self.NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(self.VALUE).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(self.NAME).append_1(self.sqlStrings.END))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    super.setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func get_1(name):
    var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(self.NAME, name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = super.getRow_1(keysAndValues)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (J.s_compareTo_1((hashMap.get_1(self.NAME)), name) != 0):
        JThrowable.jraise(Exception.new().jinit_Exception_1("results do not match"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var value = hashMap.get_1(self.VALUE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return Long.parseLong_1(value)

func insert_1(values):
    while true:
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings.SUCCESS, self, J.jstaticof(IdGeneratorEntity, "INSERT"))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.FAILURE, self, J.jstaticof(IdGeneratorEntity, "INSERT"), e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func delete_1(value):
    while true:
        super.deleteWhere_2(self.NAME, value)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings.SUCCESS, self, self.commonStrings.delete)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.delete, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_2(name, value):
    var map = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    map.put_2(self.NAME, name)
    if JThrowable.any_pending and JThrowable.pending != null: return
    map.put_2(self.VALUE, J.d_toString_0(value))
    if JThrowable.any_pending and JThrowable.pending != null: return
    update_1(map)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_1(hashMap):
    super.updateWhere_3(self.NAME, hashMap.get_1(self.NAME), hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return

func createTable_0():
    var returnStr = super.createTable_1(self.tableData)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return returnStr

func dropTable_0():
    return super.dropTable_0()

func deleteWhere_2(key, value):
    super.deleteWhere_2(key, value)
    if JThrowable.any_pending and JThrowable.pending != null: return

