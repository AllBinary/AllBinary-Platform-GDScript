# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction
class_name PaymentTransactionInterfaceRequestFactory
extends JObject

const jinterfaces_PaymentTransactionInterfaceRequestFactory = " "
const jclassname_PaymentTransactionInterfaceRequestFactory = "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory"
var logUtil = null
var commonStrings = null
static var instance = null
static func jget_instance():
    jclinit_PaymentTransactionInterfaceRequestFactory()
    return instance
static func jset_instance(value):
    jclinit_PaymentTransactionInterfaceRequestFactory()
    instance = value
    return value

static var jclinitstate_PaymentTransactionInterfaceRequestFactory = false
static func jclinit_PaymentTransactionInterfaceRequestFactory():
    if jclinitstate_PaymentTransactionInterfaceRequestFactory:
        return
    jclinitstate_PaymentTransactionInterfaceRequestFactory = true
    instance = PaymentTransactionInterfaceRequestFactory.new().jinit_PaymentTransactionInterfaceRequestFactory_0()

func jfields_PaymentTransactionInterfaceRequestFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

static func getInstance_0():
    jclinit_PaymentTransactionInterfaceRequestFactory()
    return PaymentTransactionInterfaceRequestFactory.instance

func jinit_PaymentTransactionInterfaceRequestFactory_0():
    jclinit_PaymentTransactionInterfaceRequestFactory()
    super.jinit_JObject_0()
    self.jfields_PaymentTransactionInterfaceRequestFactory()
    pass
    return self

func getInstance_1(transformInfoInterface):
    while true:
        var httpTransformInfoInterface = transformInfoInterface
        var pageContext = httpTransformInfoInterface.getPageContext_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var httpServletRequest = pageContext.getRequest_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var command = httpServletRequest.getParameter_1(GLOBALS2.ADMINCOMMAND)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((command != null) and (J.s_compareTo_1(command, GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) == 0)):
            var jreturnN69770 = generateFromTestData_1(transformInfoInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN69770
        else:
            var propertiesHashMap = httpTransformInfoInterface.getPropertiesHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(propertiesHashMap, pageContext)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var storeFrontInterface = StoreFrontFactory.getInstance_1(weblisketSession.getStoreName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var order = weblisketSession.getOrder_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var orderId = order.getId_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var orderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var orderReview = orderHistoryEntityInterface.getOrder_1(orderId)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var orderPaymentInfo = orderReview.getPaymentInfo_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            orderPaymentInfo.setTransactionType_1(J.d_toString_0(TransactionTypeFactory.getInstance_0().SALE))
            if JThrowable.any_pending and JThrowable.pending != null: break
            orderPaymentInfo.setTenderType_1(J.d_toString_0(TenderTypeFactory.getInstance_0().CREDITCARD))
            if JThrowable.any_pending and JThrowable.pending != null: break
            orderReview.setPaymentInfo_1(orderPaymentInfo)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENT):
                self.logUtil.putF_3(orderReview.getId_0(), self, "getPaymentTransactionInterface()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var paymentTransactionInterface = PaymentTransactionInterfaceFactory.getInstance_0().getInstance_1(orderReview)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return paymentTransactionInterface
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENTERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getPaymentTransactionInterface()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func generateFromTestData_1(transformInfoInterface):
    while true:
        var httpTransformInfoInterface = transformInfoInterface
        var propertiesHashMap = httpTransformInfoInterface.getPropertiesHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var pageContext = httpTransformInfoInterface.getPageContext_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(propertiesHashMap, pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontInterface = StoreFrontFactory.getInstance_1(weblisketSession.getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var httpServletRequest = pageContext.getRequest_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var gatewayName = weblisketSession.getPaymentMethod_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if StringValidationUtil.getInstance_0().isEmpty_1(gatewayName):
            gatewayName = httpServletRequest.getParameter_1(J.d_toString_0(PaymentGatewayData.NAME))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transactionType = httpServletRequest.getParameter_1(PaymentData.TRANSACTIONTYPE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var tenderType = httpServletRequest.getParameter_1(PaymentData.TENDERTYPE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var payment = Payment.new().jinit_Payment_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        payment.setTransactionType_1(transactionType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        payment.setTenderType_1(tenderType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var orderReview = OrderHistory.new().jinit_OrderHistory_1(Basket.new().jinit_Basket_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderReview.setStoreName_1(storeFrontInterface.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderReview.setPaymentMethod_1(gatewayName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderReview.setUserName_1("testing")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var orderId = httpServletRequest.getParameter_1("orderNumber")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((orderId == null) or (J.s_compareTo_1(orderId, StringUtil.getInstance_0().EMPTY_STRING) == 0)):
            orderId = OrderIdGenerator.new().jinit_OrderIdGenerator_0().getNext_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            orderReview.setId_1(orderId)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var account = httpServletRequest.getParameter_1("account")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var expirationDate = httpServletRequest.getParameter_1("expirationDate")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var checkNumber = httpServletRequest.getParameter_1("checkNumber")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var driversLicense = httpServletRequest.getParameter_1("driversLicense")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var magneticInkCheckReader = httpServletRequest.getParameter_1("magneticInkCheckReader")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var aba = httpServletRequest.getParameter_1("aba")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var accountType = httpServletRequest.getParameter_1("accountType")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var name = httpServletRequest.getParameter_1("name")
            if JThrowable.any_pending and JThrowable.pending != null: break
            payment.setName_1(name)
            if JThrowable.any_pending and JThrowable.pending != null: break
            payment.setNumber_1(account)
            if JThrowable.any_pending and JThrowable.pending != null: break
            payment.setExpiration_1(expirationDate)
            if JThrowable.any_pending and JThrowable.pending != null: break
            payment.setCheckNumber_1(checkNumber)
            if JThrowable.any_pending and JThrowable.pending != null: break
            payment.setDriversLicense_1(driversLicense)
            if JThrowable.any_pending and JThrowable.pending != null: break
            payment.setMagneticInkCheckReader_1(magneticInkCheckReader)
            if JThrowable.any_pending and JThrowable.pending != null: break
            payment.setAba_1(aba)
            if JThrowable.any_pending and JThrowable.pending != null: break
            payment.setAccountType_1(accountType)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var street = httpServletRequest.getParameter_1("street")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var city = httpServletRequest.getParameter_1("city")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var state = httpServletRequest.getParameter_1("state")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var zip = httpServletRequest.getParameter_1("zip")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var streetAddress = StreetAddress.new().jinit_StreetAddress_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            streetAddress.setName_1(name)
            if JThrowable.any_pending and JThrowable.pending != null: break
            streetAddress.setStreet_1(street)
            if JThrowable.any_pending and JThrowable.pending != null: break
            streetAddress.setCity_1(city)
            if JThrowable.any_pending and JThrowable.pending != null: break
            streetAddress.setState_1(state)
            if JThrowable.any_pending and JThrowable.pending != null: break
            streetAddress.setCode_1(zip)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var email = httpServletRequest.getParameter_1("email")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var amount = httpServletRequest.getParameter_1("amount")
            if JThrowable.any_pending and JThrowable.pending != null: break
            orderReview.setTotal_1(Money.new().jinit_Money_1(amount))
            if JThrowable.any_pending and JThrowable.pending != null: break
            orderReview.setBillingAddress_1(streetAddress)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            orderReview.setId_1(orderId)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderReview.setPaymentInfo_1(payment)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var paymentTransactionInterface = PaymentTransactionInterfaceFactory.getInstance_0().getInstance_1(orderReview)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return paymentTransactionInterface
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENTERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "generatePaymentTransactionInterfaceFromTestData()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

