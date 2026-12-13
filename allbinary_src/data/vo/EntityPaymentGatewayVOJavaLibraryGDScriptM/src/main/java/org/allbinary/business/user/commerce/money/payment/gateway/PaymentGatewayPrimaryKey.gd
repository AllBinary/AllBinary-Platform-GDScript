# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
class_name PaymentGatewayPrimaryKey
extends JObject

const jinterfaces_PaymentGatewayPrimaryKey = " Serializable "
const jclassname_PaymentGatewayPrimaryKey = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey"
var storeName = null
var name = null

func jfields_PaymentGatewayPrimaryKey():
    return self

func jinit_PaymentGatewayPrimaryKey_2(storeName, gatewayName):
    super.jinit_JObject_0()
    self.jfields_PaymentGatewayPrimaryKey()
    setStoreName_1(storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setName_1(gatewayName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getStoreName_0():
    return self.storeName

func setStoreName_1(storeName):
    self.storeName = storeName

func getName_0():
    return self.name

func setName_1(name):
    self.name = name

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.jclassof("PaymentGatewayPrimaryKey").getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.jclassof("StoreFront").getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" =")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.jclassof("PaymentGateway").getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("=")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

