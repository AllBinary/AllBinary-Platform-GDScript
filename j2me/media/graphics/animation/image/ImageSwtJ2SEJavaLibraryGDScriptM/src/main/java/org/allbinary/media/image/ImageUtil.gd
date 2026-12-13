# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageUtil
extends JObject

const jinterfaces_ImageUtil = " "
const jclassname_ImageUtil = "org.allbinary.media.image.ImageUtil"
var logUtil = null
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
    self.logUtil = LogUtil.getInstance_0()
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
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func create_2(width, height):
    var display = BareMain.jget_shell().getDisplay_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return EclipseImage.new().jinit_EclipseImage_3_EclipseDevice_int_int(display, width, height)

func createBufferedImage_3(bufferedImageArray, percent, scale):
    var size = J.jlen(bufferedImageArray)
    var scaledBufferedImageArray = J.jnewarray(size, null)
    var bufferedImage = null
    var imageData = null
    if true:
        var index = 0
        while (index < size):
            bufferedImage = bufferedImageArray[index]
            imageData = bufferedImage.getImageData_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var newWidth = (J.jdiv((((int(imageData.width * percent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100))
            var newHeight = (J.jdiv((((int(imageData.height * percent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100))
            scaledBufferedImageArray[index] = createBufferedImage5_4(bufferedImage, newWidth, newHeight, scale)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return scaledBufferedImageArray

func createBufferedImage2_3(bufferedImageArray, percent, scale):
    var size = J.jlen(bufferedImageArray)
    var scaledBufferedImageArray = J.jnewarray(size, null)
    var bufferedImage = null
    var imageData = null
    if true:
        var index = 0
        while (index < size):
            bufferedImage = bufferedImageArray[index]
            imageData = bufferedImage.getImageData_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var newWidth = J.jd2i((J.jtofloat(J.jtofloat(imageData.width) * percent)))
            var newHeight = J.jd2i((J.jtofloat(J.jtofloat(imageData.height) * percent)))
            scaledBufferedImageArray[index] = createBufferedImage5_4(bufferedImage, newWidth, newHeight, scale)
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
            scaledBufferedImageArray[index] = createBufferedImage5_4(bufferedImageArray[index], width, height, scale)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return scaledBufferedImageArray

func createBufferedImage4_3(bufferedImage, newWidth, newHeight):
    return createBufferedImage5_4(bufferedImage, newWidth, newHeight, true)

func createBufferedImage5_4(bufferedImage, newWidth, newHeight, scale):
    return createBufferedImage6_5(bufferedImage, newWidth, newHeight, scale, false)

func createBufferedImage6_5(bufferedImage, newWidth, newHeight, scale, allowTranslate):
    var imageData = bufferedImage.getImageData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var width = J.jtofloat(imageData.width)
    var height = J.jtofloat(imageData.height)
    var d_newWidth = J.jtofloat(newWidth)
    var d_newHeight = J.jtofloat(newHeight)
    var widthRatio = J.jtofloat(d_newWidth / width)
    var heightRatio = J.jtofloat(d_newHeight / height)
    var ratioX = 1.0
    var ratioY = 1.0
    if scale:
        ratioX = widthRatio
        ratioY = heightRatio
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().appendfloat_1(width).append_1(self.commonSeps.FORWARD_SLASH).appendfloat_1(height).append_1(self.commonSeps.COLON).appendint_1(newWidth).append_1(self.commonSeps.FORWARD_SLASH).appendint_1(newHeight).append_1(self.commonSeps.COLON).appendfloat_1(widthRatio).append_1(self.commonSeps.FORWARD_SLASH).appendfloat_1(heightRatio)), self, self.CREATE_BUFFERED_IMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var dx = 0.0
    var dy = 0.0
    if ((not scale) and allowTranslate):
        dx = J.jtofloat((J.jtofloat(J.jtofloat(newWidth) - width)) / 2.0)
        dy = J.jtofloat((J.jtofloat(J.jtofloat(newHeight) - height)) / 2.0)
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Translate dx: ").appendfloat_1(dx).append_1(" dy: ").appendfloat_1(dy)), self, self.CREATE_BUFFERED_IMAGE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newBufferedImage = EclipseImage.new().jinit_EclipseImage_3_EclipseDevice_int_int(BareMain.jget_shell().getDisplay_0(), newWidth, newHeight)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gc = EclipseGC.new().jinit_EclipseGC_1(newBufferedImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var affineTransform = EclipseTransform.new().jinit_EclipseTransform_1(gc.getDevice_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    affineTransform.scale_2(ratioX, ratioY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    affineTransform.translate_2(dx, dy)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gc.setTransform_1(affineTransform)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gc.setAntialias_1(EclipseSWT.jget_ON())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gc.setInterpolation_1(EclipseSWT.jget_HIGH())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gc.drawImage_9(bufferedImage, 0, 0, bufferedImage.getBounds_0().width, bufferedImage.getBounds_0().height, 0, 0, newWidth, newHeight)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gc.dispose_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newBufferedImage

func drawTransformedImage_6(image, parent, dx, dy, width, height):
    var imageCanvas = EclipseCanvas.new().jinit_EclipseCanvas_2(parent, EclipseSWT.jget_NONE())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    imageCanvas.addPaintListener_1(ImageUtil.JAnon1.jnew(self, dx, dy, image, width, height).jinit_EclipsePaintListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return imageCanvas

func toString_1(bufferedImage):
    var commonLabels = CommonLabels.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var imageData = bufferedImage.getImageData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" org.eclipse.swt.graphics.Image: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonLabels.WIDTH_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(imageData.width)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonLabels.HEIGHT_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(imageData.height)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Type: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(imageData.type)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

class JAnon1 extends EclipsePaintListener:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    var dx = null
    var dy = null
    var image = null
    var width = null
    var height = null
    static func jnew(o, dx, dy, image, width, height):
        var r = JAnon1.new()
        r.jouter = o
        r.dx = dx
        r.dy = dy
        r.image = image
        r.width = width
        r.height = height
        return r
    func jfields_JAnon1():
        return self
    
    func paintControl_1(event):
        var gc = event.gc
        var affineTransform = EclipseTransform.new().jinit_EclipseTransform_1(gc.getDevice_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        affineTransform.translate_2(dx, dy)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gc.setAntialias_1(EclipseSWT.jget_ON())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gc.setInterpolation_1(EclipseSWT.jget_HIGH())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gc.drawImage_9(image, 0, 0, image.getBounds_0().width, image.getBounds_0().height, 0, 0, width, height)
        if JThrowable.any_pending and JThrowable.pending != null: return

