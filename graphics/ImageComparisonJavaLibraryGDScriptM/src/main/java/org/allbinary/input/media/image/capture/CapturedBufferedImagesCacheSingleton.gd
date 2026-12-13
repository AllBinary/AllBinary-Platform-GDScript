# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
class_name CapturedBufferedImagesCacheSingleton
extends JObject

const jinterfaces_CapturedBufferedImagesCacheSingleton = " "
const jclassname_CapturedBufferedImagesCacheSingleton = "org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton"
var logUtil = null
static var cacheInterface = null
static func jget_cacheInterface():
    jclinit_CapturedBufferedImagesCacheSingleton()
    return cacheInterface
static func jset_cacheInterface(value):
    jclinit_CapturedBufferedImagesCacheSingleton()
    cacheInterface = value
    return value

static var jclinitstate_CapturedBufferedImagesCacheSingleton = false
static func jclinit_CapturedBufferedImagesCacheSingleton():
    if jclinitstate_CapturedBufferedImagesCacheSingleton:
        return
    jclinitstate_CapturedBufferedImagesCacheSingleton = true
    jstaticinit0()

func jfields_CapturedBufferedImagesCacheSingleton():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CapturedBufferedImagesCacheSingleton_0():
    jclinit_CapturedBufferedImagesCacheSingleton()
    super.jinit_JObject_0()
    self.jfields_CapturedBufferedImagesCacheSingleton()
    pass
    return self

static func getInstance_0():
    jclinit_CapturedBufferedImagesCacheSingleton()
    return CapturedBufferedImagesCacheSingleton.cacheInterface

static func jstaticinit0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var STATIC_BLOCK = "Static Block"
    var instance = "CapturedBufferedImagesCacheSingleton"
    while true:
        logUtil.putF_3(commonStrings.START, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        CapturedBufferedImagesCacheSingleton.cacheInterface = CacheInterfaceFactory.getInstance_2((CacheTypeFactory.getInstance_0().SET), (CachePolicyFactory.getInstance_0().ONE_MINUTE_FIVE_MAX))
        if JThrowable.any_pending and JThrowable.pending != null: break
        logUtil.putF_3(commonStrings.END, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        logUtil.put_4(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

