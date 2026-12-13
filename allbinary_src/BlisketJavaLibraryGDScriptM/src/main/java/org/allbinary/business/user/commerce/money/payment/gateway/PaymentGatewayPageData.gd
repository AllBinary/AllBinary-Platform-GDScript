# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
class_name PaymentGatewayPageData
extends JObject

const jinterfaces_PaymentGatewayPageData = " "
const jclassname_PaymentGatewayPageData = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPageData"
var MAKEPAYMENT = null
var CHECKOUT = null
var SHIPPING = null
var SHIPPINGADDRESS = null
var SHIPPINGADDRESSACTION = null
var BILLINGADDRESS = null
var PAYMENT = null
var AUTHORIZE = null
var FINISH = null
static var EXTENSION = ".jsp"
static func jget_EXTENSION():
    jclinit_PaymentGatewayPageData()
    return EXTENSION
static func jset_EXTENSION(value):
    jclinit_PaymentGatewayPageData()
    EXTENSION = value
    return value
static var NAME = null
static func jget_NAME():
    jclinit_PaymentGatewayPageData()
    return NAME
static func jset_NAME(value):
    jclinit_PaymentGatewayPageData()
    NAME = value
    return value
static var FORWARDMAKEPAYMENT = "MakePayment.jsp"
static func jget_FORWARDMAKEPAYMENT():
    jclinit_PaymentGatewayPageData()
    return FORWARDMAKEPAYMENT
static func jset_FORWARDMAKEPAYMENT(value):
    jclinit_PaymentGatewayPageData()
    FORWARDMAKEPAYMENT = value
    return value
static var PAYMENTOPTIONS = null
static func jget_PAYMENTOPTIONS():
    jclinit_PaymentGatewayPageData()
    return PAYMENTOPTIONS
static func jset_PAYMENTOPTIONS(value):
    jclinit_PaymentGatewayPageData()
    PAYMENTOPTIONS = value
    return value
static var STARTCHECKOUT = null
static func jget_STARTCHECKOUT():
    jclinit_PaymentGatewayPageData()
    return STARTCHECKOUT
static func jset_STARTCHECKOUT(value):
    jclinit_PaymentGatewayPageData()
    STARTCHECKOUT = value
    return value

static var jclinitstate_PaymentGatewayPageData = false
static func jclinit_PaymentGatewayPageData():
    if jclinitstate_PaymentGatewayPageData:
        return
    jclinitstate_PaymentGatewayPageData = true
    NAME = StringUtil.getInstance_0().EMPTY_STRING
    PAYMENTOPTIONS = (J.jstrs("PaymentOptions") + J.jstr(PaymentGatewayPageData.EXTENSION))
    STARTCHECKOUT = (J.jstrs("StartCheckout") + J.jstr(PaymentGatewayPageData.EXTENSION))

func jfields_PaymentGatewayPageData():
    return self

func jinit_PaymentGatewayPageData_2(location, paymentMethod):
    jclinit_PaymentGatewayPageData()
    super.jinit_JObject_0()
    self.jfields_PaymentGatewayPageData()
    var paymentMethodString = (J.jstr(PaymentGatewayPageData.NAME) + J.jstrs(paymentMethod))
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(location)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("MakePayment")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(PaymentGatewayPageData.EXTENSION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.MAKEPAYMENT = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(paymentMethodString)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("Checkout")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(PaymentGatewayPageData.EXTENSION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.CHECKOUT = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(paymentMethodString)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("Shipping")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(PaymentGatewayPageData.EXTENSION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SHIPPING = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(paymentMethodString)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("ShippingAddress")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(PaymentGatewayPageData.EXTENSION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SHIPPINGADDRESS = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(paymentMethodString)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("ShippingAddressAction")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(PaymentGatewayPageData.EXTENSION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SHIPPINGADDRESSACTION = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(paymentMethodString)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("BillingAddress")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(PaymentGatewayPageData.EXTENSION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.BILLINGADDRESS = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(paymentMethodString)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("Payment")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(PaymentGatewayPageData.EXTENSION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.PAYMENT = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(paymentMethodString)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("Authorize")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(PaymentGatewayPageData.EXTENSION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.AUTHORIZE = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(paymentMethodString)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("PaymentFinish")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(PaymentGatewayPageData.EXTENSION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.FINISH = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

