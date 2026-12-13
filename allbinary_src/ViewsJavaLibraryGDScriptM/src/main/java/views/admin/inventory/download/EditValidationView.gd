# Generated Code Do Not Modify
# package views.admin.inventory.download
class_name EditValidationView
extends DownloadableInventoryItemView

const jinterfaces_EditValidationView = " ValidationComponentInterface "
const jclassname_EditValidationView = "views.admin.inventory.download.EditValidationView"
var downloadItemId = null

func jfields_EditValidationView():
    return self

func jinit_EditValidationView_1(transformInfoInterface):
    super.jinit_DownloadableInventoryItemView_2(transformInfoInterface, StringUtil.getInstance_0().EMPTY_STRING)
    self.jfields_EditValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    var hashMap = RequestParams.new().jinit_RequestParams_1(self.request).toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (hashMap == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("No Request Params Found"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.id = hashMap.get_1(self.basicItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.downloadItemId = hashMap.get_1(DownloadItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isValid_0():
    if ((self.id == null) or (not StringValidationUtil.getInstance_0().isNumber_1(self.id))):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.itemInterface = InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(self.id)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.itemInterface == null):
        return false
    var downloadable = Integer.parseInt_1(self.itemInterface.getDownloads_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (downloadable != 0):
        var downloadItemsEntity = DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var vector = downloadItemsEntity.getForItem_2(self.id, self.downloadItemId)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (vector.size_0() != 1):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.downloadableItem = vector.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((self.id == null) or (not StringValidationUtil.getInstance_0().isNumber_1(self.id))):
        stringBuffer.append_1("Id is not valid.<br />")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(self.id) == null):
        stringBuffer.append_1("Item does not exist.<br />")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var downloadable = Integer.parseInt_1(self.itemInterface.getDownloads_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (downloadable != 0):
        if (self.downloadableItem == null):
            stringBuffer.append_1("DownloadableItem does not exist for item.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        stringBuffer.append_1("Item should not have DownloadableItem.<br />")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

