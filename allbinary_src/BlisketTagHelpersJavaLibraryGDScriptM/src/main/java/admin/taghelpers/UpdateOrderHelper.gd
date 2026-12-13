# Generated Code Do Not Modify
# package admin.taghelpers
class_name UpdateOrderHelper
extends TagHelper

const jinterfaces_UpdateOrderHelper = " "
const jclassname_UpdateOrderHelper = "admin.taghelpers.UpdateOrderHelper"
var logUtil = null
var request = null
var entryId = null
var orderId = null
var userName = null
var storeName = null
var shipDate = null
var orderDate = null
var transDate = null
var cancelDate = null
var status = null
var paymentMethod = null
var name = null
var type = null
var expiration = null
var number = null
var encryption = null
var billingName = null
var billingStreet = null
var billingCity = null
var billingState = null
var billingCode = null
var billingCountry = null
var shippingName = null
var shippingStreet = null
var shippingCity = null
var shippingState = null
var shippingCode = null
var shippingCountry = null
var shippingMethodName = null
var subTotal = null
var shippingCost = null
var tax = null
var total = null
var special = null
var userComment = null
var userCancelComment = null
var storeComment = null
var storeCancelComment = null

func jfields_UpdateOrderHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_UpdateOrderHelper_2(hashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_UpdateOrderHelper()
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.entryId = self.request.getParameter_1(EntryData.getInstance_0().ID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.orderId = self.request.getParameter_1(OrderData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.userName = self.request.getParameter_1(UserData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.storeName = self.request.getParameter_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shipDate = self.request.getParameter_1(OrderHistoryData.SHIPPEDDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.orderDate = self.request.getParameter_1(OrderHistoryData.ORDERDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.transDate = self.request.getParameter_1(OrderHistoryData.TRANSDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cancelDate = self.request.getParameter_1(OrderHistoryData.CANCELDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.status = self.request.getParameter_1(OrderHistoryData.STATUS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paymentMethod = self.request.getParameter_1(PaymentData.METHOD)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.name = self.request.getParameter_1(PaymentData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.type = self.request.getParameter_1(PaymentData.TYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.expiration = self.request.getParameter_1(PaymentData.EXPIRATION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.number = self.request.getParameter_1(PaymentData.NUMBER)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.encryption = self.request.getParameter_1(EntryData.getInstance_0().ENCRYPTION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.billingName = self.request.getParameter_1(BillingAddressData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.billingStreet = self.request.getParameter_1(BillingAddressData.STREET)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.billingCity = self.request.getParameter_1(BillingAddressData.CITY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.billingState = self.request.getParameter_1(BillingAddressData.STATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.billingCode = self.request.getParameter_1(BillingAddressData.CODE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.billingCountry = self.request.getParameter_1(BillingAddressData.COUNTRY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippingName = self.request.getParameter_1(ShippingAddressData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippingStreet = self.request.getParameter_1(ShippingAddressData.STREET)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippingCity = self.request.getParameter_1(ShippingAddressData.CITY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippingState = self.request.getParameter_1(ShippingAddressData.STATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippingCode = self.request.getParameter_1(ShippingAddressData.CODE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippingCountry = self.request.getParameter_1(ShippingAddressData.COUNTRY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippingMethodName = self.request.getParameter_1(ShippingMethodData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.subTotal = self.request.getParameter_1(OrderHistoryData.SUBTOTAL)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippingCost = self.request.getParameter_1(OrderHistoryData.SHIPPINGCOST)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.tax = self.request.getParameter_1(OrderHistoryData.TAX)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.total = self.request.getParameter_1(OrderHistoryData.TOTAL)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.special = self.request.getParameter_1(EntryData.getInstance_0().SPECIAL)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.userComment = self.request.getParameter_1(OrderData.CUSTOMERCOMMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.userCancelComment = self.request.getParameter_1(OrderData.CUSTOMERCANCELCOMMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.storeComment = self.request.getParameter_1(OrderData.STORECOMMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.storeCancelComment = self.request.getParameter_1(OrderData.STORECANCELCOMMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    while true:
        var success = "Successful update"
        var orderHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var whereHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(EntryData.getInstance_0().ID, self.entryId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderData.ID, self.orderId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(UserData.USERNAME, self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderHistoryData.SHIPPEDDATE, self.shipDate)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderHistoryData.ORDERDATE, self.orderDate)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderHistoryData.TRANSDATE, self.transDate)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderHistoryData.CANCELDATE, self.cancelDate)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderHistoryData.STATUS, self.status)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(PaymentData.METHOD, self.paymentMethod)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(PaymentData.NAME, self.name)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(PaymentData.TYPE, self.type)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(PaymentData.EXPIRATION, self.expiration)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(BillingAddressData.NAME, self.billingName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(BillingAddressData.STREET, self.billingStreet)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(BillingAddressData.CITY, self.billingCity)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(BillingAddressData.STATE, self.billingState)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(BillingAddressData.CODE, self.billingCode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(BillingAddressData.COUNTRY, self.billingCountry)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(ShippingAddressData.NAME, self.shippingName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(ShippingAddressData.STREET, self.shippingStreet)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(ShippingAddressData.CITY, self.shippingCity)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(ShippingAddressData.STATE, self.shippingState)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(ShippingAddressData.CODE, self.shippingCode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(ShippingAddressData.COUNTRY, self.shippingCountry)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(ShippingMethodData.NAME, self.shippingMethodName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderHistoryData.SUBTOTAL, self.subTotal)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderHistoryData.SHIPPINGCOST, self.shippingCost)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderHistoryData.TAX, self.tax)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderHistoryData.TOTAL, self.total)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(EntryData.getInstance_0().SPECIAL, self.special)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderData.CUSTOMERCOMMENT, self.userComment)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderData.CUSTOMERCANCELCOMMENT, self.userCancelComment)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderData.STORECOMMENT, self.storeComment)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHashMap.put_2(OrderData.STORECANCELCOMMENT, self.storeCancelComment)
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereHashMap.put_2(OrderData.ID, self.orderId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        OrderHistoryEntityFactory.getInstance_0().update_2(whereHashMap, orderHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "update()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to update order table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

