# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
class_name ImageComparisonResultCacheSingleton
extends JObject

const jinterfaces_ImageComparisonResultCacheSingleton = " "
const jclassname_ImageComparisonResultCacheSingleton = "org.allbinary.media.image.comparison.ImageComparisonResultCacheSingleton"
var logUtil = null
static var cacheInterface = null
static func jget_cacheInterface():
    jclinit_ImageComparisonResultCacheSingleton()
    return cacheInterface
static func jset_cacheInterface(value):
    jclinit_ImageComparisonResultCacheSingleton()
    cacheInterface = value
    return value

static var jclinitstate_ImageComparisonResultCacheSingleton = false
static func jclinit_ImageComparisonResultCacheSingleton():
    if jclinitstate_ImageComparisonResultCacheSingleton:
        return
    jclinitstate_ImageComparisonResultCacheSingleton = true
    jstaticinit0()

func jfields_ImageComparisonResultCacheSingleton():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func jstaticinit0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var STATIC_BLOCK = "Static Block"
    var instance = "ImageComparisonCacheSingleton"
    while true:
        logUtil.putF_3(commonStrings.START, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageComparisonResultCacheSingleton.cacheInterface = CacheInterfaceFactory.getInstance_2(CacheTypeFactory.getInstance_0().CACHE, CachePolicyFactory.getInstance_0().ONE_MINUTE_FIVE_MAX)
        if JThrowable.any_pending and JThrowable.pending != null: break
        logUtil.putF_3(commonStrings.END, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        logUtil.put_4(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func jinit_ImageComparisonResultCacheSingleton_0():
    jclinit_ImageComparisonResultCacheSingleton()
    super.jinit_JObject_0()
    self.jfields_ImageComparisonResultCacheSingleton()
    pass
    return self

static func getInstance_0():
    jclinit_ImageComparisonResultCacheSingleton()
    return ImageComparisonResultCacheSingleton.cacheInterface

