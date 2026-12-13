# Generated Code Do Not Modify
# package org.allbinary.image
class_name ImageCache
extends ImageCacheBase

const jinterfaces_ImageCache = " "
const jclassname_ImageCache = "org.allbinary.image.ImageCache"
var tsUtil = null
var concurrentImageLoadingProcessor = null
var commonStrings = null
var commonSeps = null
var resourceUtil = null
var gameGlobalsFactory = null
var gdResources = null
var loadNowList = null
var loadSoonList = null
var loadList = null
var loadAfterList = null
var lock = null
var firstTime = true
var totalLoaded = 0
var progressEnded = false
var hasAnyLazyAnimationFactories = false
var processor = null
var endProcessor = null
var LOAD_IMAGE_FOR_ANIMATION = "Load Image Animation"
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
    self.tsUtil = TsUtil.getInstance_0()
    self.concurrentImageLoadingProcessor = ConcurrentImageLoadingProcessor.new().jinit_ConcurrentImageLoadingProcessor_1(self)
    self.commonStrings = CommonStrings.getInstance_0()
    self.commonSeps = CommonSeps.getInstance_0()
    self.resourceUtil = ResourceUtil.getInstance_0()
    self.gameGlobalsFactory = GameGlobalsFactory.getInstance_0()
    self.gdResources = GDResources.getInstance_0()
    self.loadNowList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.loadSoonList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.loadList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.loadAfterList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.lock = SynchObject.new().jinit_SynchObject_0()
    self.processor = FirstProcessor.jnew(self).jinit_FirstProcessor_0()
    self.endProcessor = Processor.getInstance_0()
    return self

func jinit_ImageCache_0():
    jclinit_ImageCache()
    super.jinit_ImageCacheBase_0()
    self.jfields_ImageCache()
    pass
    return self

