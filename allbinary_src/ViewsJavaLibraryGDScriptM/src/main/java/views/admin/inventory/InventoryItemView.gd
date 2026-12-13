# Generated Code Do Not Modify
# package views.admin.inventory
class_name InventoryItemView
extends HttpStoreComponentView

const jinterfaces_InventoryItemView = " RequestMapInterface "
const jclassname_InventoryItemView = "views.admin.inventory.InventoryItemView"
var logUtil = null
var basicItemData = null
var request = null
var imageFileName = null
var mediaData = null
var itemInterface = null
var downloadableItemVector = null
var requestHashMap = null
static var TYPE_ID = 10
static func jget_TYPE_ID():
    return TYPE_ID
static func jset_TYPE_ID(value):
    TYPE_ID = value
    return value

func jfields_InventoryItemView():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_InventoryItemView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_InventoryItemView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_InventoryItemView_2(transformInfoInterface, empty):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_InventoryItemView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTypeId_0():
    return InventoryItemView.TYPE_ID

func getFormData_0():
    setRequestHashMap_1(MultipartRequestParams.new().jinit_MultipartRequestParams_1(self.request).toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageFileItemObject = getRequestHashMap_0().get_1(self.basicItemData.IMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if HttpFileUploadUtil.getInstance_0().isValid_1(imageFileItemObject):
        var fileItem = imageFileItemObject
        if ((fileItem != null) and (fileItem.getSize_0() > 1)):
            self.imageFileName = HttpRequestUtil.getInstance_0().generateFileName_1(fileItem.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            var pathData = AbPathData.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var pathUtil = PathUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.mediaData = MediaData.get_1(pathData.getExtension_1(self.imageFileName))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.imageFileName = pathUtil.getWithoutExtension_1(self.imageFileName)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1("Uploaded File Data: ")
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1(self.imageFileName)
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1(" Extension: ")
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1(self.mediaData.getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "getFormData()")
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemInterface = BasicItem.new().jinit_BasicItem_1(getRequestHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func addDomNodeInterfaces_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var downloadableItem = null
    var size = self.downloadableItemVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            downloadableItem = self.downloadableItemVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            vector.add_1(DownloadableItemView.new().jinit_DownloadableItemView_1(downloadableItem))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addDomNodeInterface_1(BasicItemView.new().jinit_BasicItemView_2(self.itemInterface, vector))
    if JThrowable.any_pending and JThrowable.pending != null: return

func getItemInterface_0():
    return self.itemInterface

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70442 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70442
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func processImageFiles_0():
    var set = getRequestHashMap_0().keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var fieldNameArray = set.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(fieldNameArray)
    if true:
        var index = 0
        while (index < size):
            var fieldName = fieldNameArray[index]
            if (J.s_compareTo_1(fieldName, self.basicItemData.IMAGE) == 0):
                var storeFrontInterface = StoreFrontFactory.getInstance_1(getWeblisketSession_0().getStoreName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                var inventoryUploadMediaUtil = InventoryUploadMediaUtil.new().jinit_InventoryUploadMediaUtil_2(storeFrontInterface, self.itemInterface)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var fileItem = getRequestHashMap_0().get_1(self.basicItemData.IMAGE)
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.itemInterface = inventoryUploadMediaUtil.saveFiles_3(fileItem.get_0(), self.imageFileName, self.mediaData)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRequestHashMap_1(requestHashMap):
    self.requestHashMap = requestHashMap

func getRequestHashMap_0():
    return self.requestHashMap

