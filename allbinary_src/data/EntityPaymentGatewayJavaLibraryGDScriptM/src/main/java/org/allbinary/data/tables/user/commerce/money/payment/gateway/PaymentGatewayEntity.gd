# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.gateway
class_name PaymentGatewayEntity
extends AbSqlBean

const jinterfaces_PaymentGatewayEntity = " PaymentGatewayEntityInterface "
const jclassname_PaymentGatewayEntity = "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity"
var logUtil = null
var tableName = "paymentgateways"

func jfields_PaymentGatewayEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentGatewayEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_PaymentGatewayEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
        self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func add_1(paymentGatewayInterface):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.START, self, "add")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(PaymentGatewayIdGenerator.new().jinit_PaymentGatewayIdGenerator_0().getNext_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.addAllList_1(PaymentGatewayEncryptedMapping.new().jinit_PaymentGatewayEncryptedMapping_1(paymentGatewayInterface).toVector_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.insert_1(vector)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.END, self, "add")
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

func update_1(paymentGatewayInterface):
    while true:
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        paymentGatewayInterface.setLastModified_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var whereKeyValuePairs = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereKeyValuePairs.put_2(J.d_toString_0(StoreFrontData.getInstance_0().NAME), paymentGatewayInterface.getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereKeyValuePairs.put_2(J.d_toString_0(PaymentGatewayData.NAME), paymentGatewayInterface.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (whereKeyValuePairs.get_1(EntryData.getInstance_0().TIMECREATED) != null):
            JThrowable.jraise(Exception.new().jinit_Exception_1("Don't update TimeCreated for update"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var updateHashMap = PaymentGatewayEncryptedMapping.new().jinit_PaymentGatewayEncryptedMapping_1(paymentGatewayInterface).toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.updateWhere_2(whereKeyValuePairs, updateHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "update")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "update", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPaymentGatewayInterface_2(storeName, paymentType):
    while true:
        var paymentGatewayHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var whereKeyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereKeyAndValue.put_2(J.d_toString_0(StoreFrontData.getInstance_0().NAME), storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereKeyAndValue.put_2(J.d_toString_0(PaymentGatewayData.NAME), paymentType.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        paymentGatewayHashMap = super.getRow_1(whereKeyAndValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (paymentGatewayHashMap != null):
            var userName = paymentGatewayHashMap.get_1(J.d_toString_0(UserData.USERNAME))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var password = paymentGatewayHashMap.get_1(J.d_toString_0(UserData.PASSWORD))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var special1 = paymentGatewayHashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL1))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var special2 = paymentGatewayHashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL2))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var special3 = paymentGatewayHashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL3))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var special4 = paymentGatewayHashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL4))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var special5 = paymentGatewayHashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL5))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var special6 = paymentGatewayHashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL6))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var special7 = paymentGatewayHashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL7))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var special8 = paymentGatewayHashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL8))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var special9 = paymentGatewayHashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL9))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var superCrypt = SuperCrypt.new().jinit_SuperCrypt_1(PaymentGatewayData.CRYPTNUM)
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayHashMap.put_2(J.d_toString_0(UserData.USERNAME), superCrypt.decrypt_1(userName))
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayHashMap.put_2(J.d_toString_0(UserData.PASSWORD), superCrypt.decrypt_1(password))
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL1), superCrypt.decrypt_1(special1))
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL2), superCrypt.decrypt_1(special2))
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL3), superCrypt.decrypt_1(special3))
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL4), superCrypt.decrypt_1(special4))
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL5), superCrypt.decrypt_1(special5))
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL6), superCrypt.decrypt_1(special6))
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL7), superCrypt.decrypt_1(special7))
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL8), superCrypt.decrypt_1(special8))
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL9), superCrypt.decrypt_1(special9))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var paymentGatewayInterface = PaymentGatewayInterfaceFactory.new().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(paymentGatewayHashMap)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "getPaymentGatewayInterface()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return paymentGatewayInterface
        else:
            var jreturnN70180 = PaymentGatewayInterfaceFactory.new().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(paymentType)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN70180
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4((J.jstrs("Command Failed for paymentType: ") + J.jstrs(paymentType.getName_0())), self, "getPaymentGatewayInterface", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func findPaymentTypeVectorByStore_1(storeName):
    while true:
        var paymentGatewayNameVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        paymentGatewayNameVector = super.getColumnWhere_3(J.d_toString_0(PaymentGatewayData.NAME), J.d_toString_0(StoreFrontData.getInstance_0().NAME), storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (paymentGatewayNameVector != null):
            var paymentGatewayVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = paymentGatewayNameVector.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var i = 0
                while (i < size):
                    var paymentTypeString = paymentGatewayNameVector.get_1(i)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var paymentType = BasicPaymentTypeUtil.getInstance_0().get_1(paymentTypeString)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    paymentGatewayVector.add_1(paymentType)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    i = J.jint(i + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "findPaymentTypeVectorByStore()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return paymentGatewayVector
        else:
            var jreturnN72589 = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN72589
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "findPaymentTypeVectorByStore", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func remove_2(storeName, paymentType):
    while true:
        var whereHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereHashMap.put_2(J.d_toString_0(StoreFrontData.getInstance_0().NAME), storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereHashMap.put_2(J.d_toString_0(PaymentGatewayData.NAME), paymentType.getName_0())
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

func createTableStatement_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.ID))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(EntryData.getInstance_0().ENABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(PaymentData.METHOD)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.MODE))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.TESTPROTOCOL))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.TESTSERVER))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.TESTPORT))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.TESTPATH))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SERVERPROTOCOL))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SERVER))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SERVERPORT))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SERVERPATH))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(UserData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(UserData.PASSWORD)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.TIMEOUT))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.PROXYPROTOCOL))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.PROXYSERVER))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.PROXYPORT))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.PROXYPATH))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.PROXYUSERNAME))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.PROXYPASSWORD))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.PROXYTIMEOUT))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SPECIAL1))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SPECIAL2))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SPECIAL3))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SPECIAL4))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SPECIAL5))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SPECIAL6))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SPECIAL7))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SPECIAL8))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.SPECIAL9))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(EntryData.getInstance_0().LASTMODIFIED)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(EntryData.getInstance_0().TIMECREATED)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.PRIMARY_KEY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(PaymentGatewayData.ID))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func dropTable_0():
    return super.dropTable_0()

