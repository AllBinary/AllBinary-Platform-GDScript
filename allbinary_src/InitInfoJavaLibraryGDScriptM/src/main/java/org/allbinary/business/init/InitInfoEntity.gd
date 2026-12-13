# Generated Code Do Not Modify
# package org.allbinary.business.init
class_name InitInfoEntity
extends InitSql

const jinterfaces_InitInfoEntity = " "
const jclassname_InitInfoEntity = "org.allbinary.business.init.InitInfoEntity"
var NAME = "InitInfoEntity"
var NOTHING = "NOTHING"
var tableName = "initdata"
var tableData = null
var NOT_IN_DB = "Not In DB"
var METHOD_GET = "get()"
var METHOD_IS = "is()"
var METHOD_ADD = "add()"
var CREATED_SUCCESS = " Created Successfully"
var FAILED_TO_CREATE = "Failed to create "

func jfields_InitInfoEntity():
    return self

func jinit_InitInfoEntity_0():
    super.jinit_InitSql_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_InitInfoEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.sqlStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.NOTHING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(InitInfo.getInstance_0().TESTING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(InitInfo.getInstance_0().TESTHTMLPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(InitInfo.getInstance_0().MAINPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.sqlStrings.PRIMARY_KEY)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.NOTHING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tableData = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTable_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func get_0():
    while true:
        var keyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        keyAndValue.put_2(self.NOTHING, self.NOTHING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashMap = getRow_1(keyAndValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (hashMap != null):
            InitInfo.getInstance_0().set_1(hashMap)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return true
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADER):
                PreLogUtil.put_3(self.NOT_IN_DB, self.NAME, self.METHOD_GET)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self.NAME, self.METHOD_GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func is__0():
    while true:
        var keyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        keyAndValue.put_2(self.NOTHING, self.NOTHING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashMap = getRow_1(keyAndValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (hashMap != null):
            return true
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADER):
                PreLogUtil.put_3(self.NOT_IN_DB, self.NAME, self.METHOD_IS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self.NAME, self.METHOD_IS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func update_0():
    updateWhere_3(self.NOTHING, self.NOTHING, InitInfo.getInstance_0().toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func add_0():
    while true:
        var values = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.NOTHING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(InitInfo.getInstance_0().getTesting_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(InitInfo.getInstance_0().getTestHtmlPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(InitInfo.getInstance_0().getMainPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self.NAME, self.METHOD_ADD, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func createTable_0():
    if super.createTable_1(self.tableData):
        return (J.jstrs(self.tableName) + J.jstrs(self.CREATED_SUCCESS))
    else:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(self.FAILED_TO_CREATE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(self.tableData)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(AbPathData.getInstance_0().EXTENSION_SEP)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

