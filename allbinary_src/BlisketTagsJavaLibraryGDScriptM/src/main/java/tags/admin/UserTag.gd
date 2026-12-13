# Generated Code Do Not Modify
# package tags.admin
class_name UserTag
extends StoreValidationTransformTag

const jinterfaces_UserTag = " "
const jclassname_UserTag = "tags.admin.UserTag"
var role = null

func jfields_UserTag():
    return self

func jinit_UserTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_UserTag()
    pass
    return self

func setRole_1(value):
    self.role = value
    getPropertiesHashMap_0().put_2(UserRoleData.NAME, self.role)
    if JThrowable.any_pending and JThrowable.pending != null: return

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.NEW) == 0):
                setName_1("New User View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.user.NewUserView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif ((J.d_compareTo_1(getCommand_0(), self.commonStrings.INSERT) == 0) or (J.d_compareTo_1(getCommand_0(), SqlStrings.getInstance_0().INSERT_INTO) == 0)):
                setName_1("Add Validation User View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.user.AddValidationUserView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                setName_1("Validation User View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.user.ViewValidationUserView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.EDIT) == 0):
                setName_1("Validation User View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.user.EditValidationUserView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif ((J.d_compareTo_1(getCommand_0(), self.commonStrings.UPDATE) == 0) or (J.d_compareTo_1(getCommand_0(), SqlStrings.getInstance_0().UPDATE) == 0)):
                setName_1("Update Validation User View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.user.UpdateValidationUserView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.DELETE) == 0):
                setName_1("Delete Validation User View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.user.DeleteValidationUserView")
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
            var jreturnN67097 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN67097
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(UserTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

