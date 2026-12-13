# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageModifierUtil
extends JObject

const jinterfaces_ImageModifierUtil = " "
const jclassname_ImageModifierUtil = "org.allbinary.media.image.ImageModifierUtil"
var logUtil = null
var commonStrings = null
var resourceCallbackStrings = null
var playnUtil = null
var alphaArray = null

func jfields_ImageModifierUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.resourceCallbackStrings = ResourceCallbackStrings.getInstance_0()
    self.playnUtil = HTMLPlaynUtil.getInstance_0()
    return self

func jinit_ImageModifierUtil_0():
    super.jinit_JObject_0()
    self.jfields_ImageModifierUtil()
    return self

static func getInstanceOrCreate_0():
    return ImageModifierUtil.new().jinit_ImageModifierUtil_0()

func setColor_4(unusedOriginalImage, image, imageIndex, basicColor):
    pass

func changeColor_4(unusedOriginalImage, image, imageIndex, basicColor):
    pass

func setAlpha_4(originalImage, image, imageIndex, alpha):
    var alphaF = J.jtofloat(alpha)
    var alphaFloat = J.jtofloat(alphaF / 255.0)
    setAlphaF_4(originalImage, image, imageIndex, alphaFloat)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAlphaF_4(originalImage, image, imageIndex, alpha):
    if self.alphaArray[imageIndex]:
        self.alphaArray[imageIndex] = false
        setAlpha2_4(originalImage, image, imageIndex, alpha)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAlpha2_4(originalImage, image, imageIndex, alpha):
    var htmlImage = image
    var canvasImage = htmlImage.getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var originalPlaynImage = (originalImage).getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var canvas = self.playnUtil.getCanvas_1(canvasImage)
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvas.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvas.setAlpha_1(alpha)
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvas.draw_3(originalPlaynImage, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAlpha3_2(image, alpha):
    var alphaF = alpha
    var alphaFloat = J.jtofloat(alphaF / 255.0)
    var htmlImage = image
    var canvasImage = htmlImage.getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var canvas = self.playnUtil.getCanvas_1(canvasImage)
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvas.setAlpha_1(alphaFloat)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getImageArray_1(originalImageArray):
    var size = J.jlen(originalImageArray)
    self.alphaArray = J.jnewarray(size, false)
    var imageArray = J.jnewarray(size, null)
    if true:
        var index = 0
        while (index < size):
            imageArray[index] = originalImageArray[index]
            handleImage_3(imageArray, index, originalImageArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return imageArray

func handleImage_3(imageArray, index, image):
    var image3 = (image).getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (image3 != null):
        if ((image3.isReady_0() or ((image3.width_0() + image3.height_0()) <= 0)) or J.jsame(image.getName_0(), self.resourceCallbackStrings.FROM_DATA)):
            copy_4(imageArray, index, image, image3)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            var callback = ImageCopyCallback.jnew(self).jinit_ImageCopyCallback_5(self, imageArray, index, image, image3)
            if JThrowable.any_pending and JThrowable.pending != null: return
            image3.addCallback_1(callback)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3((self.resourceCallbackStrings.NULL + image.isMutable_0()), self, self.resourceCallbackStrings.HANDLE_IMAGE)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func copy_4(imageArray, index, image, image3):
    while true:
        var image2 = JImage.createImageWH_2(J.jd2i(image3.width_0()), J.jd2i(image3.height_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var graphics = image2.getGraphics_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        graphics.drawImage_4(image, 0, 0, Anchor.jget_TOP_LEFT())
        if JThrowable.any_pending and JThrowable.pending != null: break
        imageArray[index] = image2
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.putF_3((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstr(self.resourceCallbackStrings.DONE)), self, self.resourceCallbackStrings.HANDLE_IMAGE)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func reset_0():
    var size = J.jlen(self.alphaArray)
    if true:
        var index = 0
        while (index < size):
            self.alphaArray[index] = true
            index = J.jint(index + 1)
class ImageCopyCallback extends JObject:
    const jinterfaces_ImageCopyCallback = " PlaynCallback "
    const jclassname_ImageCopyCallback = "org.allbinary.media.image.ImageCopyCallback"
    var jouter = null
    static func jnew(o):
        var r = ImageCopyCallback.new()
        r.jouter = o
        return r
    var imageModifierUtil = null
    var imageArray = null
    var index = 0
    var image = null
    var image3 = null
    
    func jfields_ImageCopyCallback():
        return self
    
    func jinit_ImageCopyCallback_5(imageModifierUtil, imageArray, index, image, image3):
        super.jinit_JObject_0()
        self.jfields_ImageCopyCallback()
        self.imageModifierUtil = imageModifierUtil
        self.imageArray = imageArray
        self.index = index
        self.image = image
        self.image3 = image3
        return self
    
    func onSuccess_1(resource):
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var resourceCallbackStrings = self.imageModifierUtil.resourceCallbackStrings
        logUtil.putF_3((J.jstr(resourceCallbackStrings.DONE) + J.jstrs(self.image.getName_0())), self, resourceCallbackStrings.HANDLE_IMAGE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.imageModifierUtil.copy_4(self.imageArray, self.index, self.image, self.image3)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func onFailure_1(e):
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var resourceCallbackStrings = self.imageModifierUtil.resourceCallbackStrings
        logUtil.put_4(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.imageModifierUtil.commonStrings.EXCEPTION_LABEL).append_1(resourceCallbackStrings.ERROR).append_1(self.image.getName_0())), self, resourceCallbackStrings.HANDLE_IMAGE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return

