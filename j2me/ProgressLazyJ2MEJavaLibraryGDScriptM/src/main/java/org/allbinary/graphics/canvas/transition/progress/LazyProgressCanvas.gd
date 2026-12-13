# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
class_name LazyProgressCanvas
extends ProgressCanvas

const jinterfaces_LazyProgressCanvas = " "
const jclassname_LazyProgressCanvas = "org.allbinary.graphics.canvas.transition.progress.LazyProgressCanvas"

func jfields_LazyProgressCanvas():
    return self

func jinit_LazyProgressCanvas_3(title, backgroundBasicColor, foregroundBasicColor):
    super.jinit_ProgressCanvas_3(title, backgroundBasicColor, foregroundBasicColor)
    self.jfields_LazyProgressCanvas()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func start_0():
    super.start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.hasPainted = false

func end_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.END_METHOD_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        endActual_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.paintable = self.GAUGE_PAINTABLE
        ImageCacheFactory.getInstance_0().runTask_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageCacheFactory.getInstance_0().progressEnded_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.putF_3(self.commonStrings.EXCEPTION, self, self.commonStrings.END_METHOD_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func inGame_0():
    self.inGameProcessor = Processor.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func endFromInitialLazyLoadingComplete_0():
    super.endFromInitialLazyLoadingComplete_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paintable = NullPaintable.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func endIfPaintedSinceStart_0():
    if (J.jsame(self.paintable, self.GAUGE_PAINTABLE) and self.hasPainted):
        endFromInitialLazyLoadingComplete_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

