# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name MotionRectanglesImageInputOutput
extends JObject

const jinterfaces_MotionRectanglesImageInputOutput = " ImageIOInterface "
const jclassname_MotionRectanglesImageInputOutput = "org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput"
var logUtil = null
var NUMBER_OF_IMAGES = 1

func jfields_MotionRectanglesImageInputOutput():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_MotionRectanglesImageInputOutput_0():
    super.jinit_JObject_0()
    self.jfields_MotionRectanglesImageInputOutput()
    pass
    return self

func save_1(frame):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var motionRectanglesResultsFrameCacheable = (AllMotionRectanglesResultsCacheSingleton.getInstance_0()).get_1(frame)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (motionRectanglesResultsFrameCacheable != null):
        var motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        save_2(motionRectangles, frame)
        if JThrowable.any_pending and JThrowable.pending != null: return
        motionRectanglesResultsFrameCacheable = (ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance_0()).get_1(frame)
        if JThrowable.any_pending and JThrowable.pending != null: return
        motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        save_2(motionRectangles, frame)
        if JThrowable.any_pending and JThrowable.pending != null: return
        motionRectanglesResultsFrameCacheable = (ConstrainedMotionRectanglesResultsCacheSingleton.getInstance_0()).get_1(frame)
        if JThrowable.any_pending and JThrowable.pending != null: return
        motionRectangles = motionRectanglesResultsFrameCacheable.getMotionRectangles_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        save_2(motionRectangles, frame)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3((J.jstrs("No Motion Rectangle Results for Frame: ") + J.jstr(frame)), self, commonStrings.SAVE)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func save_2(motionRectangles, frame):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePathStringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(ImageOutputData.SAVE_PATH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(LongUtil.fillIn_1(J.d_toString_0(frame)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1("_")
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer.append_1(motionRectangles.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePathStringBuffer1 = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer1.append_1(J.d_toString_0(filePathStringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer1.append_1("_1")
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer1.append_1(MediaDataFactory.getInstance_0().JPG.getExtension_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePathStringBuffer2 = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer2.append_1(J.d_toString_0(filePathStringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer2.append_1("_2")
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer2.append_1(MediaDataFactory.getInstance_0().JPG.getExtension_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var filePathStringBuffer3 = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer3.append_1(J.d_toString_0(filePathStringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return
    filePathStringBuffer3.append_1(MediaDataFactory.getInstance_0().JPG.getExtension_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("Motion Image File Path 1: ") + J.jstrs(J.d_toString_0(filePathStringBuffer1))), self, commonStrings.SAVE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("Motion Image File Path 2: ") + J.jstrs(J.d_toString_0(filePathStringBuffer2))), self, commonStrings.SAVE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("Motion Image File Path 2: ") + J.jstrs(J.d_toString_0(filePathStringBuffer3))), self, commonStrings.SAVE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var bufferedImageCacheables = J.jnewarray(self.NUMBER_OF_IMAGES, null)
    var imageComparisonInfo = motionRectangles.getImageComparisonResult_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var originalBufferedImage = imageComparisonInfo.getBufferedImages_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var bufferedImageInfo = BufferedImageInfoFactory.getInstance_3(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var poolInterface = BufferedImagePoolSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < self.NUMBER_OF_IMAGES):
            bufferedImageCacheables[index] = poolInterface.remove_1(bufferedImageInfo)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    bufferedImageCacheables[0].getBufferedImage_0().setData_1(imageComparisonInfo.getBufferedImages_0()[1].getData_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.NUMBER_OF_IMAGES > 1):
        bufferedImageCacheables[1].getBufferedImage_0().setData_1(imageComparisonInfo.getBufferedImages_0()[1].getData_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var bufferedImageGraphicsArray = null
    bufferedImageGraphicsArray = J.jnewarray(self.NUMBER_OF_IMAGES, null)
    if true:
        var index = 0
        while (index < self.NUMBER_OF_IMAGES):
            bufferedImageGraphicsArray[index] = bufferedImageCacheables[index].getBufferedImage_0().getGraphics_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rectangelList = motionRectangles.getVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = rectangelList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index2 = 0
        while (index2 < size):
            var motionRectangle = rectangelList.get_1(index2)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var rectangle = motionRectangle.getRectangle_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if true:
                var index = 0
                while (index < self.NUMBER_OF_IMAGES):
                    bufferedImageGraphicsArray[index].setColor_1(JColor.jget_ORANGE())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    bufferedImageGraphicsArray[index].drawRect_4(rectangle.x, rectangle.y, rectangle.width, rectangle.height)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index2 = J.jint(index2 + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imagePersistanceUtil = ImagePersistanceUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.NUMBER_OF_IMAGES > 1):
        imagePersistanceUtil.saveWithImageIO_2(J.d_toString_0(filePathStringBuffer1), bufferedImageCacheables[1].getBufferedImage_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    imagePersistanceUtil.saveWithImageIO_2(J.d_toString_0(filePathStringBuffer2), bufferedImageCacheables[0].getBufferedImage_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.NUMBER_OF_IMAGES > 2):
        imagePersistanceUtil.saveWithImageIO_2(J.d_toString_0(filePathStringBuffer3), bufferedImageCacheables[2].getBufferedImage_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

