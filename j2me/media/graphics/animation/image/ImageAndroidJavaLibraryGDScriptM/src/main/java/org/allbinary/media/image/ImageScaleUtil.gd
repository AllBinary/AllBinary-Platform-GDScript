# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageScaleUtil
extends JObject

const jinterfaces_ImageScaleUtil = " "
const jclassname_ImageScaleUtil = "org.allbinary.media.image.ImageScaleUtil"
var logUtil = null
var commonStrings = null
var anchor = 0
var imageBasicArrayList = null
var scaledImageBasicArrayList = null
var scaleXBasicArrayList = null
var scaleYBasicArrayList = null
static var instance = null
static func jget_instance():
    jclinit_ImageScaleUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageScaleUtil()
    instance = value
    return value

static var jclinitstate_ImageScaleUtil = false
static func jclinit_ImageScaleUtil():
    if jclinitstate_ImageScaleUtil:
        return
    jclinitstate_ImageScaleUtil = true
    instance = ImageScaleUtil.new().jinit_ImageScaleUtil_0()

func jfields_ImageScaleUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.anchor = Anchor.jget_TOP_LEFT()
    self.imageBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.scaledImageBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.scaleXBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.scaleYBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

static func getInstance_0():
    jclinit_ImageScaleUtil()
    return ImageScaleUtil.instance

func jinit_ImageScaleUtil_0():
    jclinit_ImageScaleUtil()
    super.jinit_JObject_0()
    self.jfields_ImageScaleUtil()
    pass
    return self

func createImage2_7(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached):
    return createImage3_8(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true)

func createImage3_8(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, mutable):
    var scaleX = J.jtofloat(scaleNominatorX / scaleDenominatorX)
    var scaleY = J.jtofloat(scaleNominatorY / scaleDenominatorY)
    return createImage_5(imageCache, originalImage, scaleX, scaleY, cached)

func createImage_5(imageCache, originalImage, scaleX, scaleY, cached):
    var originalAndroidImage = originalImage
    var originalBitmap = originalAndroidImage.getBitmap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var width = J.jd2i((J.jtofloat(J.jtofloat(originalBitmap.getWidth_0()) * scaleX)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var height = J.jd2i((J.jtofloat(J.jtofloat(originalBitmap.getHeight_0()) * scaleY)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var index = self.imageBasicArrayList.indexOf_1(originalImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var alreadyAvailable = false
    if (index >= 0):
        var scaleX2Float = self.scaleXBasicArrayList.get_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var scaleX2 = J.d_floatValue_0(scaleX2Float)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var scaleY2Float = self.scaleYBasicArrayList.get_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var scaleY2 = J.d_floatValue_0(scaleY2Float)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if ((scaleX2 == scaleX) and (scaleY2 == scaleY)):
            alreadyAvailable = true
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if alreadyAvailable:
        return self.scaledImageBasicArrayList.get_1(index)
    else:
        var scaledImage = getScaledImage_7(imageCache, originalImage, scaleX, scaleY, width, height, cached)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.imageBasicArrayList.add_1(originalImage)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.scaledImageBasicArrayList.add_1(scaledImage)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.scaleXBasicArrayList.add_1(scaleX)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.scaleYBasicArrayList.add_1(scaleY)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return scaledImage
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getScaledImage_7(imageCache, originalImage, scaleX, scaleY, width, height, cached):
    var image = NullImage.jget_NULL_IMAGE()
    if cached:
        image = imageCache.get_3(getClass_0().getName_0(), width, height)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        image = imageCache.get_3(self.commonStrings.CREATE_IMAGE, width, height)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if image.isMutable_0():
        var matrix = Matrix.new().jinit_Matrix_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        scale_4(image, matrix, scaleX, scaleY)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        image.getGraphics_0().drawImage_4(originalImage, 0, 0, self.anchor)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return image
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Not Mutable"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func scale_4(image, matrix, scaleX, scaleY):
    matrix.setScale_2(scaleX, scaleY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var canvas = (image).getCanvas_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvas.concat_1(matrix)
    if JThrowable.any_pending and JThrowable.pending != null: return

