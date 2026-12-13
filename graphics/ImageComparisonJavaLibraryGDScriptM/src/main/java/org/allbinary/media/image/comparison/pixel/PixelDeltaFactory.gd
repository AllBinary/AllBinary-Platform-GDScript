# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.pixel
class_name PixelDeltaFactory
extends JObject

const jinterfaces_PixelDeltaFactory = " "
const jclassname_PixelDeltaFactory = "org.allbinary.media.image.comparison.pixel.PixelDeltaFactory"
var logUtil = null
static var cacheInterface = null
static func jget_cacheInterface():
    jclinit_PixelDeltaFactory()
    return cacheInterface
static func jset_cacheInterface(value):
    jclinit_PixelDeltaFactory()
    cacheInterface = value
    return value

static var jclinitstate_PixelDeltaFactory = false
static func jclinit_PixelDeltaFactory():
    if jclinitstate_PixelDeltaFactory:
        return
    jclinitstate_PixelDeltaFactory = true
    jstaticinit0()

func jfields_PixelDeltaFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func jstaticinit0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var STATIC_BLOCK = "Static Block"
    var instance = "PixelDeltaFactory"
    while true:
        logUtil.putF_3(commonStrings.START, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        PixelDeltaFactory.cacheInterface = CacheInterfaceFactory.getInstance_2(CacheTypeFactory.getInstance_0().CACHE, CachePolicyFactory.getInstance_0().THIRTY_MINUTES_TEN_THOUSAND_MAX)
        if JThrowable.any_pending and JThrowable.pending != null: break
        logUtil.putF_3(commonStrings.END, instance, STATIC_BLOCK)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        logUtil.put_4(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func jinit_PixelDeltaFactory_0():
    jclinit_PixelDeltaFactory()
    super.jinit_JObject_0()
    self.jfields_PixelDeltaFactory()
    pass
    return self

static func getInstance_4(x, y, rgb1, rgb2):
    jclinit_PixelDeltaFactory()
    var point = PointFactory.getInstance_0().createXY_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var colorDelta = ColorDeltaFactory.getInstance_2(rgb1, rgb2)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pixelDelta = PixelDeltaFactory.cacheInterface.get_1(PixelDelta.getKey_2(point, colorDelta))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (pixelDelta == null):
        pixelDelta = PixelDelta.new().jinit_PixelDelta_2(point, colorDelta)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pixelDelta

