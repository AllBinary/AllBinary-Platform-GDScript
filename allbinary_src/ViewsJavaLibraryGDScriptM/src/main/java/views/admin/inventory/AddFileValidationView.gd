# Generated Code Do Not Modify
# package views.admin.inventory
class_name AddFileValidationView
extends InventoryItemView

const jinterfaces_AddFileValidationView = " ValidationComponentInterface "
const jclassname_AddFileValidationView = "views.admin.inventory.AddFileValidationView"
var logUtil = null
var basicItemData = null
static var ADDPRODUCT = "Add Product"
static func jget_ADDPRODUCT():
    jclinit_AddFileValidationView()
    return ADDPRODUCT
static func jset_ADDPRODUCT(value):
    jclinit_AddFileValidationView()
    ADDPRODUCT = value
    return value
static var NEXTSTEP = null
static func jget_NEXTSTEP():
    jclinit_AddFileValidationView()
    return NEXTSTEP
static func jset_NEXTSTEP(value):
    jclinit_AddFileValidationView()
    NEXTSTEP = value
    return value

static var jclinitstate_AddFileValidationView = false
static func jclinit_AddFileValidationView():
    if jclinitstate_AddFileValidationView:
        return
    jclinitstate_AddFileValidationView = true
    NEXTSTEP = (J.jstrs(CommonLabels.getInstance_0().NEXT) + J.jstrs(" Step"))

func jfields_AddFileValidationView():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_AddFileValidationView_1(transformInfoInterface):
    jclinit_AddFileValidationView()
    super.jinit_InventoryItemView_1(transformInfoInterface)
    self.jfields_AddFileValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var command = getRequestHashMap_0().get_1(GLOBALS2.ADMINCOMMAND)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (StringValidationUtil.getInstance_0().isEmpty_1(command) or (((J.s_compareTo_1(command, AddFileValidationView.ADDPRODUCT) != 0) and (J.s_compareTo_1(command, AddFileValidationView.NEXTSTEP) != 0)))):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("Invalid AdminCommand: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(command)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" must be: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(AddFileValidationView.ADDPRODUCT)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" or ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(AddFileValidationView.NEXTSTEP)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basicItemValidation = BasicItemValidation.new().jinit_BasicItemValidation_1(self.itemInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(basicItemValidation.isValid_0(), false):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3(basicItemValidation.validationInfo_0(), self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontInterface = StoreFrontFactory.getInstance_1(getWeblisketSession_0().getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.itemInterface.setCategory_1((storeFrontInterface.getCategoryPath_0() + self.itemInterface.getCategory_0()))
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
        if (InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(self.itemInterface.getId_0()) != null):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("Item Already Exists", self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var imageFileItemObject = getRequestHashMap_0().get_1(self.basicItemData.IMAGE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if HttpFileUploadUtil.getInstance_0().isValid_1(imageFileItemObject):
            var fileItem = imageFileItemObject
            var fileName = fileItem.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = fileItem.getSize_0()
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
        if (StringValidationUtil.getInstance_0().isEmpty_1(command) or (((J.s_compareTo_1(command, AddFileValidationView.ADDPRODUCT) != 0) and (J.s_compareTo_1(command, AddFileValidationView.NEXTSTEP) != 0)))):
            var jreturnN71662 = StringUtil.getInstance_0().EMPTY_STRING
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN71662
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
            stringBuffer.append_1(" does not exist.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        while true:
            if (InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(self.itemInterface.getId_0()) != null):
                stringBuffer.append_1("Id is already in use. Refresh the page for a valid id.<br/>")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "MoneyException")):
            var e = JThrowable.take()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("Existing Item With MoneyException", self, "validationInfo()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var anyType = getRequestHashMap_0().get_1(self.basicItemData.IMAGE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if HttpFileUploadUtil.getInstance_0().isValid_1(anyType):
            var fileItem = anyType
            var fileName = fileItem.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var fileItemFieldName = fileItem.getFieldName_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = fileItem.getSize_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            validationInfo_4(stringBuffer, fileName, fileItemFieldName, size)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN72924 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN72924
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
    if (size > fileData.MINIMAGEFILESIZE):
        if (size < fileData.MAXIMAGEFILESIZE):
            if (not StringValidationUtil.getInstance_0().isValidRequired_3(fileName, fileData.MINLEN, fileData.MAXLEN)):
                return false
            else:
                var pathData = AbPathData.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var extension = pathData.getExtension_1(fileName)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var uploadMedia = UploadMediaSingleton.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if ((not uploadMedia.isWriterSupported_1(extension)) and (not uploadMedia.isReaderSupported_1(extension))):
                    return false
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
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
            stringBuffer.appendint_1(fileData.MINIMAGEFILESIZE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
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
                    stringBuffer.append_1(" and <")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.appendint_1(fileData.MAXLEN)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1("<br/>")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                else:
                    var pathData = AbPathData.getInstance_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var extension = pathData.getExtension_1(fileName)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var uploadMedia = UploadMediaSingleton.getInstance_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if ((not uploadMedia.isWriterSupported_1(extension)) and (not uploadMedia.isReaderSupported_1(extension))):
                        stringBuffer.append_1("Image type: ")
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        stringBuffer.append_1(extension)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        stringBuffer.append_1(" not supported.<br />")
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                stringBuffer.append_1("Image File Is To Large. ")
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.appendint_1(fileData.MINIMAGEFILESIZE)
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1(" < > ")
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.appendint_1(fileData.MAXIMAGEFILESIZE)
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1("<br/>")
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        stringBuffer.append_1("Image File Is To Small. ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendint_1(fileData.MINIMAGEFILESIZE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(" < > ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendint_1(fileData.MAXIMAGEFILESIZE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("<br/>")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

