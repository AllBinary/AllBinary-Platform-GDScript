# Generated Code Do Not Modify
# package org.allbinary.image
class_name ImageCache
extends ImageCacheBase

const jinterfaces_ImageCache = " "
const jclassname_ImageCache = "org.allbinary.image.ImageCache"
var logUtil_ImageCache = null
var commonStrings = null
var systemWrapper = null
var tsUtil = null
static var NULL_IMAGE_CACHE = null
static func jget_NULL_IMAGE_CACHE():
    jclinit_ImageCache()
    return NULL_IMAGE_CACHE
static func jset_NULL_IMAGE_CACHE(value):
    jclinit_ImageCache()
    NULL_IMAGE_CACHE = value
    return value

static var jclinitstate_ImageCache = false
static func jclinit_ImageCache():
    if jclinitstate_ImageCache:
        return
    jclinitstate_ImageCache = true
    NULL_IMAGE_CACHE = ImageCache.new().jinit_ImageCache_0()

func jfields_ImageCache():
    self.logUtil_ImageCache = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.systemWrapper = ABSystemWrapper.getInstance_0()
    self.tsUtil = TsUtil.getInstance_0()
    return self

func jinit_ImageCache_0():
    jclinit_ImageCache()
    super.jinit_ImageCacheBase_0()
    self.jfields_ImageCache()
    pass
    return self

func get_3(caller, width, height):
    var foundIndex = getIndexWH_2(width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var image = getFromAvailable_3(foundIndex, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(image, NullImage.jget_NULL_IMAGE()):
        self.volume = (self.volume + (((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if (self.volume > 32000):
            self.tsUtil.gc_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.volume = 0
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        image = createImage_3(caller, width, height)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (foundIndex == (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            foundIndex = self.nextIndex
            self.widths[self.nextIndex] = width
            self.heights[self.nextIndex] = height
            self.nextIndex = self.nextIndex + 1
        self.listOfList[foundIndex].add_1(image)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

func get_1(key):
    var resourceUtil = ResourceUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var resourceId = resourceUtil.getResourceId_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var image = getImage_1(resourceId)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(image, NullImage.jget_NULL_IMAGE()):
        var inputStream = null
        while true:
            self.logUtil_ImageCache.putF_3(Memory.getInfo_0(), self, self.commonStrings.GET)
            if JThrowable.any_pending and JThrowable.pending != null: break
            image = createImage_2(key, inputStream)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil_ImageCache.put_4("Exception: Trying Again After GC", self, self.commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil_ImageCache.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("InputStream: ").append_1(J.d_toString_0(inputStream))), self, self.commonStrings.GET)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.tsUtil.gc_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.tsUtil.gc_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil_ImageCache.putF_3(Memory.getInfo_0(), self, self.commonStrings.GET)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            JThread.sleep_1(100)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            image = createImage_2(key, inputStream)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.hashtable.put_2(resourceId, image)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

func getIndex_1(key):
    var gdResources = GDResources.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var resourceStringArray = gdResources.resourceStringArray
    var size = J.jlen(resourceStringArray)
    if true:
        var index = 0
        while (index < size):
            if J.jsame(resourceStringArray[index], key):
                return index
            index = J.jint(index + 1)
    self.logUtil_ImageCache.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("unable to find key: ").append_1(StringUtil.getInstance_0().toString_1(key))), self, self.commonStrings.RUN)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func createImage_2(key, inputStream):
    return JImage.createImageLater_3(key, (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func isLazy_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

