# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
class_name ComparisonImageInputOutput
extends JObject

const jinterfaces_ComparisonImageInputOutput = " ImageIOInterface "
const jclassname_ComparisonImageInputOutput = "org.allbinary.media.image.comparison.ComparisonImageInputOutput"
var logUtil = null
static var ROOT_NAME = "_Changed_"
static func jget_ROOT_NAME():
    return ROOT_NAME
static func jset_ROOT_NAME(value):
    ROOT_NAME = value
    return value

func jfields_ComparisonImageInputOutput():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ComparisonImageInputOutput_0():
    super.jinit_JObject_0()
    self.jfields_ComparisonImageInputOutput()
    pass
    return self

func save_1(frame):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (frame > 0):
        var imageComparisonResultFrameCacheable = (ImageComparisonResultCacheSingleton.getInstance_0()).get_1(frame)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (imageComparisonResultFrameCacheable != null):
            var imageComparisonResult = imageComparisonResultFrameCacheable.getImageComparisonResult_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            save_2(imageComparisonResult, imageComparisonResultFrameCacheable.getFrame_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            self.logUtil.putF_3((J.jstrs("Comparison Results Not Available for Output: ") + J.jstr(frame)), self, commonStrings.SAVE)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3((J.jstrs("No Comparison Results: for first frame: ") + J.jstr(frame)), self, commonStrings.SAVE)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func save_2(imageComparisonResult, frame):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePathStringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(ImageOutputData.SAVE_PATH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(LongUtil.fillIn_1(J.d_toString_0(frame)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(ComparisonImageInputOutput.ROOT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePathStringBuffer1 = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer1.append_1(J.d_toString_0(filePathStringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer1.append_1("_1")
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer1.append_1(MediaDataFactory.getInstance_0().JPG.getExtension_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePath1 = J.d_toString_0(filePathStringBuffer1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePathStringBuffer2 = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer2.append_1(J.d_toString_0(filePathStringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer2.append_1("_2")
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer2.append_1(MediaDataFactory.getInstance_0().JPG.getExtension_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePath2 = J.d_toString_0(filePathStringBuffer2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var bufferedImageCacheables = ChangedPixelsUtil.generateBufferedImageChacheables_1(imageComparisonResult)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("Comparison Image File Path 1: ") + J.jstrs(filePath1)), self, commonStrings.SAVE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("Comparison Image File Path 2: ") + J.jstrs(filePath2)), self, commonStrings.SAVE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var bufferedImageArray = J.jnewarray(2, null)
    bufferedImageArray[0] = bufferedImageCacheables[0].getBufferedImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    bufferedImageArray[1] = bufferedImageCacheables[1].getBufferedImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imagePersistanceUtil = ImagePersistanceUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    imagePersistanceUtil.saveWithImageIO_2(filePath1, bufferedImageArray[0])
    if JThrowable.any_pending and JThrowable.pending != null: return
    imagePersistanceUtil.saveWithImageIO_2(filePath2, bufferedImageArray[1])
    if JThrowable.any_pending and JThrowable.pending != null: return

