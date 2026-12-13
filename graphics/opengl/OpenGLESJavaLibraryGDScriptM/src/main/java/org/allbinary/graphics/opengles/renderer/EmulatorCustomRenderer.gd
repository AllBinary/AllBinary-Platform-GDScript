# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.renderer
class_name EmulatorCustomRenderer
extends JObject

const jinterfaces_EmulatorCustomRenderer = " "
const jclassname_EmulatorCustomRenderer = "org.allbinary.graphics.opengles.renderer.EmulatorCustomRenderer"
var logUtil = null
var commonStrings = null
var renderStrings = null

func jfields_EmulatorCustomRenderer():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.renderStrings = RendererStrings.getInstance_0()
    return self

func jinit_EmulatorCustomRenderer_0():
    super.jinit_JObject_0()
    self.jfields_EmulatorCustomRenderer()
    return self

func onSurfaceCreated_2(gl, eglConfig):
    self.logUtil.putF_3(self.commonStrings.START, self, self.renderStrings.ON_SURFACE_CREATED)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var initEmulatorFactory = InitEmulatorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not initEmulatorFactory.isInitEmulator_0()):
        while true:
            var WAIT_FOR_EMULATOR = "Waiting on Emulator Initialization"
            while (not initEmulatorFactory.isInitEmulator_0()):
                PreLogUtil.put_3(WAIT_FOR_EMULATOR, self, self.renderStrings.ON_SURFACE_CREATED)
                if JThrowable.any_pending and JThrowable.pending != null: break
                JThread.sleep_1(180)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.renderStrings.ON_SURFACE_CREATED, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

