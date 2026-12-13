# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin
class_name AdminUser
extends User

const jinterfaces_AdminUser = " "
const jclassname_AdminUser = "org.allbinary.business.user.modules.admin.AdminUser"

func jfields_AdminUser():
    return self

func jinit_AdminUser_0():
    super.jinit_User_0()
    self.jfields_AdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_AdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_AdminUser()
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

