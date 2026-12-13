# Generated Code Do Not Modify
# package admin.tags
class_name UserTag
extends TableTag

const jinterfaces_UserTag = " "
const jclassname_UserTag = "admin.tags.UserTag"
var role = null
var enable = null

func jfields_UserTag():
    return self

func jinit_UserTag_0():
    super.jinit_TableTag_0()
    self.jfields_UserTag()
    setTagHelperFactory_1(UserHelperFactory.new().jinit_UserHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(UserHelperFactory.new().jinit_UserHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setRole_1(value):
    self.role = value
    getPropertiesHashMap_0().put_2(UserRoleData.NAME, self.role)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setEnable_1(value):
    self.enable = value
    getPropertiesHashMap_0().put_2(EntryData.getInstance_0().ENABLE, self.enable)
    if JThrowable.any_pending and JThrowable.pending != null: return

func doStartTag_0():
    while true:
        if isEnabled_0():
            var jreturnN66175 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN66175
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(UserTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(UserTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

