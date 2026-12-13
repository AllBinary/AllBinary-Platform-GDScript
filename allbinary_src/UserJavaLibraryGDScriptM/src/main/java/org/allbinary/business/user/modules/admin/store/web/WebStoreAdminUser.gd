# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web
class_name WebStoreAdminUser
extends User

const jinterfaces_WebStoreAdminUser = " "
const jclassname_WebStoreAdminUser = "org.allbinary.business.user.modules.admin.store.web.WebStoreAdminUser"

func jfields_WebStoreAdminUser():
    return self

func jinit_WebStoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_WebStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_WebStoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_WebStoreAdminUser()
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

