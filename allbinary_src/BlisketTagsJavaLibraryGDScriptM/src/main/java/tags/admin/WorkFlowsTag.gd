# Generated Code Do Not Modify
# package tags.admin
class_name WorkFlowsTag
extends StoreValidationTransformTag

const jinterfaces_WorkFlowsTag = " "
const jclassname_WorkFlowsTag = "tags.admin.WorkFlowsTag"

func jfields_WorkFlowsTag():
    return self

func jinit_WorkFlowsTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_WorkFlowsTag()
    pass
    return self

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.NEW) == 0):
                setName_1("New WorkFlow View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.workflow.NewView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.INSERT) == 0):
                setName_1("Add Validation WorkFlow View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.workflow.AddValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                setName_1("Validation WorkFlow View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.workflow.WorkflowsValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.EDIT) == 0):
                setName_1("Validation WorkFlow View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.workflow.EditValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.UPDATE) == 0):
                setName_1("Update Validation WorkFlow View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.workflow.UpdateValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.DELETE) == 0):
                setName_1("Delete Validation WorkFlow View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.workflow.DeleteValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.BACKUP) == 0):
                JThrowable.jraise(Exception.new().jinit_Exception_1("View not implemented"))
                break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.RESTORE) == 0):
                JThrowable.jraise(Exception.new().jinit_Exception_1("View not implemented"))
                break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.DROP) == 0):
                JThrowable.jraise(Exception.new().jinit_Exception_1("View not implemented"))
                break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.CREATE) == 0):
                JThrowable.jraise(Exception.new().jinit_Exception_1("View not implemented"))
                break
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN66751 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN66751
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(WorkFlowsTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

