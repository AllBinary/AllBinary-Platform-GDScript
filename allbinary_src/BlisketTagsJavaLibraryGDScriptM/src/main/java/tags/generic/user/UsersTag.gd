# Generated Code Do Not Modify
# package tags.generic.user
class_name UsersTag
extends StoreValidationTransformTag

const jinterfaces_UsersTag = " "
const jclassname_UsersTag = "tags.generic.user.UsersTag"
var role = null

func jfields_UsersTag():
    return self

func jinit_UsersTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_UsersTag()
    pass
    return self

func setRole_1(value):
    self.role = value

func doStartTag_0():
    while true:
        setName_1("Generic Users View")
        if JThrowable.any_pending and JThrowable.pending != null: break
        setObjectFile_1("views.generic.user.UsersValidationView")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getCommand_0() != null):
            getPropertiesHashMap_0().put_2(UserRoleData.NAME, self.role)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                pass
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN66094 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN66094
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(UsersTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

