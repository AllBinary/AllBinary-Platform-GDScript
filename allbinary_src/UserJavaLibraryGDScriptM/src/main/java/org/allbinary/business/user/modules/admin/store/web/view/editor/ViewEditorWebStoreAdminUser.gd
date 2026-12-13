# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web.view.editor
class_name ViewEditorWebStoreAdminUser
extends User

const jinterfaces_ViewEditorWebStoreAdminUser = " "
const jclassname_ViewEditorWebStoreAdminUser = "org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUser"

func jfields_ViewEditorWebStoreAdminUser():
    return self

func jinit_ViewEditorWebStoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_ViewEditorWebStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ViewEditorWebStoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_ViewEditorWebStoreAdminUser()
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