func firstProcess_0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var isHTML = J2MEUtil.isHTML_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if isHTML:
        self.processor = Processor.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.endProcessor = HTMLEndProcessor.jnew(self).jinit_HTMLEndProcessor_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.processor = NotHTMLProcessor.jnew(self).jinit_NotHTMLProcessor_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.endProcessor = NotHTMLEndProcessor.jnew(self).jinit_NotHTMLEndProcessor_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            runTask_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.putF_3(self.commonStrings.EXCEPTION, self, self.commonStrings.END_METHOD_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addListener_1(renderer):
    pass

func waitForLoadNow_0():
    if self.firstTime:
        var abToGBUtil = ABToGBUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var abCanvas = abToGBUtil.abCanvas
        while ((self.loadNowList.isEmpty_0() and (((not abCanvas.isInitialized_0()) or ((abCanvas.isInitialized_0() and self.hasAnyLazyAnimationFactories))))) and (not self.progressEnded)):
            JThread.sleep_1(120)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.firstTime = false
    if JThrowable.any_pending and JThrowable.pending != null: return

func loadImageForAnimation_0():
    var lazyImageRotationAnimation = null
    if true:
        var jguardN98332 = JMonitor.acquire(self.lock)
        if self.loadNowList.isEmpty_0():
            self.endProcessor.process_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if self.loadSoonList.isEmpty_0():
                if self.loadAfterList.isEmpty_0():
                    if self.firstTime:
                        pass
                    elif self.gameGlobalsFactory.newCanvas:
                        pass
                    else:
                        loadNextImage_0()
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    return
                else:
                    lazyImageRotationAnimation = self.loadAfterList.get_1(0)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if loadImageForLazyAnimation_1(lazyImageRotationAnimation):
                        self.loadAfterList.remove_1(lazyImageRotationAnimation)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                lazyImageRotationAnimation = self.loadSoonList.get_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if loadImageForLazyAnimation_1(lazyImageRotationAnimation):
                    self.loadSoonList.remove_1(lazyImageRotationAnimation)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
        lazyImageRotationAnimation = self.loadNowList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        jguardN98332.release()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if loadImageForLazyAnimation_1(lazyImageRotationAnimation):
        if true:
            var jguardN98902 = JMonitor.acquire(self.lock)
            self.loadNowList.remove_1(lazyImageRotationAnimation)
            if JThrowable.any_pending and JThrowable.pending != null: return
            jguardN98902.release()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (lazyImageRotationAnimation.layoutIndex != 0):
            var list = getAssociated_1(lazyImageRotationAnimation)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if true:
                var jguardN99051 = JMonitor.acquire(self.lock)
                var size = list.size_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (size > 0):
                    self.loadSoonList.addAllList_1(list)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                jguardN99051.release()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var progressCanvas = ProgressCanvasFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var isHTML = J2MEUtil.isHTML_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (self.loadNowList.isEmpty_0() and (((not isHTML) or self.firstTime))):
            progressCanvas.endFromInitialLazyLoadingComplete_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            if (J.jrem(self.totalLoaded, 10) == 0):
                progressCanvas.addNormalPortion_2(1, self.LOAD_IMAGE_FOR_ANIMATION)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func loadImages_0():
    while ((not self.loadList.isEmpty_0()) or (not self.loadNowList.isEmpty_0())):
        loadImageForAnimations_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        loadNextImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func loadImageForAnimations_0():
    while (not self.loadNowList.isEmpty_0()):
        loadImageForAnimation_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func loadRemainingAnimations_0():
    while ((not self.loadAfterList.isEmpty_0()) or (not self.loadNowList.isEmpty_0())):
        while (not self.loadNowList.isEmpty_0()):
            loadImageForAnimation_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var lazyImageRotationAnimation = null
        if true:
            var jguardN99828 = JMonitor.acquire(self.lock)
            if (not self.loadAfterList.isEmpty_0()):
                lazyImageRotationAnimation = self.loadAfterList.removeAt_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            jguardN99828.release()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (lazyImageRotationAnimation != null):
            loadImageForLazyAnimation_1(lazyImageRotationAnimation)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func loadImageForLazyAnimation_1(lazyImageRotationAnimation):
    var image = lazyImageRotationAnimation.animationInterfaceFactoryInterface.getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if loadImage_1(image):
        lazyImageRotationAnimation.setRealAnimation_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func loadNextImage_0():
    var image = null
    if true:
        var jguardN100311 = JMonitor.acquire(self.lock)
        if (self.loadList.size_0() == 0):
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
        image = self.loadList.removeAt_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        jguardN100311.release()
    if JThrowable.any_pending and JThrowable.pending != null: return
    loadImage_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return

func loadImage_1(image):
    if image.isReady_0():
        return true
    else:
        if (image.getImage_0() != null):
            if image.setReady_0():
                if image.isReady_0():
                    self.totalLoaded = J.jint(self.totalLoaded + 1)
                    return true
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
        else:
            var key = image.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var image2 = creatImage_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if image2.isReady_0():
                init_2(image, image2)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                return true
            else:
                image.setImage_1(image2.getImage_0())
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func init_2(image, image2):
    image.init_1(image2.getImage_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func creatImage_1(key):
    var inputStream = self.resourceUtil.getResourceAsStream_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var image = ImageFactory.getInstance_0().createImageFromInputStream_1(inputStream)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    image.setName_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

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
        if (self.nextIndex > (((int(J.jlen(self.widths) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            if (foundIndex == (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                foundIndex = self.nextIndex
                self.widths[self.nextIndex] = width
                self.heights[self.nextIndex] = height
                self.nextIndex = self.nextIndex + 1
            self.listOfList[foundIndex].add_1(image)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

func getWithKey_1(key):
    var image = getImage_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(image, NullImage.jget_NULL_IMAGE()):
        var inputStream = null
        while true:
            image = createImageFromInputStream_2(key, inputStream)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4("Exception: Trying Again After GC", self, self.commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("InputStream: ").append_1(StringUtil.getInstance_0().toString_1(inputStream))), self, self.commonStrings.GET)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.tsUtil.gc_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.tsUtil.gc_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.putF_3(Memory.getInfo_0(), self, self.commonStrings.GET)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            JThread.sleep_1(100)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            image = createImageFromInputStream_2(key, inputStream)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.hashtable.put_2(key, image)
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
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("unable to find key: ").append_1(StringUtil.getInstance_0().toString_1(key))), self, self.commonStrings.RUN)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func createImageFromInputStream_2(key, inputStream):
    var gdLazyResources = GDLazyResources.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var resourceStringArray = gdLazyResources.requiredResourcesBeforeLoadingArray
    var size = J.jlen(resourceStringArray)
    if true:
        var index = 0
        while (index < size):
            if J.jsame(key, resourceStringArray[index]):
                return creatImage_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    runTask_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var index = getIndex_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var width = gdLazyResources.imageResourceWidthArray[index]
    var height = gdLazyResources.imageResourceHeightArray[index]
    var image = createImageLater_3(key, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var jguardN103887 = JMonitor.acquire(self.lock)
        self.loadList.add_1(image)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        jguardN103887.release()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

func createImageLater_3(key, width, height):
    return JImage.createImageLater_3(key, width, height)

func getAssociated_1(lazyImageRotationAnimation):
    var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var jguardN104263 = JMonitor.acquire(self.lock)
        var lazyImageRotationAnimation2 = null
        var size = self.loadAfterList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < size):
                lazyImageRotationAnimation2 = self.loadAfterList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if J.jsame(lazyImageRotationAnimation2.instanceId, lazyImageRotationAnimation.instanceId):
                    list.add_1(lazyImageRotationAnimation2)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var size2 = list.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < size2):
                self.loadAfterList.remove_1(list.get_1(index))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        jguardN104263.release()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return list

func add_1(lazyImageRotationAnimation):
    if true:
        var jguardN104818 = JMonitor.acquire(self.lock)
        self.loadAfterList.add_1(lazyImageRotationAnimation)
        if JThrowable.any_pending and JThrowable.pending != null: return
        jguardN104818.release()
    if JThrowable.any_pending and JThrowable.pending != null: return

func insertFirst_1(lazyImageRotationAnimation):
    if self.loadNowList.contains_1(lazyImageRotationAnimation):
        pass
    else:
        if true:
            var jguardN104968 = JMonitor.acquire(self.lock)
            self.loadNowList.add_1(lazyImageRotationAnimation)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.loadAfterList.remove_1(lazyImageRotationAnimation)
            if JThrowable.any_pending and JThrowable.pending != null: return
            jguardN104968.release()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    runTask_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func progressEnded_0():
    self.progressEnded = true

func runTask_0():
    self.processor.process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func initProgress_0():
    if self.firstTime:
        self.firstTime = false

func isLazy_0():
    return true
class NotHTMLProcessor extends Processor:
    const jinterfaces_NotHTMLProcessor = " "
    const jclassname_NotHTMLProcessor = "org.allbinary.image.NotHTMLProcessor"
    var jouter = null
    static func jnew(o):
        var r = NotHTMLProcessor.new()
        r.jouter = o
        return r
    
    func jfields_NotHTMLProcessor():
        return self
    
    func jinit_NotHTMLProcessor_0():
        super.jinit_Processor_0()
        self.jfields_NotHTMLProcessor()
        return self
    
    func process_0():
        jouter.concurrentImageLoadingProcessor.runTask_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
class NotHTMLEndProcessor extends Processor:
    const jinterfaces_NotHTMLEndProcessor = " "
    const jclassname_NotHTMLEndProcessor = "org.allbinary.image.NotHTMLEndProcessor"
    var jouter = null
    static func jnew(o):
        var r = NotHTMLEndProcessor.new()
        r.jouter = o
        return r
    
    func jfields_NotHTMLEndProcessor():
        return self
    
    func jinit_NotHTMLEndProcessor_0():
        super.jinit_Processor_0()
        self.jfields_NotHTMLEndProcessor()
        return self
    
    func process_0():
        var progressCanvas = ProgressCanvasFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        progressCanvas.endIfPaintedSinceStart_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
class HTMLEndProcessor extends Processor:
    const jinterfaces_HTMLEndProcessor = " "
    const jclassname_HTMLEndProcessor = "org.allbinary.image.HTMLEndProcessor"
    var jouter = null
    static func jnew(o):
        var r = HTMLEndProcessor.new()
        r.jouter = o
        return r
    
    func jfields_HTMLEndProcessor():
        return self
    
    func jinit_HTMLEndProcessor_0():
        super.jinit_Processor_0()
        self.jfields_HTMLEndProcessor()
        return self
    
    func process_0():
        var size = jouter.gdResources.currentLayoutRequiredTotal
        if (size == 0):
            var progressCanvas = ProgressCanvasFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            progressCanvas.endIfPaintedSinceStart_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        elif (jouter.totalLoaded > J.jdiv(size, 12)):
            var progressCanvas = ProgressCanvasFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            progressCanvas.endIfPaintedSinceStart_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            jouter.endProcessor = NotHTMLEndProcessor.jnew(self).jinit_NotHTMLEndProcessor_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
class FirstProcessor extends Processor:
    const jinterfaces_FirstProcessor = " "
    const jclassname_FirstProcessor = "org.allbinary.image.FirstProcessor"
    var jouter = null
    static func jnew(o):
        var r = FirstProcessor.new()
        r.jouter = o
        return r
    
    func jfields_FirstProcessor():
        return self
    
    func jinit_FirstProcessor_0():
        super.jinit_Processor_0()
        self.jfields_FirstProcessor()
        return self
    
    func process_0():
        self.jouter.firstProcess_0()
        if JThrowable.any_pending and JThrowable.pending != null: return

