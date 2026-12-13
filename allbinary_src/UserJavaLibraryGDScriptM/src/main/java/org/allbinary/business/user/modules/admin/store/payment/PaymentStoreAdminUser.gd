# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.payment
class_name PaymentStoreAdminUser
extends User

const jinterfaces_PaymentStoreAdminUser = " "
const jclassname_PaymentStoreAdminUser = "org.allbinary.business.user.modules.admin.store.payment.PaymentStoreAdminUser"

func jfields_PaymentStoreAdminUser():
    return self

func jinit_PaymentStoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_PaymentStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_PaymentStoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_PaymentStoreAdminUser()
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

