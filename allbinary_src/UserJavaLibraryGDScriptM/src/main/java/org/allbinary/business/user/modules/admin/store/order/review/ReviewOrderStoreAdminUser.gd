# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.order.review
class_name ReviewOrderStoreAdminUser
extends User

const jinterfaces_ReviewOrderStoreAdminUser = " "
const jclassname_ReviewOrderStoreAdminUser = "org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUser"

func jfields_ReviewOrderStoreAdminUser():
    return self

func jinit_ReviewOrderStoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_ReviewOrderStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ReviewOrderStoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_ReviewOrderStoreAdminUser()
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

