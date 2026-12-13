# Generated Code Do Not Modify
# package views.admin.inventory.download
class_name DeleteFileValidationView
extends DownloadableInventoryItemView

const jinterfaces_DeleteFileValidationView = " ValidationComponentInterface "
const jclassname_DeleteFileValidationView = "views.admin.inventory.download.DeleteFileValidationView"
var downloadItemId = null

func jfields_DeleteFileValidationView():
    return self

func jinit_DeleteFileValidationView_1(transformInfoInterface):
    super.jinit_DownloadableInventoryItemView_2(transformInfoInterface, StringUtil.getInstance_0().EMPTY_STRING)
    self.jfields_DeleteFileValidationView()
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
    while true:
        if ((self.id == null) or (not StringValidationUtil.getInstance_0().isNumber_1(self.id))):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inventoryEntity = InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.itemInterface = inventoryEntity.getItem_1(self.id)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.itemInterface == null):
            return false
        var downloadItemsEntity = DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var vector = downloadItemsEntity.getForItem_2(self.id, self.downloadItemId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (vector.size_0() != 1):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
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
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.id == null) or (not StringValidationUtil.getInstance_0().isNumber_1(self.id))):
            stringBuffer.append_1("Id is not valid.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(self.id) == null):
            stringBuffer.append_1("Item does not exist.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var downloadItemsEntity = DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var vector = downloadItemsEntity.getForItem_2(self.id, self.downloadItemId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (vector.size_0() == 0):
            stringBuffer.append_1("DownloadItem does not exist.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (vector.size_0() > 1):
            stringBuffer.append_1("To Many DownloadItems exist.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68756 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68756
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return "Unkown Validation Error.<br />"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

