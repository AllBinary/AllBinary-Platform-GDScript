# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
class_name BasicPaymentTypeUtil
extends JObject

const jinterfaces_BasicPaymentTypeUtil = " "
const jclassname_BasicPaymentTypeUtil = "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil"
var paymentTypeVector = null
static var instance = null
static func jget_instance():
    jclinit_BasicPaymentTypeUtil()
    return instance
static func jset_instance(value):
    jclinit_BasicPaymentTypeUtil()
    instance = value
    return value

static var jclinitstate_BasicPaymentTypeUtil = false
static func jclinit_BasicPaymentTypeUtil():
    if jclinitstate_BasicPaymentTypeUtil:
        return
    jclinitstate_BasicPaymentTypeUtil = true
    instance = BasicPaymentTypeUtil.new().jinit_BasicPaymentTypeUtil_0()
    jstaticinit0()

func jfields_BasicPaymentTypeUtil():
    self.paymentTypeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

static func jstaticinit0():
    pass

static func getInstance_0():
    jclinit_BasicPaymentTypeUtil()
    return BasicPaymentTypeUtil.instance

func jinit_BasicPaymentTypeUtil_0():
    jclinit_BasicPaymentTypeUtil()
    super.jinit_JObject_0()
    self.jfields_BasicPaymentTypeUtil()
    pass
    return self

func add_1(paymentType):
    self.paymentTypeVector.add_1(paymentType)
    if JThrowable.any_pending and JThrowable.pending != null: return

func get_1(paymentTypeString):
    var size = self.paymentTypeVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var paymentType = self.paymentTypeVector.get_1(i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (J.s_compareTo_1(paymentType.getName_0(), paymentTypeString) == 0):
                return paymentType
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Unknown PaymentType: ") + J.jstrs(paymentTypeString))))
    return J.jnil()

func isContain_1(paymentType):
    return self.paymentTypeVector.contains_1(paymentType)

func difference_1(a_PaymentTypeVector):
    var diff = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.paymentTypeVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var paymentType = self.paymentTypeVector.get_1(i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (not a_PaymentTypeVector.contains_1(paymentType)):
                diff.add_1(paymentType)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return diff

