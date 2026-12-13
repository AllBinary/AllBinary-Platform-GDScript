# Generated Code Do Not Modify
# package views.admin.inventory
class_name UpdateFileValidationView
extends InventoryItemView

const jinterfaces_UpdateFileValidationView = " ValidationComponentInterface "
const jclassname_UpdateFileValidationView = "views.admin.inventory.UpdateFileValidationView"
var logUtil = null
static var UPDATEPRODUCT = null
static func jget_UPDATEPRODUCT():
    jclinit_UpdateFileValidationView()
    return UPDATEPRODUCT
static func jset_UPDATEPRODUCT(value):
    jclinit_UpdateFileValidationView()
    UPDATEPRODUCT = value
    return value

static var jclinitstate_UpdateFileValidationView = false
static func jclinit_UpdateFileValidationView():
    if jclinitstate_UpdateFileValidationView:
        return
    jclinitstate_UpdateFileValidationView = true
    UPDATEPRODUCT = CommonStrings.getInstance_0().UPDATE

func jfields_UpdateFileValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_UpdateFileValidationView_1(transformInfoInterface):
    jclinit_UpdateFileValidationView()
    super.jinit_InventoryItemView_1(transformInfoInterface)
    self.jfields_UpdateFileValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var command = getRequestHashMap_0().get_1(GLOBALS2.ADMINCOMMAND)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((command == null) or (J.s_compareTo_1(command, UpdateFileValidationView.UPDATEPRODUCT) != 0)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3((J.jstrs("Invalid AdminCommand=") + J.jstrs(command)), self, self.commonStrings.IS_VALID)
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
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(storeFrontInterface.getCurrentHostNamePath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.itemInterface.getCategory_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fullCategory = J.d_toString_0(stringBuffer)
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
        var inventoryEntity = InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (inventoryEntity.getItem_1(self.itemInterface.getId_0()) == null):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var anyType = getRequestHashMap_0().get_1(self.basicItemData.IMAGE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if HttpFileUploadUtil.getInstance_0().isValid_1(anyType):
            var fileItem = anyType
            var size = fileItem.getSize_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var fileName = fileItem.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            HttpFileUploadUtil.log_1(fileItem)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if J.jsame(isValid_2(fileName, size), false):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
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
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var command = getRequestHashMap_0().get_1(GLOBALS2.ADMINCOMMAND)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((command == null) or (J.s_compareTo_1(command, UpdateFileValidationView.UPDATEPRODUCT) != 0)):
        return CommonSeps.getInstance_0().SPACE
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(BasicItemValidation.new().jinit_BasicItemValidation_1(self.itemInterface).validationInfo_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeFrontInterface = StoreFrontFactory.getInstance_1(getWeblisketSession_0().getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var fullCategory = ((URLGLOBALS.getWebappPath_0() + storeFrontInterface.getCurrentHostNamePath_0()) + self.itemInterface.getCategory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Category: ") + J.jstrs(fullCategory)), self, "validationInfo()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        if (InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(self.itemInterface.getId_0()) == null):
            stringBuffer.append_1("Item does not exist.<br>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "MoneyException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("Existing Item With MoneyException", self, "validationInfo()")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var anyType = getRequestHashMap_0().get_1(self.basicItemData.IMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if HttpFileUploadUtil.getInstance_0().isValid_1(anyType):
        var fileItem = anyType
        var size = fileItem.getSize_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var fileName = fileItem.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var fileItemFieldName = fileItem.getFieldName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        validationInfo_4(stringBuffer, fileName, fileItemFieldName, size)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func isValid_2(fileName, size):
    var fileData = FileData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (size > fileData.MINIMAGEFILESIZE):
        if (size < fileData.MAXIMAGEFILESIZE):
            if (not StringValidationUtil.getInstance_0().isValidRequired_3(fileName, fileData.MINLEN, fileData.MAXLEN)):
                return false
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
                stringBuffer.appendint_1(fileData.MAXIMAGEFILESIZE)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        processImageFiles_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func validationInfo_4(stringBuffer, fileName, fileItemFieldName, size):
    var fileData = FileData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size > fileData.MINIMAGEFILESIZE):
        if (J.s_compareTo_1(fileItemFieldName, self.basicItemData.IMAGE) == 0):
            if (size < fileData.MAXIMAGEFILESIZE):
                if (not StringValidationUtil.getInstance_0().isValidRequired_3(fileName, fileData.MINLEN, fileData.MAXLEN)):
                    stringBuffer.append_1("FileName must be >")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.appendint_1(fileData.MINLEN)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1("and <")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.appendint_1(fileData.MAXLEN)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1("<br />")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                stringBuffer.append_1("Image File Is Not The Right Size. ")
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.appendint_1(fileData.MINIMAGEFILESIZE)
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1("< > ")
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.appendint_1(fileData.MAXIMAGEFILESIZE)
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1("<br />")
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

