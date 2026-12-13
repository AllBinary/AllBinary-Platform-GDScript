# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
class_name PaymentTypeUtil
extends JObject

const jinterfaces_PaymentTypeUtil = " "
const jclassname_PaymentTypeUtil = "org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil"
var logUtil = null
var commonStrings = null
var PAYMENTGATEWAYFILEPATHSTRING = null
var SHIPPINGMETHODSFILENAME = "paymentGatewayTypes.xml"
var defaultName = null
var paymentTypeVector = null
static var instance = null
static func jget_instance():
    jclinit_PaymentTypeUtil()
    return instance
static func jset_instance(value):
    jclinit_PaymentTypeUtil()
    instance = value
    return value

static var jclinitstate_PaymentTypeUtil = false
static func jclinit_PaymentTypeUtil():
    if jclinitstate_PaymentTypeUtil:
        return
    jclinitstate_PaymentTypeUtil = true
    instance = PaymentTypeUtil.new().jinit_PaymentTypeUtil_0()
    jstaticinit0()

func jfields_PaymentTypeUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.paymentTypeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

static func jstaticinit0():
    pass

static func getInstance_0():
    jclinit_PaymentTypeUtil()
    return PaymentTypeUtil.instance

func jinit_PaymentTypeUtil_0():
    jclinit_PaymentTypeUtil()
    super.jinit_JObject_0()
    self.jfields_PaymentTypeUtil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var sep = AbPathData.getInstance_0().SEPARATOR
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(sep)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("generic")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(sep)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("user")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(sep)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("commerce")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(sep)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("money")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(sep)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("payment")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(sep)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("gateway")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(sep)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.PAYMENTGATEWAYFILEPATHSTRING = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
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
            if (J.s_compareTo_1(paymentType.getBasicPaymentType_0().getName_0(), paymentTypeString) == 0):
                return paymentType
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Unknown PaymentType: ") + J.jstrs(paymentTypeString))))
    return J.jnil()

func initDefault_1(storeName):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENT):
        self.logUtil.putF_3((J.jstrs("initDefault Payment: ") + J.jstrs(self.defaultName)), self, "initDefault")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if StringValidationUtil.getInstance_0().isEmpty_1(self.defaultName):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(self.PAYMENTGATEWAYFILEPATHSTRING)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var abPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), self.SHIPPINGMETHODSFILENAME)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var data = CryptFileReader.new().jinit_CryptFileReader_2(TransformInfoObjectConfigData.getInstance_0().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(abPath)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var document = DomDocumentHelper.create_1(data)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var nodeList = document.getElementsByTagName_1(PaymentGatewaysData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if true:
            var index = 0
            while (index < nodeList.getLength_0()):
                var node = nodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var defaultPaymentGatewayNode = DomSearchHelper.getNode_2(EntryData.getInstance_0().DEFAULT, node.getChildNodes_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                var defaultPaymentGatewayNodeValue = DomNodeHelper.getTextNodeValue_1(defaultPaymentGatewayNode)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENT):
                    self.logUtil.putF_3((J.jstrs("DefaultPaymentGatewayNodeValue: ") + J.jstrs(defaultPaymentGatewayNodeValue)), self, "initDefault")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (not StringValidationUtil.getInstance_0().isEmpty_1(defaultPaymentGatewayNodeValue)):
                    self.defaultName = defaultPaymentGatewayNodeValue
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getDefault_1(storeName):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENT):
        self.logUtil.putF_3(self.commonStrings.START, self, "getDefault")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    initDefault_1(storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not StringValidationUtil.getInstance_0().isEmpty_1(self.defaultName)):
        return get_1(self.defaultName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Default: ") + J.jstrs(self.defaultName))))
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

