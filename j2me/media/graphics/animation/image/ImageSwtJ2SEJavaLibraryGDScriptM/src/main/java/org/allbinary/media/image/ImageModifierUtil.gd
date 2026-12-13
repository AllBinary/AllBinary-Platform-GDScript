# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageModifierUtil
extends JObject

const jinterfaces_ImageModifierUtil = " "
const jclassname_ImageModifierUtil = "org.allbinary.media.image.ImageModifierUtil"
var logUtil = null
var imageCopyUtil = null
var features = null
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
    self.logUtil = LogUtil.getInstance_0()
    self.imageCopyUtil = ImageCopyUtil.getInstance_0()
    self.features = Features.getInstance_0()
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
    var newBufferedImage = null
    if image.isMutable_0():
        var swtImage = image
        newBufferedImage = swtImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var swtImage = image
        newBufferedImage = swtImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var r = basicColor.red
    var g = basicColor.green
    var b = basicColor.blue
    var width = image.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = image.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageData = newBufferedImage.getImageData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (imageData.depth == 24):
        var rx = 0
        var gx = 0
        var bx = 0
        var index3 = 0
        if true:
            var index = 0
            while (index < width):
                if true:
                    var index2 = 0
                    while (index2 < height):
                        index3 = (((int(((((int(index2 * imageData.bytesPerLine) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + ((((int(index * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        rx = J.jint(((imageData.data[index3] & 0xFF)) << (16 & 31))
                        gx = J.jint(((imageData.data[(((int(index3 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] & 0xFF)) << (8 & 31))
                        bx = ((imageData.data[(((int(index3 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] & 0xFF))
                        if (((rx != 0) or (gx != 0)) or (bx != 0)):
                            imageData.data[index3] = (((int(r) + 0x80) & 0xFF) - 0x80)
                            imageData.data[(((int(index3 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((int(g) + 0x80) & 0xFF) - 0x80)
                            imageData.data[(((int(index3 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((int(b) + 0x80) & 0xFF) - 0x80)
                        index2 = J.jint(index2 + 1)
                index = J.jint(index + 1)

func changeColor_4(unusedOriginalImage, image, imageIndex, basicColor):
    if self.features.isFeature_1(OpenGLFeatureFactory.getInstance_0().OPENGL):
        if (image.getType_0() >= OpenGLESImage.jget_TYPE()):
            var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage_1(image)
            if JThrowable.any_pending and JThrowable.pending != null: return
            openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            openGLESImage.openGLESImageProperties.redf = basicColor.getRedComponent_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            openGLESImage.openGLESImageProperties.greenf = basicColor.getGreenComponent_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            openGLESImage.openGLESImageProperties.bluef = basicColor.getBlueComponent_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var newBufferedImage = null
    if image.isMutable_0():
        var swtImage = image
        newBufferedImage = swtImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var swtImage = image
        newBufferedImage = swtImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var MAX = 255.0
    var r = J.jtofloat((J.jtofloat(basicColor.red)) / MAX)
    var g = J.jtofloat((J.jtofloat(basicColor.green)) / MAX)
    var b = J.jtofloat((J.jtofloat(basicColor.blue)) / MAX)
    var rx = 0
    var gx = 0
    var bx = 0
    var imageData = newBufferedImage.getImageData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (imageData.depth == 24):
        var size = J.jlen(imageData.data)
        if true:
            var index = 0
            while (index < size):
                rx = J.jint(((imageData.data[index] & 0xFF)) << (16 & 31))
                gx = J.jint(((imageData.data[(((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] & 0xFF)) << (8 & 31))
                bx = ((imageData.data[(((int(index + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] & 0xFF))
                rx = J.jd2i(J.jtofloat(rx * r))
                gx = J.jd2i(J.jtofloat(gx * g))
                bx = J.jd2i(J.jtofloat(bx * b))
                imageData.data[index] = (((int(rx) + 0x80) & 0xFF) - 0x80)
                imageData.data[(((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((int(gx) + 0x80) & 0xFF) - 0x80)
                imageData.data[(((int(index + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((int(bx) + 0x80) & 0xFF) - 0x80)
                index = (((int(index + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func setAlpha_4(unusedOriginalImage, image, imageIndex, alphaInt):
    if self.features.isFeature_1(OpenGLFeatureFactory.getInstance_0().OPENGL):
        if (image.getType_0() >= OpenGLESImage.jget_TYPE()):
            var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage_1(image)
            if JThrowable.any_pending and JThrowable.pending != null: return
            openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            openGLESImage.openGLESImageProperties.alphaf = J.jtofloat((J.jtofloat(alphaInt)) / 255.0)
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    setAlphaSWT_2(image, alphaInt)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAlphaSWT_2(image, alphaInt):
    var alpha = (((int(alphaInt) + 0x80) & 0xFF) - 0x80)
    var newBufferedImage = null
    if image.isMutable_0():
        var swtImage = image
        newBufferedImage = swtImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var swtImage = image
        newBufferedImage = swtImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    newBufferedImage.getImageData_0().alpha = alpha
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
                var image = self.imageCopyUtil.createImage_1(originalImage)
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

