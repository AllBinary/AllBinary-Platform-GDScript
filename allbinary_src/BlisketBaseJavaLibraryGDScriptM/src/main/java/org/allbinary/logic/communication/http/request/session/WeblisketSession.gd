# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request.session
class_name WeblisketSession
extends JObject

const jinterfaces_WeblisketSession = " WeblisketSessionInterface "
const jclassname_WeblisketSession = "org.allbinary.logic.communication.http.request.session.WeblisketSession"
var session = null

func jfields_WeblisketSession():
    return self

func jinit_WeblisketSession_2_HashMap_PageContext(hashMap, pageContext):
    self.jinit_WeblisketSession_2_HashMap_HttpServletRequest(hashMap, pageContext.getRequest_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_WeblisketSession_2_HashMap_HttpServletRequest(hashMap, httpServletRequest):
    super.jinit_JObject_0()
    self.jfields_WeblisketSession()
    var propertiesHashMap = hashMap
    var request = httpServletRequest
    self.session = request.getSession_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (getStoreName_0() == null):
        setStoreName_1(propertiesHashMap.get_1(StoreFrontData.getInstance_0().NAME))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getId_0():
    return self.session.getId_0()

func setPassword_1(password):
    self.session.setAttribute_2(UserData.PASSWORD, password)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setUserName_1(userName):
    self.session.setAttribute_2(UserData.USERNAME, userName)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPaymentMethod_1(value):
    self.session.setAttribute_2(J.d_toString_0(PaymentGatewayData.NAME), value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAuthenticated_0():
    self.session.setAttribute_2(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance_0().TRUE_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRole_1(aRole):
    self.session.setAttribute_2(J.d_toString_0(UserRoleData.NAME), aRole)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAttempts_1(value):
    self.session.setAttribute_2(WeblisketSessionData.ATTEMPTS, value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTimeout_1(value):
    self.session.setAttribute_2(WeblisketSessionData.TIMEOUT, value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setStoreName_1(value):
    self.session.setAttribute_2(StoreFrontData.getInstance_0().NAME, value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getWebAppPath_0():
    return self.session.getAttribute_1(GLOBALS2.WEBAPPPATH)

func getUserName_0():
    return self.session.getAttribute_1(UserData.USERNAME)

func getPassword_0():
    return self.session.getAttribute_1(UserData.PASSWORD)

func getPaymentMethod_0():
    return self.session.getAttribute_1(J.d_toString_0(PaymentGatewayData.NAME))

func getAuthentication_0():
    return self.session.getAttribute_1(WeblisketSessionData.AUTHENTICATED)

func getAttempts_0():
    return self.session.getAttribute_1(WeblisketSessionData.ATTEMPTS)

func getTimeout_0():
    return self.session.getAttribute_1(WeblisketSessionData.TIMEOUT)

func getStoreName_0():
    return self.session.getAttribute_1(StoreFrontData.getInstance_0().NAME)

func getRole_0():
    var userRole = self.session.getAttribute_1(J.d_toString_0(UserRoleData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (userRole != null):
        return UserRoleB.getRole_1(userRole.getBasicUserRole_0().getRole_0())
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getOrder_0():
    var storeFrontInterface = StoreFrontFactory.getInstance_1(getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var basketName = storeFrontInterface.getBasketName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not StringValidationUtil.getInstance_0().isEmpty_1(basketName)):
        var orderInterface = self.session.getAttribute_1(basketName)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (orderInterface == null):
            orderInterface = Order.new().jinit_Order_1(Basket.new().jinit_Basket_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.session.setAttribute_2(basketName, orderInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return orderInterface
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Basket Name Not Found"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func setAuthenticated_1(value):
    self.session.setAttribute_2(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance_0().FALSE_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func clear_0():
    self.session.removeAttribute_1(WeblisketSessionData.AUTHENTICATED)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.session.removeAttribute_1(WeblisketSessionData.TIMEOUT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.session.removeAttribute_1(J.d_toString_0(UserRoleData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.session.removeAttribute_1(UserData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCreationTime_0():
    return self.session.getCreationTime_0()

func getLastAccessedTime_0():
    return self.session.getLastAccessedTime_0()

func removeBasket_0():
    var storeFrontInterface = StoreFrontFactory.getInstance_1(getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var basketName = storeFrontInterface.getBasketName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not StringValidationUtil.getInstance_0().isEmpty_1(basketName)):
        self.session.removeAttribute_1(basketName)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

