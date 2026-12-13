# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
class_name CapturedImageInputOutput
extends JObject

const jinterfaces_CapturedImageInputOutput = " ImageIOInterface "
const jclassname_CapturedImageInputOutput = "org.allbinary.input.media.image.capture.CapturedImageInputOutput"
var logUtil = null

func jfields_CapturedImageInputOutput():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CapturedImageInputOutput_0():
    super.jinit_JObject_0()
    self.jfields_CapturedImageInputOutput()
    return self

func save_1(frame):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var capturedBufferedImageCacheable = ((CapturedBufferedImagesCacheSingleton.getInstance_0()).get_1(frame))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(((J.jstrs("Saving: ") + J.jstrs(J.d_toString_0(capturedBufferedImageCacheable)))), self, commonStrings.SAVE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    save_2(capturedBufferedImageCacheable.getBufferedImage_0(), frame)
    if JThrowable.any_pending and JThrowable.pending != null: return

func save_2(bufferedImage, frame):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageUtil = ImageUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePathStringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(ImageOutputData.SAVE_PATH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(LongUtil.fillIn_1(J.d_toString_0(frame)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(MediaDataFactory.getInstance_0().JPG.getExtension_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePath = J.d_toString_0(filePathStringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(((J.jstrs((J.jstrs("Image File Path: ") + J.jstrs(filePath))) + J.jstrs(imageUtil.toString_1(bufferedImage)))), self, commonStrings.SAVE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imagePersistanceUtil = ImagePersistanceUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    imagePersistanceUtil.saveWithImageIO_2(filePath, bufferedImage)
    if JThrowable.any_pending and JThrowable.pending != null: return

