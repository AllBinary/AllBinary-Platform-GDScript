# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web.wizard
class_name WizardWebStoreAdminUser
extends User

const jinterfaces_WizardWebStoreAdminUser = " "
const jclassname_WizardWebStoreAdminUser = "org.allbinary.business.user.modules.admin.store.web.wizard.WizardWebStoreAdminUser"

func jfields_WizardWebStoreAdminUser():
    return self

func jinit_WizardWebStoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_WizardWebStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_WizardWebStoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_WizardWebStoreAdminUser()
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

