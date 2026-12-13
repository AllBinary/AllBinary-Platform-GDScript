# Generated Code Do Not Modify
# package org.allbinary.data.tables.staticpages
class_name StaticPagesEntity
extends AbSqlBean

const jinterfaces_StaticPagesEntity = " StaticPagesEntityInterface "
const jclassname_StaticPagesEntity = "org.allbinary.data.tables.staticpages.StaticPagesEntity"
var logUtil = null
var basicItemData = null
var TABLENAME = "staticpages"

func jfields_StaticPagesEntity():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_StaticPagesEntity_0():
    super.jinit_AbSqlBean_1(StaticPagesDbInitInfo.new().jinit_StaticPagesDbInitInfo_0())
    self.jfields_StaticPagesEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.TABLENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_1(values):
    while true:
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, J.jstaticof(StaticPagesEntity, "INSERT"))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, J.jstaticof(StaticPagesEntity, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getFile_2(store, keywords):
    var whereHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    whereHashMap.put_2(StoreFrontData.getInstance_0().NAME, store)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    whereHashMap.put_2(self.basicItemData.KEYWORDS, keywords)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var file = super.getField_2(whereHashMap, SearchData.PAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return file

func delete_1(keywords):
    super.deleteWhere_2(self.basicItemData.KEYWORDS, keywords)
    if JThrowable.any_pending and JThrowable.pending != null: return

func dropTable_0():
    var returnStr = super.dropTable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return returnStr

func update_1(updatedValues):
    super.updateWhere_3(self.basicItemData.KEYWORDS, updatedValues.get_1(self.basicItemData.KEYWORDS), updatedValues)
    if JThrowable.any_pending and JThrowable.pending != null: return

func createTableStatement_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE).append_1(self.TABLENAME).append_1(self.sqlStrings.START).append_1(StoreFrontData.getInstance_0().NAME).append_1(self.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL).append_1(self.basicItemData.KEYWORDS).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(SearchData.PAGE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(StoreFrontData.getInstance_0().NAME).append_1(CommonSeps.getInstance_0().COMMA_SEP).append_1(self.basicItemData.KEYWORDS).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

