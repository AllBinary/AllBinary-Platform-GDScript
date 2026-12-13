# Generated Code Do Not Modify
# package org.allbinary.media.image.cache
class_name BufferedImageInfoFactory
extends JObject

const jinterfaces_BufferedImageInfoFactory = " "
const jclassname_BufferedImageInfoFactory = "org.allbinary.media.image.cache.BufferedImageInfoFactory"
static var hashMap = null
static func jget_hashMap():
    jclinit_BufferedImageInfoFactory()
    return hashMap
static func jset_hashMap(value):
    jclinit_BufferedImageInfoFactory()
    hashMap = value
    return value

static var jclinitstate_BufferedImageInfoFactory = false
static func jclinit_BufferedImageInfoFactory():
    if jclinitstate_BufferedImageInfoFactory:
        return
    jclinitstate_BufferedImageInfoFactory = true
    hashMap = StdUtil.getInstance_0().createHashMap_0()

func jfields_BufferedImageInfoFactory():
    return self

func jinit_BufferedImageInfoFactory_0():
    jclinit_BufferedImageInfoFactory()
    super.jinit_JObject_0()
    self.jfields_BufferedImageInfoFactory()
    pass
    return self

static func getInstance_3(width, height, type):
    jclinit_BufferedImageInfoFactory()
    var stringbuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringbuffer.appendint_1(width)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringbuffer.appendint_1(height)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringbuffer.appendint_1(type)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var key = J.d_toString_0(stringbuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var bufferedImageInfo = BufferedImageInfoFactory.hashMap.get_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (bufferedImageInfo == null):
        bufferedImageInfo = BufferedImageInfo.new().jinit_BufferedImageInfo_3(width, height, type)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        BufferedImageInfoFactory.hashMap.put_2(key, bufferedImageInfo)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImageInfo

