# Generated Code Do Not Modify
# package org.allbinary.media.image.cache
class_name BufferedImagePoolSingleton
extends JObject

const jinterfaces_BufferedImagePoolSingleton = " "
const jclassname_BufferedImagePoolSingleton = "org.allbinary.media.image.cache.BufferedImagePoolSingleton"
static var poolInterface = null
static func jget_poolInterface():
    jclinit_BufferedImagePoolSingleton()
    return poolInterface
static func jset_poolInterface(value):
    jclinit_BufferedImagePoolSingleton()
    poolInterface = value
    return value

static var jclinitstate_BufferedImagePoolSingleton = false
static func jclinit_BufferedImagePoolSingleton():
    if jclinitstate_BufferedImagePoolSingleton:
        return
    jclinitstate_BufferedImagePoolSingleton = true
    jstaticinit0()

func jfields_BufferedImagePoolSingleton():
    return self

static func jstaticinit0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var STATIC_BLOCK = "Static Block"
    var instance = "BufferedImagePoolSingleton"
    while true:
        logUtil.putF_3(commonStrings.START, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        BufferedImagePoolSingleton.poolInterface = PoolInterfaceFactory.getInstance_3(BufferedImageCacheableFactory.new().jinit_BufferedImageCacheableFactory_0(), PoolTypeFactory.getInstance_0().VECTOR_POOL, CachePolicyFactory.getInstance_0().MAX_TIME_THOUSAND_MAX)
        if JThrowable.any_pending and JThrowable.pending != null: break
        logUtil.putF_3(commonStrings.END, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        logUtil.put_4(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func jinit_BufferedImagePoolSingleton_0():
    jclinit_BufferedImagePoolSingleton()
    super.jinit_JObject_0()
    self.jfields_BufferedImagePoolSingleton()
    pass
    return self

static func getInstance_0():
    jclinit_BufferedImagePoolSingleton()
    return BufferedImagePoolSingleton.poolInterface

