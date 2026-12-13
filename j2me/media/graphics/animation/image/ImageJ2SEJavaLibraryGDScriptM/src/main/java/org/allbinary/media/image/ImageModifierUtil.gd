# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageModifierUtil
extends JObject

const jinterfaces_ImageModifierUtil = " "
const jclassname_ImageModifierUtil = "org.allbinary.media.image.ImageModifierUtil"
var imageUtil = null
var colorArray = null
static var instance = null
static func jget_instance():
    jclinit_ImageModifierUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageModifierUtil()
    instance = value
    return value

static var jclinitstate_ImageModifierUtil = false
static func jclinit_ImageModifierUtil():
    if jclinitstate_ImageModifierUtil:
        return
    jclinitstate_ImageModifierUtil = true
    instance = ImageModifierUtil.new().jinit_ImageModifierUtil_0()

func jfields_ImageModifierUtil():
    self.imageUtil = ImageUtil.getInstance_0()
    self.colorArray = J.jnewarray(1, 0)
    return self

func jinit_ImageModifierUtil_0():
    jclinit_ImageModifierUtil()
    super.jinit_JObject_0()
    self.jfields_ImageModifierUtil()
    return self

static func getInstanceOrCreate_0():
    jclinit_ImageModifierUtil()
    return ImageModifierUtil.instance

func setBasicColorP_1(basicColor):
    pass

func setColor_4(unusedOriginalImage, image, imageIndex, basicColor):
    var newBufferedImage = self.imageUtil.getBufferedImage_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var r = basicColor.red
    var g = basicColor.green
    var b = basicColor.blue
    var width = image.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = image.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var colorModel = null
    var dataElements = null
    var ax = 0
    var rx = 0
    var gx = 0
    var bx = 0
    if true:
        var index = 0
        while (index < width):
            if true:
                var index2 = 0
                while (index2 < height):
                    colorModel = newBufferedImage.getColorModel_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    dataElements = newBufferedImage.getRaster_0().getDataElements_3(index, index2, null)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    ax = colorModel.getAlpha_1(dataElements)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    rx = colorModel.getRed_1(dataElements)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    gx = colorModel.getGreen_1(dataElements)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    bx = colorModel.getBlue_1(dataElements)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if (((rx != 0) or (gx != 0)) or (bx != 0)):
                        newBufferedImage.setRGB_3(index, index2, ((((J.jint(ax << (24 & 31))) | (J.jint(r << (16 & 31)))) | (J.jint(g << (8 & 31)))) | (b)))
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func changeColor_4(unusedOriginalImage, image, imageIndex, basicColor):
    var newBufferedImage = self.imageUtil.getBufferedImage_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var MAX = 255.0
    var r = J.jtofloat((J.jtofloat(basicColor.red)) / MAX)
    var g = J.jtofloat((J.jtofloat(basicColor.green)) / MAX)
    var b = J.jtofloat((J.jtofloat(basicColor.blue)) / MAX)
    var width = image.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = image.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var colorModel = null
    var dataElements = null
    var ax = 0
    var rx = 0
    var gx = 0
    var bx = 0
    if true:
        var index = 0
        while (index < width):
            if true:
                var index2 = 0
                while (index2 < height):
                    colorModel = newBufferedImage.getColorModel_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    dataElements = newBufferedImage.getRaster_0().getDataElements_3(index, index2, null)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    ax = colorModel.getAlpha_1(dataElements)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    rx = colorModel.getRed_1(dataElements)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    gx = colorModel.getGreen_1(dataElements)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    bx = colorModel.getBlue_1(dataElements)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    rx = J.jd2i(J.jtofloat(rx * r))
                    gx = J.jd2i(J.jtofloat(gx * g))
                    bx = J.jd2i(J.jtofloat(bx * b))
                    newBufferedImage.setRGB_3(index, index2, ((((J.jint(ax << (24 & 31))) | (J.jint(rx << (16 & 31)))) | (J.jint(gx << (8 & 31)))) | (bx)))
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAlpha_4(unusedOriginalImage, image, imageIndex, alphaInt):
    var alpha = (((int(alphaInt) + 0x80) & 0xFF) - 0x80)
    var newBufferedImage = self.imageUtil.getBufferedImage_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var width = image.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = image.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var raster = newBufferedImage.getAlphaRaster_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < width):
            if true:
                var index2 = 0
                while (index2 < height):
                    raster.getPixel_3(index, index2, self.colorArray)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    self.colorArray[0] = (alpha & self.colorArray[0])
                    raster.setPixel_3(index, index2, self.colorArray)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getImageArray_1(originalImageArray):
    while true:
        var newImageArray = J.jnewarray(J.jlen(originalImageArray), null)
        var size = J.jlen(newImageArray)
        var originalImage = null
        if true:
            var index = 0
            while (index < size):
                originalImage = originalImageArray[index]
                var image = ImageCreationUtil.getInstance_0().createImageWH_2(originalImage.getWidth_0(), originalImage.getHeight_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                image.getGraphics_0().drawImage_4(originalImage, 0, 0, Anchor.jget_TOP_LEFT())
                if JThrowable.any_pending and JThrowable.pending != null: break
                newImageArray[index] = image
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return newImageArray
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        PreLogUtil.putOE_4(commonStrings.EXCEPTION, self, "getImageArray", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return originalImageArray
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func handleImage_3(imageArray, index, image):
    pass

func reset_0():
    pass

