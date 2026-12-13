# Generated Code Do Not Modify
# package org.allbinary.thread
class_name ConcurrentImageLoadingProcessor
extends BaseImageLoadingProcessor

const jinterfaces_ConcurrentImageLoadingProcessor = " "
const jclassname_ConcurrentImageLoadingProcessor = "org.allbinary.thread.ConcurrentImageLoadingProcessor"
var logUtil = null
var runnable = null

func jfields_ConcurrentImageLoadingProcessor():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ConcurrentImageLoadingProcessor_1(imageCache):
    super.jinit_BaseImageLoadingProcessor_0()
    self.jfields_ConcurrentImageLoadingProcessor()
    self.runnable = ImageCacheRunnable.jnew(self).jinit_ImageCacheRunnable_1(imageCache)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func runTask_0():
    if (not self.runnable.isRunning_0()):
        ImageThreadPool.getInstance_0().runTask_1(self.runnable)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
class ImageCacheRunnable extends ABRunnable:
    const jinterfaces_ImageCacheRunnable = " "
    const jclassname_ImageCacheRunnable = "org.allbinary.thread.ImageCacheRunnable"
    var jouter = null
    static func jnew(o):
        var r = ImageCacheRunnable.new()
        r.jouter = o
        return r
    var imageCache = null
    
    func jfields_ImageCacheRunnable():
        return self
    
    func jinit_ImageCacheRunnable_1(imageCache):
        super.jinit_ABRunnable_0()
        self.jfields_ImageCacheRunnable()
        self.imageCache = imageCache
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            setRunning_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.imageCache.waitForLoadNow_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.imageCache.loadImages_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.imageCache.loadRemainingAnimations_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            setRunning_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var progressCanvas = ProgressCanvasFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not progressCanvas.inProgress):
                progressCanvas.endFromInitialLazyLoadingComplete_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            setRunning_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

