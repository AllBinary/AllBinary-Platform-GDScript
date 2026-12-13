# Generated Code Do Not Modify
# package tags.admin.storefront
class_name StoreFrontTag
extends StoreValidationTransformTag

const jinterfaces_StoreFrontTag = " "
const jclassname_StoreFrontTag = "tags.admin.storefront.StoreFrontTag"

func jfields_StoreFrontTag():
    return self

func jinit_StoreFrontTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_StoreFrontTag()
    pass
    return self

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), self.commonStrings.INSERT) == 0):
                setName_1("Add Validation StoreFront View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.storefront.AddValidationStoreFrontView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                JThrowable.jraise(Exception.new().jinit_Exception_1("View not implemented"))
                break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.EDIT) == 0):
                setName_1("Edit Validation StoreFront View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.storefront.EditValidationStoreFrontView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.UPDATE) == 0):
                setName_1("Update Validation StoreFront View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.storefront.UpdateValidationStoreFrontView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.DELETE) == 0):
                setName_1("Delete Validation StoreFront View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.storefront.DeleteValidationStoreFrontView")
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
            var jreturnN66673 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN66673
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StoreFrontTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StoreFrontTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

