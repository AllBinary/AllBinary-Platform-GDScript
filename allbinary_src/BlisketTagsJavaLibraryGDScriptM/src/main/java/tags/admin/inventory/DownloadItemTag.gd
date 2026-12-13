# Generated Code Do Not Modify
# package tags.admin.inventory
class_name DownloadItemTag
extends StoreValidationTransformTag

const jinterfaces_DownloadItemTag = " "
const jclassname_DownloadItemTag = "tags.admin.inventory.DownloadItemTag"

func jfields_DownloadItemTag():
    return self

func jinit_DownloadItemTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_DownloadItemTag()
    pass
    return self

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.INSERT) == 0):
                setName_1("Add Inventory Item Validation View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.inventory.download.AddFileValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.DELETE) == 0):
                setName_1("Delete Inventory Item Validation View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.inventory.download.DeleteFileValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.EDIT) == 0):
                setName_1("Edit Inventory Item Validation View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.inventory.download.EditValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.NEW) == 0):
                setName_1("New Inventory Item Validation View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.inventory.download.NewValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.UPDATE) == 0):
                setName_1("Update Inventory Item Validation View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.inventory.download.UpdateFileValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN66465 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN66465
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(DownloadItemTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(DownloadItemTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

