# Generated Code Do Not Modify
# package org.allbinary.media.image.cache
class_name BufferedImageFrameCacheable
extends JObject

const jinterfaces_BufferedImageFrameCacheable = " CacheableInterface "
const jclassname_BufferedImageFrameCacheable = "org.allbinary.media.image.cache.BufferedImageFrameCacheable"
var frame = null
var bufferedImage = null

func jfields_BufferedImageFrameCacheable():
    return self

func jinit_BufferedImageFrameCacheable_2(bufferedImage, frame):
    super.jinit_JObject_0()
    self.jfields_BufferedImageFrameCacheable()
    self.frame = frame
    setBufferedImage_1(bufferedImage)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getKey_0():
    return self.frame

func getBufferedImage_0():
    return self.bufferedImage

func setBufferedImage_1(bufferedImage):
    self.bufferedImage = bufferedImage

func getFrame_0():
    return self.frame

func setFrame_1(frame):
    self.frame = frame

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getClass_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Frame: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1(getFrame_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

