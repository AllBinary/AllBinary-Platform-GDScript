# Generated Code Do Not Modify
# package tags.admin.customizers
class_name ViewCustomizersTag
extends StoreValidationTransformTag

const jinterfaces_ViewCustomizersTag = " "
const jclassname_ViewCustomizersTag = "tags.admin.customizers.ViewCustomizersTag"

func jfields_ViewCustomizersTag():
    return self

func jinit_ViewCustomizersTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_ViewCustomizersTag()
    pass
    return self

func doStartTag_0():
    while true:
        setName_1("Add Validation Customizers View")
        if JThrowable.any_pending and JThrowable.pending != null: break
        setObjectFile_1("views.admin.customizers.CustomizersValidationView")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN65751 = super.doStartTag_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN65751
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ViewCustomizersTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

