# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload.media
class_name UploadMediaSingleton
extends JObject

const jinterfaces_UploadMediaSingleton = " "
const jclassname_UploadMediaSingleton = "org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton"
var logUtil = null
var commonStrings = null
var readerFileTypesHashMap = null
var writerFileTypesHashMap = null
static var uploadMedia = null
static func jget_uploadMedia():
    return uploadMedia
static func jset_uploadMedia(value):
    uploadMedia = value
    return value

func jfields_UploadMediaSingleton():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_UploadMediaSingleton_0():
    super.jinit_JObject_0()
    self.jfields_UploadMediaSingleton()
    self.readerFileTypesHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.writerFileTypesHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var hashMap = MediaData.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var set = hashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var mediaDataNameArray = set.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = J.jlen(mediaDataNameArray)
    if true:
        var index = 0
        while (index < size):
            var mediaDataName = mediaDataNameArray[index]
            var mediaData = hashMap.get_1(mediaDataName)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.readerFileTypesHashMap.put_2(mediaData.getName_0(), mediaData.getType_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var mediaIOUtil = MediaIOUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var RESIZABLE_MEDIA = MediaTypeData.getInstance_0().RESIZABLE_MEDIA
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var readerFileTypes = mediaIOUtil.getReaderFormatNames_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < J.jlen(readerFileTypes)):
            self.readerFileTypesHashMap.put_2(readerFileTypes[index], RESIZABLE_MEDIA)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var writerFileTypes = mediaIOUtil.getWriterFormatNames_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < J.jlen(writerFileTypes)):
            self.writerFileTypesHashMap.put_2(writerFileTypes[index], RESIZABLE_MEDIA)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1("Supported Media Readers: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(J.d_toString_0(self.readerFileTypesHashMap))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(" Writers: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(J.d_toString_0(self.writerFileTypesHashMap))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getInstance_0():
    if (UploadMediaSingleton.uploadMedia == null):
        UploadMediaSingleton.uploadMedia = UploadMediaSingleton.new().jinit_UploadMediaSingleton_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return UploadMediaSingleton.uploadMedia

func isReaderSupported_1(mediaFileType):
    return self.readerFileTypesHashMap.containsKey_1(mediaFileType)

func isWriterSupported_1(mediaFileType):
    return self.readerFileTypesHashMap.containsKey_1(mediaFileType)

func isSupported_1(mediaFileType):
    return (isReaderSupported_1(mediaFileType) and isWriterSupported_1(mediaFileType))

func isMedia_2(mediaFileType, aMediaType):
    return (isReaderMedia_2(mediaFileType, aMediaType) and isWriterMedia_2(mediaFileType, aMediaType))

func isReaderMedia_2(mediaFileType, aMediaType):
    return isMedia_3(mediaFileType, aMediaType, self.readerFileTypesHashMap)

func isWriterMedia_2(mediaFileType, aMediaType):
    return isMedia_3(mediaFileType, aMediaType, self.writerFileTypesHashMap)

func isMedia_3(mediaFileType, aMediaType, hashMap):
    if hashMap.containsKey_1(mediaFileType):
        var mediaType = hashMap.get_1(mediaFileType)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (J.s_compareTo_1(mediaType, aMediaType) == 0):
            return true
        else:
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

