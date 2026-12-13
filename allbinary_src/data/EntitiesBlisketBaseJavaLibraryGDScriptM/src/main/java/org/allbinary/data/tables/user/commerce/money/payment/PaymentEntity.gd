# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment
class_name PaymentEntity
extends AbSqlBean

const jinterfaces_PaymentEntity = " PaymentEntityInterface "
const jclassname_PaymentEntity = "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity"
var logUtil = null
var tableName = "payment"

func jfields_PaymentEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_PaymentEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getLastId_1(userName):
    return super.getLargestIntegerInColumnWhere_3(PaymentData.ID, UserData.USERNAME, userName)

func setDefault_2(userName, index):
    while true:
        var updateKeyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var whereKeyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereKeyAndValue.put_2(UserData.USERNAME, userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var paymentInterface = getDefault_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (paymentInterface != null):
            updateKeyAndValue.put_2(EntryData.getInstance_0().DEFAULT, StringUtil.getInstance_0().EMPTY_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            whereKeyAndValue.put_2(PaymentData.ID, paymentInterface.getId_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            super.updateWhere_2(whereKeyAndValue, updateKeyAndValue)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateKeyAndValue.put_2(EntryData.getInstance_0().DEFAULT, EntryData.getInstance_0().DEFAULT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereKeyAndValue.put_2(PaymentData.ID, J.d_toString_0(index))
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.updateWhere_2(whereKeyAndValue, updateKeyAndValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "setDefault")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "setDefault", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func get_1(userName):
    while true:
        var paymentVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        keyAndValue.put_2(UserData.USERNAME, userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var paymentList = super.getRows_1(keyAndValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = paymentList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var paymentHashMap = paymentList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var payment = Payment.new().jinit_Payment_1(paymentHashMap)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (payment != null):
                    paymentVector.add_1(payment)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return paymentVector
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getDefault_1(userName):
    while true:
        var paymentHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var updateKeyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateKeyAndValue.put_2(EntryData.getInstance_0().DEFAULT, EntryData.getInstance_0().DEFAULT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateKeyAndValue.put_2(UserData.USERNAME, userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        paymentHashMap = super.getRow_1(updateKeyAndValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (paymentHashMap != null):
            var payment = Payment.new().jinit_Payment_1(paymentHashMap)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "getDefault")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return payment
        else:
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "getDefault", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func remove_2(userName, index):
    while true:
        var whereHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereHashMap.put_2(UserData.USERNAME, userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereHashMap.put_2(PaymentData.ID, J.d_toString_0(index))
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

func add_2(userName, paymentInterface):
    while true:
        var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(PaymentIdGenerator.new().jinit_PaymentIdGenerator_0().getNext_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(paymentInterface.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(paymentInterface.getType_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(paymentInterface.getExpiration_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var random = Random.new().jinit_Random_0().nextInt_1(SuperCrypt.KEYMAX)
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(SuperCrypt.new().jinit_SuperCrypt_1(random).encrypt_1(paymentInterface.getNumber_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(J.d_toString_0(random))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.insert_1(vector)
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
    var entryData = EntryData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE).append_1(self.tableName).append_1(self.sqlStrings.START).append_1(PaymentData.ID).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_1(UserData.USERNAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(entryData.DEFAULT).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(PaymentData.NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(PaymentData.TYPE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(PaymentData.EXPIRATION).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(PaymentData.NUMBER).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(entryData.ENCRYPTION).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(entryData.TIMECREATED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(PaymentData.ID).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func drop_0():
    return super.dropTable_0()

func insert_1(values):
    super.insert_1(values)
    if JThrowable.any_pending and JThrowable.pending != null: return

func dropTable_0():
    return super.dropTable_0()

