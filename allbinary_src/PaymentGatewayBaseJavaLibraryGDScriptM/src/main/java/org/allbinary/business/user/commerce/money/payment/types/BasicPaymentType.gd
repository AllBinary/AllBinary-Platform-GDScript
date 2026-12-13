# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
class_name BasicPaymentType
extends JObject

const jinterfaces_BasicPaymentType = " "
const jclassname_BasicPaymentType = "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType"
var name = null
var value = null
var paymentGatewayInterfaceFactoryInterface = null
var paymentGatewayDomNodeFactoryInterface = null

func jfields_BasicPaymentType():
    return self

func jinit_BasicPaymentType_1(paymentMethod):
    super.jinit_JObject_0()
    self.jfields_BasicPaymentType()
    init_1(paymentMethod)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_BasicPaymentType_3(paymentMethod, paymentGatewayInterfaceFactoryInterface, paymentGatewayDomNodeFactoryInterface):
    super.jinit_JObject_0()
    self.jfields_BasicPaymentType()
    init_1(paymentMethod)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.paymentGatewayInterfaceFactoryInterface = paymentGatewayInterfaceFactoryInterface
    self.paymentGatewayDomNodeFactoryInterface = paymentGatewayDomNodeFactoryInterface
    return self

func init_1(paymentMethod):
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var UNDERSCORE = "_"
    hashMap.put_2(CommonSeps.getInstance_0().SPACE, UNDERSCORE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    hashMap.put_2(AbPathData.getInstance_0().EXTENSION_SEP, UNDERSCORE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    hashMap.put_2("-", UNDERSCORE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var replace = Replace.new().jinit_Replace_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.name = replace.all_1(paymentMethod)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.value = paymentMethod
    BasicPaymentTypeUtil.getInstance_0().add_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getName_0():
    return self.name

func getValue_0():
    return self.value

func getPaymentGatewayInterfaceFactoryInterface_0():
    if (self.paymentGatewayInterfaceFactoryInterface == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("PaymentGatewayInterfaceFactoryInterface is Null"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.paymentGatewayInterfaceFactoryInterface

func getPaymentGatewayDomNodeFactoryInterface_0():
    if (self.paymentGatewayDomNodeFactoryInterface == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("PaymentGatewayDomNodeFactoryInterface is Null"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.paymentGatewayDomNodeFactoryInterface

func getKey_0():
    return getName_0()

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.value)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(J.d_toString_0(PaymentGatewayData.NAME), self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(J.d_toString_0(PaymentGatewayData.VALUE), self.value)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toString_0():
    return self.name

