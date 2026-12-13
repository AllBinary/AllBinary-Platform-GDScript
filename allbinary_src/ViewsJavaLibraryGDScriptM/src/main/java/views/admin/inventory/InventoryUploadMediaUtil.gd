# Generated Code Do Not Modify
# package views.admin.inventory
class_name InventoryUploadMediaUtil
extends JObject

const jinterfaces_InventoryUploadMediaUtil = " "
const jclassname_InventoryUploadMediaUtil = "views.admin.inventory.InventoryUploadMediaUtil"
var logUtil = null
var mediaUtil = null
var LARGEWIDTH = 1024
var LARGEHEIGHT = 1024
var MEDIUMWIDTH = 256
var MEDIUMHEIGHT = 256
var SMALLWIDTH = 128
var SMALLHEIGHT = 128
var SMALL = "Small"
var MEDIUM = "Medium"
var LARGE = "Large"
var storeFrontInterface = null
var itemInterface = null

func jfields_InventoryUploadMediaUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.mediaUtil = MediaUtil.getInstance_0()
    return self

func jinit_InventoryUploadMediaUtil_2(storeFrontInterface, itemInterface):
    super.jinit_JObject_0()
    self.jfields_InventoryUploadMediaUtil()
    self.storeFrontInterface = storeFrontInterface
    self.itemInterface = itemInterface
    return self

func saveFiles_3(byteArray, fileName, mediaData):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        self.logUtil.putF_3((J.jstrs("Start FileName: ") + J.jstrs(fileName)), self, "saveFiles()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if StringValidationUtil.getInstance_0().isEmpty_1(fileName):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Image File Name Was Null"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var fileUtil = FileUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.storeFrontInterface.getCurrentHostNamePath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.itemInterface.getCategory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var fullPath = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var imageDirectoryFile = AbFile.createAbFile_1(fullPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not imageDirectoryFile.isDirectory_0()):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Unable to save file to non existant directory"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(fullPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(AbPathData.getInstance_0().EXTENSION_SEP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(mediaData.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var originalImageFile = AbFile.createAbFile_1(J.d_toString_0(stringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        self.logUtil.putF_3((J.jstrs("Saving Original Image: ") + J.jstr(originalImageFile)), self, "saveFiles()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    originalImageFile.createNewFile_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    fileUtil.write_2(ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(byteArray), originalImageFile)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var uploadMedia = UploadMediaSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var isMediaSupported = (uploadMedia.isWriterSupported_1(mediaData.getName_0()) or uploadMedia.isReaderSupported_1(mediaData.getName_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        stringBuffer.delete_2(0, stringBuffer.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("Is Image Type: ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(mediaData.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(" supported: ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.appendboolean_1(isMediaSupported)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "saveFiles()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var defaultMediaData = MediaData.getDefault_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    setFileNames_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if isMediaSupported:
        var isMediaResizable = uploadMedia.isWriterMedia_2(mediaData.getName_0(), MediaTypeData.getInstance_0().RESIZABLE_MEDIA)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Is ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(J.d_toString_0(mediaData))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(" Image Resize Supported:")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.appendboolean_1(uploadMedia.isSupported_1(mediaData.getName_0()))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(" WriterMedia: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.appendboolean_1(isMediaResizable)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "saveFiles()")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if isMediaResizable:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
                self.logUtil.putF_3((J.jstrs("Saving Small Image: ") + J.jstr(self.itemInterface.getSmallImage_0())), self, "saveFiles()")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.mediaUtil.saveImageFile_6(originalImageFile, self.itemInterface.getSmallImage_0(), fullPath, mediaData, self.SMALLWIDTH, self.SMALLHEIGHT)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.mediaUtil.saveImageFile_6(originalImageFile, self.itemInterface.getMediumImage_0(), fullPath, mediaData, self.MEDIUMWIDTH, self.MEDIUMHEIGHT)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.mediaUtil.saveImageFile_6(originalImageFile, self.itemInterface.getLargeImage_0(), fullPath, mediaData, self.LARGEWIDTH, self.LARGEHEIGHT)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            var isConvertable = mediaData.isConvertableTo_1(defaultMediaData)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1("Converting: ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(defaultMediaData.getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(" into ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(mediaData.getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(" if Convertable is it: ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.appendboolean_1(isConvertable)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "saveFiles()")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if isConvertable:
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
                    self.logUtil.putF_3((J.jstrs("Saving Small Image: ") + J.jstr(self.itemInterface.getSmallImage_0())), self, "saveFiles()")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.mediaUtil.saveImageFile_6(originalImageFile, self.itemInterface.getSmallImage_0(), fullPath, defaultMediaData, self.SMALLWIDTH, self.SMALLHEIGHT)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.mediaUtil.saveImageFile_6(originalImageFile, self.itemInterface.getMediumImage_0(), fullPath, defaultMediaData, self.MEDIUMWIDTH, self.MEDIUMHEIGHT)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.mediaUtil.saveImageFile_6(originalImageFile, self.itemInterface.getLargeImage_0(), fullPath, defaultMediaData, self.LARGEWIDTH, self.LARGEHEIGHT)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                var smallImageFile = AbFile.createAbFile_1(self.itemInterface.getSmallImage_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                smallImageFile.createNewFile_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                fileUtil.write_2(ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(byteArray), smallImageFile)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var mediumImageFile = AbFile.createAbFile_1(self.itemInterface.getMediumImage_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                smallImageFile.createNewFile_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                fileUtil.write_2(ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(byteArray), mediumImageFile)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var largeImageFile = AbFile.createAbFile_1(self.itemInterface.getSmallImage_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                largeImageFile.createNewFile_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                fileUtil.write_2(ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(byteArray), largeImageFile)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3(commonStrings.END, self, "saveFiles()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.itemInterface

func setFileNames_1(fileName):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.itemInterface.getId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(AbPathData.getInstance_0().EXTENSION_SEP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(MediaData.getDefault_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var END = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.SMALL)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(END)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var newImageFileName = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemInterface.setSmallImage_1(newImageFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.MEDIUM)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(END)
    if JThrowable.any_pending and JThrowable.pending != null: return
    newImageFileName = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemInterface.setMediumImage_1(newImageFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.LARGE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(END)
    if JThrowable.any_pending and JThrowable.pending != null: return
    newImageFileName = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemInterface.setLargeImage_1(newImageFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return

