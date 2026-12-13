# Generated Code Do Not Modify
# package org.allbinary.media.image.cache
class_name BufferedImageCacheable
extends JObject

const jinterfaces_BufferedImageCacheable = " CacheableInterface "
const jclassname_BufferedImageCacheable = "org.allbinary.media.image.cache.BufferedImageCacheable"
var key = null
var bufferedImage = null

func jfields_BufferedImageCacheable():
    return self

func jinit_BufferedImageCacheable_1(key):
    super.jinit_JObject_0()
    self.jfields_BufferedImageCacheable()
    self.key = key
    setBufferedImage_1(BufferedImage.new().jinit_BufferedImage_3(key.getWidth_0(), key.getHeight_0(), key.getType_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getKey_0():
    return self.key

func getBufferedImage_0():
    return self.bufferedImage

func setBufferedImage_1(bufferedImage):
    self.bufferedImage = bufferedImage

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getClass_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(getKey_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

