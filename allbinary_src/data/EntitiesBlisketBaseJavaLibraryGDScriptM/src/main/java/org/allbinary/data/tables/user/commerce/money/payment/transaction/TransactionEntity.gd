# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction
class_name TransactionEntity
extends AbSqlBean

const jinterfaces_TransactionEntity = " TransactionEntityInterface "
const jclassname_TransactionEntity = "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntity"
var logUtil = null
var tableName = "vtrans"

func jfields_TransactionEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TransactionEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_TransactionEntity()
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

func add_3(userName, orderNumber, paymentTransactionInterface):
    while true:
        var values = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(orderNumber)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.addAllList_1(paymentTransactionInterface.toVector_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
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

func createTableStatement_0():
    var paymentTransactionKeysFactory = PaymentTransactionKeysFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderData.ID).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(UserData.USERNAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.TRXTYPE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.TENDER)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.ACCT)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.EXPDATE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.AMT)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.AUTHCODE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.MICR)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.CHECKNUM)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.NAME)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.STREET)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.CITY)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.STATE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.ZIP)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.DL)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.EMAIL)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.COMMENT1)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.COMMENT2)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.ORIGID)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.PONUM)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.DESC)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.DESC1TO4)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.INVNUM)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SHIPTOZIP)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SWIPE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.TAXAMT)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.COMMCARD)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.DUTYAMT)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.FREIGHTAMT)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.ORDERDATE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.TAXEXEMPT)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.COUNTRYCODE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.CUSTCODE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.CVV2)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.ABA)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.ACCTTYPE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.DISCOUNT)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.FIRSTNAME)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.LASTNAME)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SHIPFROMZIP)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.PRENOTE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.CHKTYPE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.DOB)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.PHONENUM)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SS)).append_1(" VARCHAR(30) NOT NULL,").append_1(J.d_toString_0(paymentTransactionKeysFactory.COMPANYNAME)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.COUNTRY)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SHIPTOCITY)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SHIPTOFIRSTNAME)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SHIPTOLASTNAME)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SHIPTOSTATE)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SHIPTOSTREET)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SPECIAL1)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SPECIAL2)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(J.d_toString_0(paymentTransactionKeysFactory.SPECIAL3)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(EntryData.getInstance_0().LASTMODIFIED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().TIMECREATED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(OrderData.ID).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func dropTable_0():
    return super.dropTable_0()

