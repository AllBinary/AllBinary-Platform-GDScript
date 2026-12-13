# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
class_name PaymentType
extends JObject

const jinterfaces_PaymentType = " "
const jclassname_PaymentType = "org.allbinary.business.user.commerce.money.payment.types.PaymentType"
var basicPaymentType = null
var paymentTransactionInterfaceFactoryInterface = null
var paymentProcessorInterfaceFactoryInterface = null

func jfields_PaymentType():
    return self

func jinit_PaymentType_1(basicPaymentType):
    super.jinit_JObject_0()
    self.jfields_PaymentType()
    self.basicPaymentType = basicPaymentType
    self.paymentTransactionInterfaceFactoryInterface = null
    self.paymentProcessorInterfaceFactoryInterface = null
    PaymentTypeUtil.getInstance_0().add_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_PaymentType_3(basicPaymentType, paymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface):
    super.jinit_JObject_0()
    self.jfields_PaymentType()
    self.basicPaymentType = basicPaymentType
    self.paymentTransactionInterfaceFactoryInterface = paymentTransactionInterfaceFactoryInterface
    self.paymentProcessorInterfaceFactoryInterface = paymentProcessorInterfaceFactoryInterface
    PaymentTypeUtil.getInstance_0().add_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getPaymentTransactionInterfaceFactoryInterface_0():
    if (self.paymentTransactionInterfaceFactoryInterface == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("PaymentTransactionInterfaceFactoryInterface is Null"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.paymentTransactionInterfaceFactoryInterface

func getPaymentProcessorInterfaceFactoryInterface_0():
    if (self.paymentProcessorInterfaceFactoryInterface == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("PaymentProcessorInterfaceFactoryInterface is Null"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.paymentProcessorInterfaceFactoryInterface

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.addAllList_1(getBasicPaymentType_0().toVector_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.paymentTransactionInterfaceFactoryInterface != null):
        vector.add_1(J.d_getClass_0(self.paymentTransactionInterfaceFactoryInterface).getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.paymentProcessorInterfaceFactoryInterface != null):
        vector.add_1(J.d_getClass_0(self.paymentProcessorInterfaceFactoryInterface).getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.putAll_1(getBasicPaymentType_0().toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.paymentTransactionInterfaceFactoryInterface != null):
        hashMap.put_2(J.d_toString_0(PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE), J.d_getClass_0(self.paymentTransactionInterfaceFactoryInterface).getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.paymentProcessorInterfaceFactoryInterface != null):
        hashMap.put_2(J.d_toString_0(PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE), J.d_getClass_0(self.paymentProcessorInterfaceFactoryInterface).getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func getBasicPaymentType_0():
    return self.basicPaymentType

