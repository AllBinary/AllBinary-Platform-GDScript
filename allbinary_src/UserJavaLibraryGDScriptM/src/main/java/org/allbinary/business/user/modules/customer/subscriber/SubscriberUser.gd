# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.subscriber
class_name SubscriberUser
extends User

const jinterfaces_SubscriberUser = " "
const jclassname_SubscriberUser = "org.allbinary.business.user.modules.customer.subscriber.SubscriberUser"
var subscription = null

func jfields_SubscriberUser():
    return self

func jinit_SubscriberUser_0():
    super.jinit_User_0()
    self.jfields_SubscriberUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.subscription = Subscription.new().jinit_Subscription_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_SubscriberUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_SubscriberUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.subscription = Subscription.new().jinit_Subscription_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func validateSession_1(weblisketSession):
    super.validateSession_1(weblisketSession)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateSession_1(weblisketSession)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSession_1(weblisketSession):
    weblisketSession.setStoreName_1(getPermissions_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func isSessionValid_0():
    return self.subscription.isSubscribed_0()

