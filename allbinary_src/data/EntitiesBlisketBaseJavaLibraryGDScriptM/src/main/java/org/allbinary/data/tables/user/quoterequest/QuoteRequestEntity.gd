# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.quoterequest
class_name QuoteRequestEntity
extends AbSqlBean

const jinterfaces_QuoteRequestEntity = " QuoteRequestEntityInterface "
const jclassname_QuoteRequestEntity = "org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity"
var logUtil = null
var tableName = "quoterequest"

func jfields_QuoteRequestEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_QuoteRequestEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_QuoteRequestEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_1(values):
    while true:
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, J.jstaticof(QuoteRequestEntity, "INSERT"))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, J.jstaticof(QuoteRequestEntity, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func get_2(userName, id):
    var row = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    row.put_2(UserData.USERNAME, userName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    row.put_2(QuoteRequestData.getInstance_0().ID, Integer.toString_1(id))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var quoteRequestHashMap = super.getRow_1(row)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (quoteRequestHashMap != null):
        return QuoteRequest.new().jinit_QuoteRequest_1(quoteRequestHashMap)
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getIds_1(userName):
    return super.getColumnWhere_3(QuoteRequestData.getInstance_0().ID, UserData.USERNAME, userName)

func deleteWhere_2(key, value):
    while true:
        super.deleteWhere_2(key, value)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "deleteWhere")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "deleteWhere", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func createTableStatement_0():
    var quoteRequestData = QuoteRequestData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE).append_1(self.tableName).append_1(self.sqlStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(quoteRequestData.ID).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(UserData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(quoteRequestData.PROJECT_INFO)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(quoteRequestData.CUSTOMER_COMMENTS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(quoteRequestData.BUDGET)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(quoteRequestData.TIMEFRAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(quoteRequestData.COMMENTS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(EntryData.getInstance_0().TIMECREATED)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(EntryData.getInstance_0().LASTMODIFIED)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.PRIMARY_KEY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(quoteRequestData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func dropTable_0():
    var result = J.jnewstring(super.dropTable_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return result

func update_2(userName, updatedValues):
    super.updateWhere_3(UserData.USERNAME, userName, updatedValues)
    if JThrowable.any_pending and JThrowable.pending != null: return

