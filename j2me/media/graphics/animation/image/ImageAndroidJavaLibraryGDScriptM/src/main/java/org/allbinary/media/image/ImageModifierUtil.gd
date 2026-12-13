# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageModifierUtil
extends JObject

const jinterfaces_ImageModifierUtil = " "
const jclassname_ImageModifierUtil = "org.allbinary.media.image.ImageModifierUtil"
var paint = null

func jfields_ImageModifierUtil():
    self.paint = Paint.new().jinit_Paint_1(Paint.ANTI_ALIAS_FLAG)
    return self

func jinit_ImageModifierUtil_0():
    super.jinit_JObject_0()
    self.jfields_ImageModifierUtil()
    return self

static func getInstanceOrCreate_0():
    return ImageModifierUtil.new().jinit_ImageModifierUtil_0()

func setColor_4(unusedOriginalImage, image, imageIndex, basicColor):
    self.paint.setColorFilter_1(PorterDuffColorFilter.new().jinit_PorterDuffColorFilter_2(basicColor.intValue_0(), PorterDuff.Mode.SRC_IN))
    if JThrowable.any_pending and JThrowable.pending != null: return

func changeColor_4(unusedOriginalImage, image, imageIndex, basicColor):
    self.paint.setColorFilter_1(PorterDuffColorFilter.new().jinit_PorterDuffColorFilter_2(basicColor.intValue_0(), PorterDuff.Mode.SRC_IN))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAlpha_4(originalImage, image, imageIndex, alphaInt):
    if (alphaInt != self.paint.getAlpha_0()):
        self.paint.setAlpha_1(alphaInt)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getImageArray_1(originalImageArray):
    return originalImageArray

func handleImage_3(imageArray, index, image):
    pass

func reset_0():
    pass

