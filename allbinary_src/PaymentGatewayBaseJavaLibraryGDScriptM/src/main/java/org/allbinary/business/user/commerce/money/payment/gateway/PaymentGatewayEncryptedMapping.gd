# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
class_name PaymentGatewayEncryptedMapping
extends JObject

const jinterfaces_PaymentGatewayEncryptedMapping = " TableMappingInterface "
const jclassname_PaymentGatewayEncryptedMapping = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping"
var paymentGatewayInterface = null

func jfields_PaymentGatewayEncryptedMapping():
    return self

func jinit_PaymentGatewayEncryptedMapping_1(paymentGatewayInterface):
    super.jinit_JObject_0()
    self.jfields_PaymentGatewayEncryptedMapping()
    self.paymentGatewayInterface = paymentGatewayInterface
    return self

func toHashMap_0():
    return self.paymentGatewayInterface.toHashMap_1(true)

func toVector_0():
    return self.paymentGatewayInterface.toVector_1(true)

func getKey_0():
    return self.paymentGatewayInterface.getKey_0()

