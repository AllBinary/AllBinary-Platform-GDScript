# Generated Code Do Not Modify
# package org.allbinary.media.image.io
class_name IIOImageCacheable
extends JObject

const jinterfaces_IIOImageCacheable = " CacheableInterface "
const jclassname_IIOImageCacheable = "org.allbinary.media.image.io.IIOImageCacheable"
var key = null
var iioImage = null

func jfields_IIOImageCacheable():
    return self

func jinit_IIOImageCacheable_1(key):
    super.jinit_JObject_0()
    self.jfields_IIOImageCacheable()
    self.key = key
    return self

func getKey_0():
    return self.key

func setBufferedImage_1(bufferedImage):
    setIioImage_1(IIOImage.new().jinit_IIOImage_3(bufferedImage, null, null))
    if JThrowable.any_pending and JThrowable.pending != null: return

func getIioImage_0():
    return self.iioImage

func setIioImage_1(iioImage):
    self.iioImage = iioImage

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getClass_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Reusable IIOImage")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

