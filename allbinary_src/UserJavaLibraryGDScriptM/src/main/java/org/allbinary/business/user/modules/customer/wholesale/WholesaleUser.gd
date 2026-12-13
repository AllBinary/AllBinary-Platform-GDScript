# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.wholesale
class_name WholesaleUser
extends User

const jinterfaces_WholesaleUser = " "
const jclassname_WholesaleUser = "org.allbinary.business.user.modules.customer.wholesale.WholesaleUser"

func jfields_WholesaleUser():
    return self

func jinit_WholesaleUser_0():
    super.jinit_User_0()
    self.jfields_WholesaleUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_WholesaleUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_WholesaleUser()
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

