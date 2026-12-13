# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
class_name PaymentGatewayMapping
extends JObject

const jinterfaces_PaymentGatewayMapping = " TableMappingInterface "
const jclassname_PaymentGatewayMapping = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayMapping"
var paymentGatewayInterface = null

func jfields_PaymentGatewayMapping():
    return self

func jinit_PaymentGatewayMapping_1(paymentGatewayInterface):
    super.jinit_JObject_0()
    self.jfields_PaymentGatewayMapping()
    self.paymentGatewayInterface = paymentGatewayInterface
    return self

func toHashMap_0():
    return self.paymentGatewayInterface.toHashMap_1(false)

func toVector_0():
    return self.paymentGatewayInterface.toVector_1(false)

func getKey_0():
    return self.paymentGatewayInterface.getKey_0()

