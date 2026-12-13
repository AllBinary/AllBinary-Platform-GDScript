# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageUtil
extends JObject

const jinterfaces_ImageUtil = " "
const jclassname_ImageUtil = "org.allbinary.media.image.ImageUtil"
var commonStrings = null
var commonSeps = null
var IIOIMAGE_POOL_NAME = "IIOIMAGE_POOL_NAME"
var CREATE_BUFFERED_IMAGE = "createBufferedImage"
static var instance = null
static func jget_instance():
    jclinit_ImageUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageUtil()
    instance = value
    return value

static var jclinitstate_ImageUtil = false
static func jclinit_ImageUtil():
    if jclinitstate_ImageUtil:
        return
    jclinitstate_ImageUtil = true
    instance = ImageUtil.new().jinit_ImageUtil_0()

func jfields_ImageUtil():
    self.commonStrings = CommonStrings.getInstance_0()
    self.commonSeps = CommonSeps.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ImageUtil()
    return ImageUtil.instance

func jinit_ImageUtil_0():
    jclinit_ImageUtil()
    super.jinit_JObject_0()
    self.jfields_ImageUtil()
    pass
    return self

func getDefaultConfiguration_0():
    var ge = GraphicsEnvironment.getLocalGraphicsEnvironment_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gd = ge.getDefaultScreenDevice_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return gd.getDefaultConfiguration_0()

func create_2(width, height):
    var graphicsConfiguration = getDefaultConfiguration_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return graphicsConfiguration.createCompatibleImage_3(width, height, Transparency.TRANSLUCENT)

func createBufferedImageForResize_3(bufferedImageArray, percent, scale):
    var size = J.jlen(bufferedImageArray)
    var scaledBufferedImageArray = J.jnewarray(size, null)
    var bufferedImage = null
    if true:
        var index = 0
        while (index < size):
            bufferedImage = bufferedImageArray[index]
            var newWidth = (J.jdiv((((int(bufferedImage.getWidth_0() * percent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var newHeight = (J.jdiv((((int(bufferedImage.getHeight_0() * percent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            scaledBufferedImageArray[index] = createBufferedImage_4(bufferedImage, newWidth, newHeight, scale)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return scaledBufferedImageArray

func createBufferedImage2_3(bufferedImageArray, percent, scale):
    var size = J.jlen(bufferedImageArray)
    var scaledBufferedImageArray = J.jnewarray(size, null)
    var bufferedImage = null
    if true:
        var index = 0
        while (index < size):
            bufferedImage = bufferedImageArray[index]
            var newWidth = J.jd2i((J.jtofloat(J.jtofloat(bufferedImage.getWidth_0()) * percent)))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var newHeight = J.jd2i((J.jtofloat(J.jtofloat(bufferedImage.getHeight_0()) * percent)))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            scaledBufferedImageArray[index] = createBufferedImage_4(bufferedImage, newWidth, newHeight, scale)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return scaledBufferedImageArray

func createBufferedImage3_4(bufferedImageArray, width, height, scale):
    var size = J.jlen(bufferedImageArray)
    var scaledBufferedImageArray = J.jnewarray(size, null)
    if true:
        var index = 0
        while (index < size):
            scaledBufferedImageArray[index] = createBufferedImage_4(bufferedImageArray[index], width, height, scale)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return scaledBufferedImageArray

func createBufferedImageForSave_3(bufferedImage, newWidth, newHeight):
    return createBufferedImage_4(bufferedImage, newWidth, newHeight, true)

func createBufferedImage_4(bufferedImage, newWidth, newHeight, scale):
    return createBufferedImageAllowTranslate_5(bufferedImage, newWidth, newHeight, scale, false)

func createBufferedImageAllowTranslate_5(bufferedImage, newWidth, newHeight, scale, allowTranslate):
    var width = float(bufferedImage.getWidth_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var height = float(bufferedImage.getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var d_newWidth = float(newWidth)
    var d_newHeight = float(newHeight)
    var widthRatio = (float(d_newWidth) / width)
    var heightRatio = (float(d_newHeight) / height)
    var ratioX = 1.0
    var ratioY = 1.0
    if scale:
        ratioX = widthRatio
        ratioY = heightRatio
    var affineTransform = AffineTransform.getScaleInstance_2(ratioX, ratioY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((not scale) and allowTranslate):
        var dx = (float(((float(newWidth) - width))) / 2.0)
        var dy = (float(((float(newHeight) - height))) / 2.0)
        affineTransform.translate_2(dx, dy)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newBufferedImage = BufferedImage.new().jinit_BufferedImage_3(newWidth, newHeight, BufferedImage.TYPE_INT_ARGB_PRE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var graphics = newBufferedImage.createGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    graphics.drawRenderedImage_2(bufferedImage, affineTransform)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newBufferedImage

func createBufferedImageWithLargerCanvas_3(bufferedImage, newWidth, newHeight):
    var width = float(bufferedImage.getWidth_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var height = float(bufferedImage.getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var d_newWidth = float(newWidth)
    var d_newHeight = float(newHeight)
    var widthRatio = (float(d_newWidth) / width)
    var heightRatio = (float(d_newHeight) / height)
    var dx2 = J.jd2i(((float(newWidth) - width)))
    var dy2 = J.jd2i(((float(newHeight) - height)))
    var dx = J.jdiv(dx2, 2)
    var dy = J.jdiv(dy2, 2)
    var dx4 = J.jdiv(dx2, 4)
    var dy4 = J.jdiv(dy2, 4)
    var newBufferedImage = BufferedImage.new().jinit_BufferedImage_3(newWidth, newHeight, BufferedImage.TYPE_INT_ARGB_PRE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var graphics = newBufferedImage.createGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    graphics.drawImage_4(bufferedImage, dx4, dy4, null)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newBufferedImage

func convertToBufferedImage_1(toolkitImage):
    if (toolkitImage == null):
        return J.jnil()
    var bufferedImage = BufferedImage.new().jinit_BufferedImage_3(toolkitImage.getWidth_1(null), toolkitImage.getHeight_1(null), BufferedImage.TYPE_INT_ARGB)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var g2d = bufferedImage.createGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g2d.drawImage_4(toolkitImage, 0, 0, null)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g2d.dispose_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImage

func getBufferedImage_1(image):
    var bufferedImage = null
    if image.isMutable_0():
        var j2seImage = image
        bufferedImage = j2seImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        var j2seImage = image
        bufferedImage = j2seImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImage

func toString_1(bufferedImage):
    var commonLabels = CommonLabels.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" BufferedImage -")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonLabels.WIDTH_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(bufferedImage.getWidth_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonLabels.HEIGHT_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(bufferedImage.getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Type: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(bufferedImage.getType_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

