# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.store.web.workflow.editor
class_name WorkflowEditorWebStoreAdminUser
extends User

const jinterfaces_WorkflowEditorWebStoreAdminUser = " "
const jclassname_WorkflowEditorWebStoreAdminUser = "org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUser"

func jfields_WorkflowEditorWebStoreAdminUser():
    return self

func jinit_WorkflowEditorWebStoreAdminUser_0():
    super.jinit_User_0()
    self.jfields_WorkflowEditorWebStoreAdminUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_WorkflowEditorWebStoreAdminUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_WorkflowEditorWebStoreAdminUser()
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

