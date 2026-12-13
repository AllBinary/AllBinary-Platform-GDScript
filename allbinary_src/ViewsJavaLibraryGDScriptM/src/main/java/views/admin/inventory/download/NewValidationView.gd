# Generated Code Do Not Modify
# package views.admin.inventory.download
class_name NewValidationView
extends DownloadableInventoryItemView

const jinterfaces_NewValidationView = " ValidationComponentInterface "
const jclassname_NewValidationView = "views.admin.inventory.download.NewValidationView"

func jfields_NewValidationView():
    return self

func jinit_NewValidationView_1(transformInfoInterface):
    super.jinit_DownloadableInventoryItemView_2(transformInfoInterface, StringUtil.getInstance_0().EMPTY_STRING)
    self.jfields_NewValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.itemInterface = BasicItem.new().jinit_BasicItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.downloadableItem = DownloadableItem.new().jinit_DownloadableItem_1(self.itemInterface.getId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    return "Error Creating New Downloadable Item"

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

