# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request.session
class_name BasicWeblisketSession
extends JObject

const jinterfaces_BasicWeblisketSession = " "
const jclassname_BasicWeblisketSession = "org.allbinary.logic.communication.http.request.session.BasicWeblisketSession"
var session = null
var pageContext = null

func jfields_BasicWeblisketSession():
    return self

func jinit_BasicWeblisketSession_1(pageContext):
    super.jinit_JObject_0()
    self.jfields_BasicWeblisketSession()
    self.pageContext = pageContext
    var request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.session = request.getSession_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setRole_1(aRole):
    self.session.setAttribute_2(J.d_toString_0(BasicUserRoleData.NAME), aRole)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getRole_0():
    return self.session.getAttribute_1(J.d_toString_0(BasicUserRoleData.NAME))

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

func setAuthenticated_1(value):
    self.session.setAttribute_2(WeblisketSessionData.AUTHENTICATED, BooleanFactory.getInstance_0().FALSE_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func clear_0():
    self.session.removeAttribute_1(WeblisketSessionData.AUTHENTICATED)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.session.removeAttribute_1(WeblisketSessionData.TIMEOUT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.session.removeAttribute_1(J.d_toString_0(BasicUserRoleData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.session.removeAttribute_1(UserData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCreationTime_0():
    return self.session.getCreationTime_0()

func getLastAccessedTime_0():
    var lastAccessedTime = self.session.getLastAccessedTime_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return lastAccessedTime

