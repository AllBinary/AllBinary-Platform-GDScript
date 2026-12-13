# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order
class_name OrderHistory
extends Order

const jinterfaces_OrderHistory = " OrderHistoryInterface "
const jclassname_OrderHistory = "org.allbinary.business.user.commerce.inventory.order.OrderHistory"
var userName = null
var shippingAddress = null
var billingAddress = null
var payment = null
var shipDate = null
var orderDate = null
var transDate = null
var cancelDate = null
var status = null
var subTotal = null
var shippingCost = null
var taxes = null
var total = null

func jfields_OrderHistory():
    return self

func jinit_OrderHistory_1(basketInterface):
    super.jinit_Order_1(basketInterface)
    self.jfields_OrderHistory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_OrderHistory_2_BasketInterface_OrderHistory(basketInterface, orderHistory):
    super.jinit_Order_6(orderHistory.getStoreName_0(), basketInterface, orderHistory.getId_0(), orderHistory.getShippingMethod_0(), orderHistory.getSpecial_0(), orderHistory.getPaymentMethod_0())
    self.jfields_OrderHistory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userName = orderHistory.getUserName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shippingAddress = orderHistory.getShippingAddress_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.billingAddress = orderHistory.getBillingAddress_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.payment = orderHistory.getPaymentInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shipDate = orderHistory.getShipDate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.orderDate = orderHistory.getOrderDate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transDate = orderHistory.getTransDate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.cancelDate = orderHistory.getCancelDate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.status = orderHistory.getStatus_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.subTotal = orderHistory.getSubTotal_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shippingCost = orderHistory.getShippingCost_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.taxes = orderHistory.getTaxes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.total = orderHistory.getTotal_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    super.setUserComments_1(orderHistory.getUserComments_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    super.setUserCancelComments_1(orderHistory.getUserCancelComments_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    super.setStoreComments_1(orderHistory.getStoreComments_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    super.setStoreCancelComments_1(orderHistory.getStoreCancelComments_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_OrderHistory_2_BasketInterface_HashMap(basketInterface, orderHistoryHashMap):
    super.jinit_Order_6(orderHistoryHashMap.get_1(StoreFrontData.getInstance_0().NAME), basketInterface, orderHistoryHashMap.get_1(OrderData.ID), orderHistoryHashMap.get_1(ShippingMethodData.NAME), orderHistoryHashMap.get_1(EntryData.getInstance_0().SPECIAL), orderHistoryHashMap.get_1(PaymentData.METHOD))
    self.jfields_OrderHistory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shippingAddress = StreetAddress.new().jinit_StreetAddress_6(orderHistoryHashMap.get_1(ShippingAddressData.NAME), orderHistoryHashMap.get_1(ShippingAddressData.STREET), orderHistoryHashMap.get_1(ShippingAddressData.CITY), orderHistoryHashMap.get_1(ShippingAddressData.STATE), orderHistoryHashMap.get_1(ShippingAddressData.CODE), orderHistoryHashMap.get_1(ShippingAddressData.COUNTRY))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.billingAddress = StreetAddress.new().jinit_StreetAddress_6(orderHistoryHashMap.get_1(BillingAddressData.NAME), orderHistoryHashMap.get_1(BillingAddressData.STREET), orderHistoryHashMap.get_1(BillingAddressData.CITY), orderHistoryHashMap.get_1(BillingAddressData.STATE), orderHistoryHashMap.get_1(BillingAddressData.CODE), orderHistoryHashMap.get_1(BillingAddressData.COUNTRY))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.payment = Payment.new().jinit_Payment_1(orderHistoryHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userName = orderHistoryHashMap.get_1(UserData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.orderDate = orderHistoryHashMap.get_1(OrderHistoryData.ORDERDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shipDate = orderHistoryHashMap.get_1(OrderHistoryData.SHIPPEDDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transDate = orderHistoryHashMap.get_1(OrderHistoryData.TRANSDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.cancelDate = orderHistoryHashMap.get_1(OrderHistoryData.CANCELDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.status = orderHistoryHashMap.get_1(OrderHistoryData.STATUS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.subTotal = Money.new().jinit_Money_1(orderHistoryHashMap.get_1(OrderHistoryData.SUBTOTAL))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.total = Money.new().jinit_Money_1(orderHistoryHashMap.get_1(OrderHistoryData.TOTAL))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shippingCost = Money.new().jinit_Money_1(orderHistoryHashMap.get_1(OrderHistoryData.SHIPPINGCOST))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.taxes = Money.new().jinit_Money_1(orderHistoryHashMap.get_1(OrderHistoryData.TAX))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    super.setUserComments_1(orderHistoryHashMap.get_1(OrderData.CUSTOMERCOMMENT))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    super.setUserCancelComments_1(orderHistoryHashMap.get_1(OrderData.CUSTOMERCANCELCOMMENT))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    super.setStoreComments_1(orderHistoryHashMap.get_1(OrderData.STORECOMMENT))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    super.setStoreCancelComments_1(orderHistoryHashMap.get_1(OrderData.STORECANCELCOMMENT))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setUserName_1(value):
    self.userName = value

func setDefaultShippingAddress_1(shippingAddress):
    self.shippingAddress = shippingAddress

func setBillingAddress_1(billingAddress):
    self.billingAddress = billingAddress

func setPaymentInfo_1(payment):
    self.payment = payment

func setShipDate_1(value):
    self.shipDate = value

func setOrderDate_1(value):
    self.orderDate = value

func setTransDate_1(value):
    self.transDate = value

func setCancelDate_1(value):
    self.cancelDate = value

func setStatus_1(value):
    self.status = value

func setSubTotal_1(value):
    self.subTotal = value

func setShippingCost_1(value):
    self.shippingCost = value

func setTaxes_1(value):
    self.taxes = value

func setTotal_1(value):
    self.total = value

func getUserName_0():
    return self.userName

func getShippingAddress_0():
    return self.shippingAddress

func getBillingAddress_0():
    return self.billingAddress

func getPaymentInfo_0():
    return self.payment

func getShipDate_0():
    return self.shipDate

func getOrderDate_0():
    return self.orderDate

func getTransDate_0():
    return self.transDate

func getCancelDate_0():
    return self.cancelDate

func getStatus_0():
    return self.status

func getSubTotal_0():
    return self.subTotal

func getShippingCost_0():
    return self.shippingCost

func getTaxes_0():
    return self.taxes

func getTotal_0():
    return self.total

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(UserData.USERNAME, self.userName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.ORDERDATE, self.orderDate)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.SHIPPEDDATE, self.shipDate)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.TRANSDATE, self.transDate)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.CANCELDATE, self.cancelDate)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.ORDERDATEFORMATTED, J.d_toString_0(Date.new().jinit_Date_1(J.d_longValue_0(self.orderDate))))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.SHIPPEDDATEFORMATTED, J.d_toString_0(Date.new().jinit_Date_1(J.d_longValue_0(self.shipDate))))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.TRANSDATEFORMATTED, J.d_toString_0(Date.new().jinit_Date_1(J.d_longValue_0(self.transDate))))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.CANCELDATEFORMATTED, J.d_toString_0(Date.new().jinit_Date_1(J.d_longValue_0(self.cancelDate))))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.STATUS, self.status)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.SUBTOTAL, J.d_toString_0(self.subTotal))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.TOTAL, J.d_toString_0(self.total))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.SHIPPINGCOST, J.d_toString_0(self.shippingCost))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.TAX, J.d_toString_0(self.taxes))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var hashMap = toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keySet = hashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keyArray = keySet.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(keyArray)
    var node = document.createElement_1(OrderHistoryData.ORDERHISTORY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(super.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var billingAddressNode = document.createElement_1(BillingAddressData.BILLINGADDRESS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    billingAddressNode.appendChild_1(self.billingAddress.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var shippingAddressNode = document.createElement_1(ShippingAddressData.SHIPPINGADDRESS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    shippingAddressNode.appendChild_1(self.shippingAddress.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(billingAddressNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(shippingAddressNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(self.payment.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var name = keyArray[i]
            var value = hashMap.get_1(name)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            value = StringUtil.getInstance_0().getNonNull_1(value)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, name, value))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func getPaymentMethod_0():
    return super.getPaymentMethod_0()

