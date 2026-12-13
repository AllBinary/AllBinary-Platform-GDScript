# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
class_name MediaUtil
extends JObject

const jinterfaces_MediaUtil = " "
const jclassname_MediaUtil = "org.allbinary.logic.visual.media.MediaUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_MediaUtil()
    return instance
static func jset_instance(value):
    jclinit_MediaUtil()
    instance = value
    return value

static var jclinitstate_MediaUtil = false
static func jclinit_MediaUtil():
    if jclinitstate_MediaUtil:
        return
    jclinitstate_MediaUtil = true
    instance = MediaUtil.new().jinit_MediaUtil_0()

func jfields_MediaUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_MediaUtil()
    return MediaUtil.instance

func jinit_MediaUtil_0():
    jclinit_MediaUtil()
    super.jinit_JObject_0()
    self.jfields_MediaUtil()
    pass
    return self

func saveImageFile_6(originalImageFile, newImageFileName, category, mediaData, newWidth, newHeight):
    if ((originalImageFile == null) or (not originalImageFile.isFile_0())):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Original Image File Does Not Exist."))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var bufferedImage = ImageIOUtil.read_1(originalImageFile)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (bufferedImage == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Unable to find ImageReader for this file."))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var hashMap = MediaUtil.getImageBufferPropertyHashMap_1(bufferedImage)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3((J.jstrs("Image Properties: ") + J.jstrs(J.d_toString_0(hashMap))), self, "saveImageFile()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageFile = AbFile.createAbFile_1((J.jstrs(category) + J.jstrs(newImageFileName)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    imageFile.createNewFile_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageUtil = ImageUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var newBufferedImage = imageUtil.createBufferedImageForSave_3(bufferedImage, newWidth, newHeight)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var isWritten = ImageIOUtil.write_3(newBufferedImage, mediaData.getName_0(), imageFile)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not isWritten):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Unable to write."))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var commonLabels = CommonLabels.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("Get Path: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(originalImageFile.getPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nNewImageFileName: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(newImageFileName)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nCategory: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(category)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nSave File Type: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(mediaData.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nNew").append_1(commonLabels.WIDTH_LABEL)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendint_1(newWidth)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nNew").append_1(commonLabels.HEIGHT_LABEL)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendint_1(newHeight)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nFile Length: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendlong_1(originalImageFile.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nNew File Length: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendlong_1(imageFile.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "saveImageFile()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func getImageBufferPropertyHashMap_1(bufferedImage):
    jclinit_MediaUtil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var propertyStringArray = bufferedImage.getPropertyNames_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (propertyStringArray != null):
        if true:
            var index = 0
            while (index < J.jlen(propertyStringArray)):
                var propertyObject = bufferedImage.getProperty_1(propertyStringArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                hashMap.put_2(propertyStringArray[index], J.d_toString_0(propertyObject))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

