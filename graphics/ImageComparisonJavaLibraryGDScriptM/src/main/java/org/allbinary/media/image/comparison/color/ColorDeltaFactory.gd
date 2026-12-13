# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.color
class_name ColorDeltaFactory
extends JObject

const jinterfaces_ColorDeltaFactory = " "
const jclassname_ColorDeltaFactory = "org.allbinary.media.image.comparison.color.ColorDeltaFactory"
var logUtil = null
static var cacheInterface = null
static func jget_cacheInterface():
    jclinit_ColorDeltaFactory()
    return cacheInterface
static func jset_cacheInterface(value):
    jclinit_ColorDeltaFactory()
    cacheInterface = value
    return value

static var jclinitstate_ColorDeltaFactory = false
static func jclinit_ColorDeltaFactory():
    if jclinitstate_ColorDeltaFactory:
        return
    jclinitstate_ColorDeltaFactory = true
    jstaticinit0()

func jfields_ColorDeltaFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func jstaticinit0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var STATIC_BLOCK = "Static Block"
    var instance = "ColorDeltaFactory"
    while true:
        logUtil.putF_3(commonStrings.START, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        ColorDeltaFactory.cacheInterface = CacheInterfaceFactory.getInstance_2(CacheTypeFactory.getInstance_0().CACHE, CachePolicyFactory.getInstance_0().THIRTY_MINUTES_TEN_THOUSAND_MAX)
        if JThrowable.any_pending and JThrowable.pending != null: break
        logUtil.putF_3(commonStrings.END, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        logUtil.put_4(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func jinit_ColorDeltaFactory_0():
    jclinit_ColorDeltaFactory()
    super.jinit_JObject_0()
    self.jfields_ColorDeltaFactory()
    pass
    return self

static func getInstance_2(rgb1, rgb2):
    jclinit_ColorDeltaFactory()
    var colorDelta = ColorDeltaFactory.cacheInterface.get_1(ColorDelta.getKey_2(rgb1, rgb2))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (colorDelta == null):
        colorDelta = ColorDelta.new().jinit_ColorDelta_2(rgb1, rgb2)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return colorDelta

