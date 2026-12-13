# Generated Code Do Not Modify
# package views.admin.inventory.download
class_name AddFileValidationView
extends DownloadableInventoryItemView

const jinterfaces_AddFileValidationView = " ValidationComponentInterface "
const jclassname_AddFileValidationView = "views.admin.inventory.download.AddFileValidationView"
var logUtil = null
var basicItemData = null
static var ADDPRODUCT = "Finish"
static func jget_ADDPRODUCT():
    return ADDPRODUCT
static func jset_ADDPRODUCT(value):
    ADDPRODUCT = value
    return value
static var ADDANOTHERDOWNLOADABLE = "Add Another"
static func jget_ADDANOTHERDOWNLOADABLE():
    return ADDANOTHERDOWNLOADABLE
static func jset_ADDANOTHERDOWNLOADABLE(value):
    ADDANOTHERDOWNLOADABLE = value
    return value

func jfields_AddFileValidationView():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_AddFileValidationView_1(transformInfoInterface):
    super.jinit_DownloadableInventoryItemView_1(transformInfoInterface)
    self.jfields_AddFileValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var command = getRequestHashMap_0().get_1(GLOBALS2.ADMINCOMMAND)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (StringValidationUtil.getInstance_0().isEmpty_1(command) or (((J.s_compareTo_1(command, AddFileValidationView.ADDPRODUCT) != 0) and (J.s_compareTo_1(command, AddFileValidationView.ADDANOTHERDOWNLOADABLE) != 0)))):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3((J.jstrs("Invalid AdminCommand=") + J.jstrs(command)), self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        while true:
            var inventoryEntity = InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.itemInterface = inventoryEntity.getItem_1(self.id)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "MoneyException")):
            var e = JThrowable.take()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.put_4("Existing Item With MoneyException", self, self.commonStrings.IS_VALID, e)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.itemInterface == null):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("Item Does Not Exist", self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(BasicItemValidation.new().jinit_BasicItemValidation_1(self.itemInterface).isValid_0(), false):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("BasicItem is not valid", self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontInterface = StoreFrontFactory.getInstance_1(getWeblisketSession_0().getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fullCategory = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(URLGLOBALS.getWebappPath_0()).append_1(storeFrontInterface.getCurrentHostNamePath_0()).append_1(self.itemInterface.getCategory_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryFile = AbFile.createAbFile_1(fullCategory)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not categoryFile.isDirectory_0()):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3((J.jstrs("Category Does Not Exist: ") + J.jstrs(fullCategory)), self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var downloadableFileObject = getRequestHashMap_0().get_1(DownloadItemData.FILE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if HttpFileUploadUtil.getInstance_0().isValid_1(downloadableFileObject):
            var fileItem = downloadableFileObject
            var fileName = fileItem.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = fileItem.getSize_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            HttpFileUploadUtil.log_1(fileItem)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if J.jsame(isValid_2(fileName, size), false):
                return false
            else:
                processFile_1(fileItem)
                if JThrowable.any_pending and JThrowable.pending != null: break
                getRequestHashMap_0().put_2(DownloadItemData.SIZE, Long.toString_1(size))
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            getRequestHashMap_0().remove_1(DownloadItemData.FILE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var licenseFileObject = getRequestHashMap_0().get_1(DownloadItemData.LICENSE_FILE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if HttpFileUploadUtil.getInstance_0().isValid_1(licenseFileObject):
            var fileItem = licenseFileObject
            var fileName = fileItem.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = fileItem.getSize_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            HttpFileUploadUtil.log_1(fileItem)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if J.jsame(isValid_2(fileName, size), false):
                pass
            else:
                processFile_1(fileItem)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            getRequestHashMap_0().remove_1(DownloadItemData.LICENSE_FILE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var extraFilesObject = getRequestHashMap_0().get_1(DownloadItemData.EXTRA_FILES)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if HttpFileUploadUtil.getInstance_0().isValid_1(extraFilesObject):
            var fileItem = extraFilesObject
            var fileName = fileItem.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = fileItem.getSize_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            HttpFileUploadUtil.log_1(fileItem)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if J.jsame(isValid_2(fileName, size), false):
                pass
            else:
                processFile_1(fileItem)
                if JThrowable.any_pending and JThrowable.pending != null: break
                unzip_1(fileItem)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            getRequestHashMap_0().remove_1(DownloadItemData.EXTRA_FILES)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashMap = getRequestHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashMap.put_2(self.basicItemData.ID, self.itemInterface.getId_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var licenseObject = hashMap.get_1(DownloadItemData.LICENSE_FILE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (licenseObject != null):
            hashMap.put_2(DownloadItemData.LICENSE_FILE, (licenseObject).getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            hashMap.put_2(DownloadItemData.LICENSE_FILE, StringUtil.getInstance_0().EMPTY_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileObject = hashMap.get_1(DownloadItemData.FILE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (fileObject != null):
            hashMap.put_2(DownloadItemData.FILE, (fileObject).getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            hashMap.put_2(DownloadItemData.FILE, StringUtil.getInstance_0().EMPTY_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.downloadableItem = DownloadableItem.new().jinit_DownloadableItem_1(hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var downloadableItemValidation = DownloadableItemValidation.new().jinit_DownloadableItemValidation_1(self.downloadableItem)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(downloadableItemValidation.isValid_0(), false):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("DownloadableItem is not valid", self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Exception in validation", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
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
        var command = getRequestHashMap_0().get_1(GLOBALS2.ADMINCOMMAND)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (StringValidationUtil.getInstance_0().isEmpty_1(command) or (((J.s_compareTo_1(command, AddFileValidationView.ADDPRODUCT) != 0) and (J.s_compareTo_1(command, AddFileValidationView.ADDANOTHERDOWNLOADABLE) != 0)))):
            var jreturnN73347 = StringUtil.getInstance_0().EMPTY_STRING
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN73347
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.itemInterface == null):
            var ITEM_NOT_FOUND = "Item Does Not Exist"
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3(ITEM_NOT_FOUND, self, "validationInfo()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return ITEM_NOT_FOUND
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basicItemValidation = BasicItemValidation.new().jinit_BasicItemValidation_1(self.itemInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(basicItemValidation.isValid_0(), false):
            stringBuffer.append_1(basicItemValidation.validationInfo_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontInterface = StoreFrontFactory.getInstance_1(getWeblisketSession_0().getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fullCategory = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(URLGLOBALS.getWebappPath_0()).append_1(storeFrontInterface.getCurrentHostNamePath_0()).append_1(self.itemInterface.getCategory_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Category: ") + J.jstrs(fullCategory)), self, "validationInfo()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryFile = AbFile.createAbFile_1(fullCategory)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not categoryFile.isDirectory_0()):
            stringBuffer.append_1("Category ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.itemInterface.getCategory_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" does not exist.")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var downloadableFileObject = getRequestHashMap_0().get_1(DownloadItemData.FILE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if HttpFileUploadUtil.getInstance_0().isValid_1(downloadableFileObject):
            var fileItem = downloadableFileObject
            var fileName = fileItem.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = fileItem.getSize_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            validationInfo_3(stringBuffer, fileName, size)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            stringBuffer.append_1("Download File Missing")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var licenseFileObject = getRequestHashMap_0().get_1(DownloadItemData.LICENSE_FILE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if HttpFileUploadUtil.getInstance_0().isValid_1(licenseFileObject):
            var fileItem = licenseFileObject
            var fileName = fileItem.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = fileItem.getSize_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            validationInfo_3(stringBuffer, fileName, size)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: break
        var extraFilesObject = getRequestHashMap_0().get_1(DownloadItemData.EXTRA_FILES)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if HttpFileUploadUtil.getInstance_0().isValid_1(extraFilesObject):
            var fileItem = extraFilesObject
            var fileName = fileItem.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = fileItem.getSize_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            validationInfo_3(stringBuffer, fileName, size)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.downloadableItem != null):
            var downloadableItemValidation = DownloadableItemValidation.new().jinit_DownloadableItemValidation_1(self.downloadableItem)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if J.jsame(downloadableItemValidation.isValid_0(), false):
                var log = downloadableItemValidation.validationInfo_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                    self.logUtil.putF_3(log, self, self.commonStrings.IS_VALID)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(log)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("<br/>")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN75519 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN75519
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Getting Validation Info"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isValid_2(fileName, size):
    var fileData = FileData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (size > fileData.MINDOWNLOADABLEFILESIZE):
        if (size < fileData.MAXDOWNLOADABLEFILESIZE):
            if (not StringValidationUtil.getInstance_0().isValidRequired_3(fileName, fileData.MINLEN, fileData.MAXLEN)):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    stringBuffer.append_1("File name is not valid: ")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    stringBuffer.append_1(fileName)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                return false
            else:
                pass
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1("File Size To Large: ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.appendlong_1(size)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(">")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.appendint_1(fileData.MAXDOWNLOADABLEFILESIZE)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("File Size To Small: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.appendlong_1(size)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(">")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.appendint_1(fileData.MINDOWNLOADABLEFILESIZE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func validationInfo_3(stringBuffer, fileName, size):
    var fileData = FileData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size > fileData.MINDOWNLOADABLEFILESIZE):
        if (size < fileData.MAXDOWNLOADABLEFILESIZE):
            if (not StringValidationUtil.getInstance_0().isValidRequired_3(fileName, fileData.MINLEN, fileData.MAXLEN)):
                stringBuffer.append_1("File Name must be more than ")
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.appendint_1(fileData.MINLEN)
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1(" and less than ")
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.appendint_1(fileData.MAXLEN)
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1(" characters in length: ")
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1(fileName)
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1("<br/>")
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                pass
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            stringBuffer.append_1("File Is Not The Right Size. ")
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.appendint_1(fileData.MINDOWNLOADABLEFILESIZE)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1("< >")
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.appendint_1(fileData.MAXDOWNLOADABLEFILESIZE)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1("<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

