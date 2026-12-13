# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction
class_name TransactionResultEntity
extends AbSqlBean

const jinterfaces_TransactionResultEntity = " TransactionResultEntityInterface "
const jclassname_TransactionResultEntity = "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntity"
var logUtil = null
var tableName = "vresults"

func jfields_TransactionResultEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TransactionResultEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_TransactionResultEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func remove_2(userName, orderNumber):
    while true:
        var whereHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereHashMap.put_2(OrderData.ID, orderNumber)
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereHashMap.put_2(UserData.USERNAME, userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.deleteWhere_1(whereHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "remove")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "remove", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func add_3(userName, orderNumber, transactionResultInterface):
    while true:
        var values = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(orderNumber)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.addAllList_1(transactionResultInterface.getValues_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var time = J.d_toString_0(calendar.getTimeInMillis_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "add")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "add", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTransactionResultInterface_1(orderNumber):
    while true:
        var resultHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var updateKeyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateKeyAndValue.put_2(OrderData.ID, orderNumber)
        if JThrowable.any_pending and JThrowable.pending != null: break
        resultHashMap = super.getRow_1(updateKeyAndValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (resultHashMap != null):
            var transactionResult = TransactionResult.new().jinit_TransactionResult_1(resultHashMap)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "getTransactionResultInterface")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return transactionResult
        else:
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "getTransactionResultInterface", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func createTableStatement_0():
    var paymentTransactionKeysFactory = PaymentTransactionKeysFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE).append_1(self.tableName).append_1(self.sqlStrings.START).append_1(OrderData.ID).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(UserData.USERNAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(paymentTransactionKeysFactory.RESULT)).append_1(self.sqlTypeStrings.MAX_INT_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.PNREF)).append_1(self.sqlTypeStrings.TWELVE_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(paymentTransactionKeysFactory.RESPMSG)).append_1(self.sqlTypeStrings.BLOB_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.AUTHCODE)).append_1(self.sqlTypeStrings.SIX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.AVSADDR)).append_1(self.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(paymentTransactionKeysFactory.AVSZIP)).append_1(self.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.ORIGRESULT)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.STATUS)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(paymentTransactionKeysFactory.FRAUDCODE)).append_1(self.sqlTypeStrings.TWO_INT_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(paymentTransactionKeysFactory.FRAUDMSG)).append_1(self.sqlTypeStrings.MAX_INT_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(paymentTransactionKeysFactory.ERRCODE)).append_1(self.sqlTypeStrings.MAX_INT_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(paymentTransactionKeysFactory.SCORE)).append_1(self.sqlTypeStrings.THREE_INT_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(paymentTransactionKeysFactory.REASON1)).append_1(self.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.REASON2)).append_1(self.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.REASON3))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION1)).append_1(self.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION2)).append_1(self.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION3)).append_1(self.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION4)).append_1(self.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION5)).append_1(self.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION6)).append_1(self.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.EXCEPTION7)).append_1(self.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(EntryData.getInstance_0().LASTMODIFIED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().TIMECREATED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(OrderData.ID).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func dropTable_0():
    return super.dropTable_0()

