# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order
class_name OrderHistoryEntity
extends AbSqlBean

const jinterfaces_OrderHistoryEntity = " OrderHistoryEntityInterface "
const jclassname_OrderHistoryEntity = "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity"
var logUtil = null
var tableName = "orderhistory"

func jfields_OrderHistoryEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_OrderHistoryEntity_0():
    super.jinit_AbSqlBean_1(HistoryDbInitInfo.new().jinit_HistoryDbInitInfo_0())
    self.jfields_OrderHistoryEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_2(userName, order):
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var paymentInterface = PaymentEntity.new().jinit_PaymentEntity_0().getDefault_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var billingAddress = BillingAddressesEntity.new().jinit_BillingAddressesEntity_1(userName).getDefault_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var shippingAddress = ShippingAddressesEntity.new().jinit_ShippingAddressesEntity_1(userName).getDefault_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontInterface = StoreFrontFactory.getInstance_1(order.getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var shippingInterface = ShippingMethods.new().jinit_ShippingMethods_2(abeClientInformation, storeFrontInterface).getShippingInterface_1(order.getShippingMethod_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var shippingCost = shippingInterface.getCost_1(order)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basketInterface = order.getBasket_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var subTotal = basketInterface.getSubTotal_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var taxRate = TaxFactory.getInstance_0().getInstance_2(abeClientInformation, storeFrontInterface).getTaxRate_2(shippingAddress, storeFrontInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var tax = Money.new().jinit_Money_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var total = Money.new().jinit_Money_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        total.add_1(J.d_toString_0(shippingCost))
        if JThrowable.any_pending and JThrowable.pending != null: break
        total.add_1(J.d_toString_0(subTotal))
        if JThrowable.any_pending and JThrowable.pending != null: break
        tax.add_1(J.d_toString_0(total))
        if JThrowable.any_pending and JThrowable.pending != null: break
        tax.multiply_1(taxRate)
        if JThrowable.any_pending and JThrowable.pending != null: break
        total.add_1(J.d_toString_0(tax))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var empty = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(OrderHistoryIdGenerator.new().jinit_OrderHistoryIdGenerator_0().getNext_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var ZERO = TableDataFactory.getInstance_0().ZERO_STRING
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(order.getId_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(order.getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(ZERO)
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(ZERO)
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(ZERO)
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(OrderHistoryData.PREPROCESSING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(order.getPaymentMethod_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (paymentInterface != null):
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
        else:
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(ZERO)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (billingAddress != null):
            vector.add_1(billingAddress.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(billingAddress.getStreet_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(billingAddress.getCity_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(billingAddress.getState_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(billingAddress.getCode_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(billingAddress.getCountry_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (shippingAddress != null):
            vector.add_1(shippingAddress.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(shippingAddress.getStreet_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(shippingAddress.getCity_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(shippingAddress.getState_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(shippingAddress.getCode_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(shippingAddress.getCountry_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
            vector.add_1(empty)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(order.getShippingMethod_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(J.d_toString_0(subTotal))
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(J.d_toString_0(shippingCost))
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(J.d_toString_0(tax))
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(J.d_toString_0(total))
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(order.getSpecial_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(order.getUserComments_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(order.getUserCancelComments_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(order.getStoreComments_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(order.getStoreCancelComments_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        insert_1(vector)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, J.jstaticof(OrderHistoryEntity, "INSERT"))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4((J.jstrs("Command Failed: ") + J.jstr(vector)), self, J.jstaticof(OrderHistoryEntity, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func insert_1(values):
    while true:
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, J.jstaticof(OrderHistoryEntity, "INSERT"))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, J.jstaticof(OrderHistoryEntity, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setStatus_2(orderId, status):
    while true:
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var updateHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateHashMap.put_2(OrderHistoryData.STATUS, status)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.s_compareTo_1(status, OrderHistoryData.CANCELLED) == 0):
            updateHashMap.put_2(OrderHistoryData.CANCELDATE, time)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (J.s_compareTo_1(status, OrderHistoryData.SHIPPED) == 0):
            updateHashMap.put_2(OrderHistoryData.SHIPPEDDATE, time)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.updateWhere_3(OrderData.ID, orderId, updateHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "setStatus", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPaymentMethod_2(orderId, paymentMethod):
    while true:
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var updateHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateHashMap.put_2(PaymentData.METHOD, paymentMethod)
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateHashMap.put_2(OrderHistoryData.TRANSDATE, time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.updateWhere_3(OrderData.ID, orderId, updateHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "setPaymentMethod", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getStoreOrders_1(storeFrontInterface):
    var orderReviewVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var whereHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    whereHashMap.put_2(StoreFrontData.getInstance_0().NAME, storeFrontInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var orderHashMapVector = super.getRows_1(whereHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = orderHashMapVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var orderReviewHashMap = orderHashMapVector.get_1(i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var orderReview = OrderHistory.new().jinit_OrderHistory_2(Basket.new().jinit_Basket_0(), orderReviewHashMap)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            orderReviewVector.add_1(orderReview)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return orderReviewVector

func getOrders_1(userName):
    var orderReviewVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var whereHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    whereHashMap.put_2(UserData.USERNAME, userName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var orderHashMapVector = super.getRows_1(whereHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = orderHashMapVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var orderReviewHashMap = orderHashMapVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var orderReview = OrderHistory.new().jinit_OrderHistory_2(Basket.new().jinit_Basket_0(), orderReviewHashMap)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            orderReviewVector.add_1(orderReview)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return orderReviewVector

func getOrders_3(status, fromDate, toDate):
    var orderReviewVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var whereHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    whereHashMap.put_2(OrderHistoryData.STATUS, status)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var orderHashMapVector = super.getRowsWhereBetween_4(whereHashMap, OrderHistoryData.ORDERDATE, fromDate, toDate)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = orderHashMapVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var orderReviewHashMap = orderHashMapVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var orderReview = OrderHistory.new().jinit_OrderHistory_2(Basket.new().jinit_Basket_0(), orderReviewHashMap)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            orderReviewVector.add_1(orderReview)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return orderReviewVector

func getOrders_2(fromDate, toDate):
    var orderReviewVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var orderHashMapVector = super.getRowsWhereBetween_3(OrderHistoryData.ORDERDATE, fromDate, toDate)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = orderHashMapVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var orderReviewHashMap = orderHashMapVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var orderReview = OrderHistory.new().jinit_OrderHistory_2(Basket.new().jinit_Basket_0(), orderReviewHashMap)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            orderReviewVector.add_1(orderReview)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return orderReviewVector

func getOrder_1(id):
    var whereHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    whereHashMap.put_2(OrderData.ID, id)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var orderReviewHashMap = super.getRow_1(whereHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (orderReviewHashMap != null):
        var orderHistory = OrderHistory.new().jinit_OrderHistory_2(Basket.new().jinit_Basket_0(), orderReviewHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return orderHistory
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func createTableStatement_0():
    var entryData = EntryData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("CREATE TABLE ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" (")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(entryData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(UserData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.SHIPPEDDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.ORDERDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.TRANSDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.CANCELDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.STATUS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(PaymentData.METHOD)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(PaymentData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" VARCHAR(255) ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(PaymentData.TYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" VARCHAR(255) ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(PaymentData.EXPIRATION)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" VARCHAR(255) ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(PaymentData.NUMBER)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" VARCHAR(255) ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(entryData.ENCRYPTION)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(BillingAddressData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(BillingAddressData.STREET)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(BillingAddressData.CITY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(BillingAddressData.STATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(BillingAddressData.CODE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(BillingAddressData.COUNTRY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.STREET)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.CITY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.STATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.CODE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingAddressData.COUNTRY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(ShippingMethodData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.SUBTOTAL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.SHIPPINGCOST)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.TAX)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderHistoryData.TOTAL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(entryData.SPECIAL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" VARCHAR(255) ,")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderData.CUSTOMERCOMMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderData.CUSTOMERCANCELCOMMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderData.STORECOMMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(OrderData.STORECANCELCOMMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlTypeStrings.BLOB_NOT_NULL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("PRIMARY KEY(")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(entryData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(") )")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func dropTable_0():
    return super.dropTable_0()

func update_2(whereHashMap, orderHashMap):
    while true:
        updateWhere_2(whereHashMap, orderHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

