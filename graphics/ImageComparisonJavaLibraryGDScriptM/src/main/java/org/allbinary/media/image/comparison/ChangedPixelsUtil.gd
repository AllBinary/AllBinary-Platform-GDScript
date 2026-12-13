# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
class_name ChangedPixelsUtil
extends JObject

const jinterfaces_ChangedPixelsUtil = " "
const jclassname_ChangedPixelsUtil = "org.allbinary.media.image.comparison.ChangedPixelsUtil"
static var START_X = 0
static func jget_START_X():
    jclinit_ChangedPixelsUtil()
    return START_X
static func jset_START_X(value):
    jclinit_ChangedPixelsUtil()
    START_X = value
    return value
static var START_Y = 0
static func jget_START_Y():
    jclinit_ChangedPixelsUtil()
    return START_Y
static func jset_START_Y(value):
    jclinit_ChangedPixelsUtil()
    START_Y = value
    return value
static var OFFSET = 0
static func jget_OFFSET():
    jclinit_ChangedPixelsUtil()
    return OFFSET
static func jset_OFFSET(value):
    jclinit_ChangedPixelsUtil()
    OFFSET = value
    return value
static var SCAN_SIZE = 0
static func jget_SCAN_SIZE():
    jclinit_ChangedPixelsUtil()
    return SCAN_SIZE
static func jset_SCAN_SIZE(value):
    jclinit_ChangedPixelsUtil()
    SCAN_SIZE = value
    return value
static var CLEAR_INT_ARRAY = null
static func jget_CLEAR_INT_ARRAY():
    jclinit_ChangedPixelsUtil()
    return CLEAR_INT_ARRAY
static func jset_CLEAR_INT_ARRAY(value):
    jclinit_ChangedPixelsUtil()
    CLEAR_INT_ARRAY = value
    return value

static var jclinitstate_ChangedPixelsUtil = false
static func jclinit_ChangedPixelsUtil():
    if jclinitstate_ChangedPixelsUtil:
        return
    jclinitstate_ChangedPixelsUtil = true
    CLEAR_INT_ARRAY = J.jnewarray((((int(1800 * 1600) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)

func jfields_ChangedPixelsUtil():
    return self

func jinit_ChangedPixelsUtil_0():
    jclinit_ChangedPixelsUtil()
    super.jinit_JObject_0()
    self.jfields_ChangedPixelsUtil()
    pass
    return self

static func generateBufferedImageChacheables_1(imageComparisonInfo):
    jclinit_ChangedPixelsUtil()
    var bufferedImageCacheables = null
    var originalBufferedImage = imageComparisonInfo.getBufferedImages_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    bufferedImageCacheables = J.jnewarray(2, null)
    var bufferedImageInfo = BufferedImageInfoFactory.getInstance_3(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage.getType_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var poolInterface = BufferedImagePoolSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(bufferedImageCacheables)):
            var bufferedImageCacheable = poolInterface.remove_1(bufferedImageInfo)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            bufferedImageCacheables[index] = bufferedImageCacheable
            bufferedImageCacheables[index].getBufferedImage_0().setRGB_7(ChangedPixelsUtil.START_X, ChangedPixelsUtil.START_Y, bufferedImageInfo.getWidth_0(), bufferedImageInfo.getHeight_0(), ChangedPixelsUtil.CLEAR_INT_ARRAY, ChangedPixelsUtil.OFFSET, ChangedPixelsUtil.SCAN_SIZE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vector = imageComparisonInfo.getNonMatchingPixelVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var pixelDelta = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (pixelDelta.getColorDelta_0() == null):
                System.out.print_1("ColorDelta")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                System.exit_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            bufferedImageCacheables[0].getBufferedImage_0().setRGB_3(pixelDelta.getPoint_0().getX_0(), pixelDelta.getPoint_0().getY_0(), pixelDelta.getColorDelta_0().getRgb1_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            bufferedImageCacheables[1].getBufferedImage_0().setRGB_3(pixelDelta.getPoint_0().getX_0(), pixelDelta.getPoint_0().getY_0(), pixelDelta.getColorDelta_0().getRgb2_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImageCacheables

