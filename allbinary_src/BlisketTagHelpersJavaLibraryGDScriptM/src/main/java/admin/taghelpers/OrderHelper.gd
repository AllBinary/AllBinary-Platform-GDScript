# Generated Code Do Not Modify
# package admin.taghelpers
class_name OrderHelper
extends TagHelper

const jinterfaces_OrderHelper = " "
const jclassname_OrderHelper = "admin.taghelpers.OrderHelper"
var logUtil = null
var weblisketSession = null
var storeFrontInterface = null
var propertiesHashMap = null
var pageContext = null
var request = null

func jfields_OrderHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_OrderHelper_2(propertiesHashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_OrderHelper()
    self.propertiesHashMap = propertiesHashMap
    self.pageContext = pageContext
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var storeName = propertiesHashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (not StringValidationUtil.getInstance_0().isEmpty_1(storeName)):
        self.storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(self.propertiesHashMap, self.pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setPaymentGateway_0():
    while true:
        var paymentGatewayBoolean = false
        var orderInterface = self.weblisketSession.getOrder_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var requestPaymentGateway = self.request.getParameter_1(J.d_toString_0(PaymentGatewayData.NAME))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not StringValidationUtil.getInstance_0().isEmpty_1(requestPaymentGateway)):
            self.weblisketSession.setPaymentMethod_1(requestPaymentGateway)
            if JThrowable.any_pending and JThrowable.pending != null: break
            orderInterface.setPaymentMethod_1(requestPaymentGateway)
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayBoolean = true
        if JThrowable.any_pending and JThrowable.pending != null: break
        var paymentGatewayEntityInterface = PaymentGatewayEntityFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var paymentTypeVector = paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1(self.weblisketSession.getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (paymentTypeVector.size_0() == 1):
            var paymentType = paymentTypeVector.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var paymentGatewayInterface = paymentGatewayEntityInterface.getPaymentGatewayInterface_2(self.weblisketSession.getStoreName_0(), paymentType)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var paymentGateway = paymentGatewayInterface.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.weblisketSession.setPaymentMethod_1(paymentGateway)
            if JThrowable.any_pending and JThrowable.pending != null: break
            orderInterface.setPaymentMethod_1(paymentGateway)
            if JThrowable.any_pending and JThrowable.pending != null: break
            paymentGatewayBoolean = true
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Successfully set PaymentGateway Order: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(orderInterface.getId_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" to: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(orderInterface.getPaymentMethod_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "setPaymentGateway()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return paymentGatewayBoolean
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Failed to set PaymentGateway for Order: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            while true:
                var orderInterface = self.weblisketSession.getOrder_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (orderInterface != null):
                    stringBuffer.append_1(orderInterface.getId_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" to: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(orderInterface.getPaymentMethod_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                break
            if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var ex = JThrowable.take()
                stringBuffer.append_1(" Exception Getting")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(J.d_toString_0(stringBuffer), self, "setPaymentGateway()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func process_0():
    while true:
        var order = self.weblisketSession.getOrder_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        order.setStoreName_1(self.storeFrontInterface.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = OrderProcessorUtil.getInstance_0().process_2(self.weblisketSession.getUserName_0(), order)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3((J.jstrs("Successfully Processed Order: ") + J.jstrs(result)), self, "processOrder()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("Failed to Process Order: ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        while true:
            stringBuffer.append_1(self.weblisketSession.getOrder_0().getId_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var ex = JThrowable.take()
            stringBuffer.append_1(" Exception Getting Id")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var error = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

