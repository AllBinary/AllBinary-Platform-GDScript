# Generated Code Do Not Modify
# package org.allbinary.graphics.color
class_name ColorCacheFactory
extends JObject

const jinterfaces_ColorCacheFactory = " "
const jclassname_ColorCacheFactory = "org.allbinary.graphics.color.ColorCacheFactory"
static var cacheInterface = null
static func jget_cacheInterface():
    jclinit_ColorCacheFactory()
    return cacheInterface
static func jset_cacheInterface(value):
    jclinit_ColorCacheFactory()
    cacheInterface = value
    return value

static var jclinitstate_ColorCacheFactory = false
static func jclinit_ColorCacheFactory():
    if jclinitstate_ColorCacheFactory:
        return
    jclinitstate_ColorCacheFactory = true
    jstaticinit0()

func jfields_ColorCacheFactory():
    return self

static func jstaticinit0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var STATIC_BLOCK = "Static Block"
    while true:
        logUtil.putF_3(commonStrings.START, J.jclassof("ColorCacheFactory"), STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        ColorCacheFactory.cacheInterface = AutomaticCacheInterfaceFactory.getInstance_3(ColorCacheableFactory.new().jinit_ColorCacheableFactory_0(), CacheTypeFactory.getInstance_0().CACHE, CachePolicyFactory.getInstance_0().THIRTY_MINUTES_TEN_THOUSAND_MAX)
        if JThrowable.any_pending and JThrowable.pending != null: break
        logUtil.putF_3(commonStrings.END, J.jclassof("ColorCacheFactory"), STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        logUtil.put_4(commonStrings.EXCEPTION, J.jclassof("ColorCacheFactory"), STATIC_BLOCK, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func jinit_ColorCacheFactory_0():
    jclinit_ColorCacheFactory()
    super.jinit_JObject_0()
    self.jfields_ColorCacheFactory()
    pass
    return self

static func getInstance_0():
    jclinit_ColorCacheFactory()
    return ColorCacheFactory.cacheInterface

