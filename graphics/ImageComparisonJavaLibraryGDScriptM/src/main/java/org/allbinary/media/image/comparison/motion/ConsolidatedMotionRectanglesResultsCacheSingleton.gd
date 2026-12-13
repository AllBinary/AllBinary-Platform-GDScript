# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name ConsolidatedMotionRectanglesResultsCacheSingleton
extends JObject

const jinterfaces_ConsolidatedMotionRectanglesResultsCacheSingleton = " "
const jclassname_ConsolidatedMotionRectanglesResultsCacheSingleton = "org.allbinary.media.image.comparison.motion.ConsolidatedMotionRectanglesResultsCacheSingleton"
var logUtil = null
static var cacheInterface = null
static func jget_cacheInterface():
    jclinit_ConsolidatedMotionRectanglesResultsCacheSingleton()
    return cacheInterface
static func jset_cacheInterface(value):
    jclinit_ConsolidatedMotionRectanglesResultsCacheSingleton()
    cacheInterface = value
    return value

static var jclinitstate_ConsolidatedMotionRectanglesResultsCacheSingleton = false
static func jclinit_ConsolidatedMotionRectanglesResultsCacheSingleton():
    if jclinitstate_ConsolidatedMotionRectanglesResultsCacheSingleton:
        return
    jclinitstate_ConsolidatedMotionRectanglesResultsCacheSingleton = true
    jstaticinit0()

func jfields_ConsolidatedMotionRectanglesResultsCacheSingleton():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func jstaticinit0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var STATIC_BLOCK = "Static Block"
    var instance = "MotionRectanglesResultsCacheSingleton"
    while true:
        logUtil.putF_3(commonStrings.START, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface = CacheInterfaceFactory.getInstance_2(CacheTypeFactory.getInstance_0().CACHE, CachePolicyFactory.getInstance_0().ONE_MINUTE_FIVE_MAX)
        if JThrowable.any_pending and JThrowable.pending != null: break
        logUtil.putF_3(commonStrings.END, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        logUtil.put_4(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func jinit_ConsolidatedMotionRectanglesResultsCacheSingleton_0():
    jclinit_ConsolidatedMotionRectanglesResultsCacheSingleton()
    super.jinit_JObject_0()
    self.jfields_ConsolidatedMotionRectanglesResultsCacheSingleton()
    pass
    return self

static func getInstance_0():
    jclinit_ConsolidatedMotionRectanglesResultsCacheSingleton()
    return ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface

