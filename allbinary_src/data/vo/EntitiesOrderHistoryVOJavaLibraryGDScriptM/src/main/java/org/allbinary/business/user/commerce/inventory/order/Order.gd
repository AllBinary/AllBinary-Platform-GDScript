# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order
class_name Order
extends JObject

const jinterfaces_Order = " OrderInterface Serializable "
const jclassname_Order = "org.allbinary.business.user.commerce.inventory.order.Order"
var basket = null
var paymentMethod = null
var shippingType = null
var storeName = null
var special = null
var id = null
var userComment = null
var userCancelComment = null
var storeComment = null
var storeCancelComment = null

func jfields_Order():
    return self

func jinit_Order_1(basket):
    super.jinit_JObject_0()
    self.jfields_Order()
    self.basket = basket
    self.id = null
    self.shippingType = StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Order_6(storeName, basket, id, shippingType, special, paymentMethod):
    super.jinit_JObject_0()
    self.jfields_Order()
    self.storeName = storeName
    self.basket = basket
    self.id = id
    self.shippingType = shippingType
    self.special = special
    self.paymentMethod = paymentMethod
    return self

func isIdValid_0():
    if ((((getId_0() == null) or (J.s_compareTo_1(getId_0(), StringUtil.getInstance_0().EMPTY_STRING) == 0)) or (J.s_length_0(getId_0()) > OrderHistoryData.MAXIDLEN)) or (not StringValidationUtil.getInstance_0().isNumber_1(getId_0()))):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func isValid_0():
    return true

func getIdValidationInfo_0():
    var EMPTY_STRING = StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((((getId_0() == null) or (J.s_compareTo_1(getId_0(), EMPTY_STRING) == 0)) or (J.s_length_0(getId_0()) > OrderHistoryData.MAXIDLEN)) or (not StringValidationUtil.getInstance_0().isNumber_1(getId_0()))):
        return (J.jstrs((J.jstrs("Please enter a valid order Id < ") + J.jstr(OrderHistoryData.MAXIDLEN))) + J.jstrs(" digits in length.<br>"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return EMPTY_STRING

func setShippingMethod_1(shippingType):
    self.shippingType = shippingType

func setPaymentMethod_1(value):
    self.paymentMethod = value

func setSpecial_1(special):
    self.special = special

func setId_1(value):
    self.id = value

func setStoreName_1(value):
    self.storeName = value

func setUserComments_1(value):
    self.userComment = value

func setUserCancelComments_1(value):
    self.userCancelComment = value

func setStoreComments_1(value):
    self.storeComment = value

func setStoreCancelComments_1(value):
    self.storeCancelComment = value

func getBasket_0():
    return self.basket

func getShippingMethod_0():
    return self.shippingType

func getPaymentMethod_0():
    return self.paymentMethod

func getSpecial_0():
    return self.special

func getId_0():
    return self.id

func getStoreName_0():
    return self.storeName

func getUserComments_0():
    return self.userComment

func getUserCancelComments_0():
    return self.userCancelComment

func getStoreComments_0():
    return self.storeComment

func getStoreCancelComments_0():
    return self.storeCancelComment

func reviewOrder_1(paymentMethod):
    return "Create your own Order.reviewOrder"

func viewOrder_1(paymentMethod):
    return "Create your own Order.viewOrder"

func emailOrder_3(userName, paymentMethod, storeFrontInterface):
    return "Create your own Order.emailOrder"

func toHashMapOrder_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.METHOD, self.paymentMethod)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ShippingMethodData.NAME, self.shippingType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(EntryData.getInstance_0().SPECIAL, self.special)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderData.ID, self.id)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderData.CUSTOMERCOMMENT, self.userComment)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderData.CUSTOMERCANCELCOMMENT, self.userCancelComment)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderData.STORECOMMENT, self.storeComment)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderData.STORECANCELCOMMENT, self.storeCancelComment)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var hashMap = toHashMapOrder_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keySet = hashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keyArray = keySet.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(keyArray)
    var node = document.createElement_1(OrderData.ORDER)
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

