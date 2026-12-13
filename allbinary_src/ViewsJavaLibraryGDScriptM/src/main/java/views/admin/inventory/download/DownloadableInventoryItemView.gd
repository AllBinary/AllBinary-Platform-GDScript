# Generated Code Do Not Modify
# package views.admin.inventory.download
class_name DownloadableInventoryItemView
extends HttpStoreComponentView

const jinterfaces_DownloadableInventoryItemView = " RequestMapInterface "
const jclassname_DownloadableInventoryItemView = "views.admin.inventory.download.DownloadableInventoryItemView"
var logUtil = null
var basicItemData = null
var request = null
var id = null
var itemInterface = null
var downloadableItem = null
var requestHashMap = null
static var TYPE_ID = 11
static func jget_TYPE_ID():
    return TYPE_ID
static func jset_TYPE_ID(value):
    TYPE_ID = value
    return value

func jfields_DownloadableInventoryItemView():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_DownloadableInventoryItemView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_DownloadableInventoryItemView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_DownloadableInventoryItemView_2(transformInfoInterface, empty):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_DownloadableInventoryItemView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTypeId_0():
    return DownloadableInventoryItemView.TYPE_ID

func getFormData_0():
    setRequestHashMap_1(MultipartRequestParams.new().jinit_MultipartRequestParams_1(self.request).toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.id = getRequestHashMap_0().get_1(self.basicItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addDomNodeInterfaces_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.downloadableItem != null):
        vector.add_1(DownloadableItemView.new().jinit_DownloadableItemView_1(self.downloadableItem))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    addDomNodeInterface_1(BasicItemView.new().jinit_BasicItemView_2(self.itemInterface, vector))
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69730 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69730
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

func processFile_1(fileItem):
    var fileName = fileItem.getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var fullPath = getItemFilePath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var itemResourceFile = AbFile.createAbFile_1(fullPath)
    if JThrowable.any_pending and JThrowable.pending != null: return
    itemResourceFile.mkdir_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fullPath)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("FileName: ") + J.jstrs(fileName)), self, "processFile()")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var file = AbFile.createAbFile_1(J.d_toString_0(stringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(file.getPath_0(), self, "processFiles()")
    if JThrowable.any_pending and JThrowable.pending != null: return
    file.createNewFile_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var byteArray = fileItem.get_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    FileUtil.getInstance_0().write_2(ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(byteArray), file)
    if JThrowable.any_pending and JThrowable.pending != null: return

func unzip_1(fileItem):
    var fileName = fileItem.getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var fullPath = getItemFilePath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fullPath)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("FileName: ") + J.jstrs(fileName)), self, "unzip()")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var file = AbFile.createAbFile_1(J.d_toString_0(stringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(file.getPath_0(), self, "unzip()")
    if JThrowable.any_pending and JThrowable.pending != null: return
    ZipFileUtil.getInstance_0().unzip_3(fullPath, file, fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getItemFilePath_0():
    var storeFrontInterface = StoreFrontFactory.getInstance_1(getWeblisketSession_0().getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var filePathData = FilePathData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontInterface.getCurrentHostNamePath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.itemInterface.getCategory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendchar_1(filePathData.SEPARATORCHAR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.itemInterface.getId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendchar_1(filePathData.SEPARATORCHAR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.downloadableItem.getId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendchar_1(filePathData.SEPARATORCHAR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func setRequestHashMap_1(requestHashMap):
    self.requestHashMap = requestHashMap

func getRequestHashMap_0():
    return self.requestHashMap

func getDownloadableItem_0():
    return self.downloadableItem

