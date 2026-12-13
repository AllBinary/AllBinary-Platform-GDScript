# Generated Code Do Not Modify
# package org.allbinary.graphics
class_name OpenGLBitmap
extends PlatformBitmapBase

const jinterfaces_OpenGLBitmap = " "
const jclassname_OpenGLBitmap = "org.allbinary.graphics.OpenGLBitmap"
var bitmap = null

func jfields_OpenGLBitmap():
    return self

func jinit_OpenGLBitmap_1(bitmap):
    super.jinit_PlatformBitmapBase_0()
    self.jfields_OpenGLBitmap()
    self.bitmap = bitmap
    return self

func getPixels_7(pixels, offset, stride, x, y, width, height):
    self.bitmap.getPixels_7(pixels, offset, stride, x, y, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPixels_7(pixels, offset, stride, x, y, width, height):
    self.bitmap.setPixels_7(pixels, offset, stride, x, y, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getWidth_0():
    return self.bitmap.getWidth_0()

func getHeight_0():
    return self.bitmap.getHeight_0()

func recycle_0():
    self.bitmap.recycle_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

