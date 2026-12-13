# Generated Code Do Not Modify
# package org.allbinary.graphics
class_name OpenGLBitmap
extends PlatformBitmapBase

const jinterfaces_OpenGLBitmap = " "
const jclassname_OpenGLBitmap = "org.allbinary.graphics.OpenGLBitmap"
var image = null

func jfields_OpenGLBitmap():
    return self

func jinit_OpenGLBitmap_1(bitmap):
    super.jinit_PlatformBitmapBase_0()
    self.jfields_OpenGLBitmap()
    self.image = bitmap
    return self

func getImage_0():
    return self.image

func getDepth_0():
    if self.image.isMutable_0():
        var mutableImage = self.image
        return mutableImage.getDepth_0()
    else:
        var immutableImage = self.image
        return immutableImage.getDepth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func getPixels_7(pixels, offset, stride, x, y, width, height):
    if self.image.isMutable_0():
        var mutableImage = self.image
        mutableImage.getRGB_7(pixels, offset, stride, x, y, width, height)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var immutableImage = self.image
        immutableImage.getRGB_7(pixels, offset, stride, x, y, width, height)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPixels_7(pixels, offset, stride, x, y, width, height):
    self.image.setRGB2_7(pixels, offset, height, x, y, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getWidth_0():
    return self.image.getWidth_0()

func getHeight_0():
    return self.image.getHeight_0()

func recycle_0():
    DisposalUtil.getInstance_0().disposeImage_1(self.image)
    if JThrowable.any_pending and JThrowable.pending != null: return

