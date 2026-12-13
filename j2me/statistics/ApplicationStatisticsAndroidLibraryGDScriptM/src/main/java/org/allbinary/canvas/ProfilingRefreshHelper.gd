# Generated Code Do Not Modify
# package org.allbinary.canvas
class_name ProfilingRefreshHelper
extends AndroidGameStatistics

const jinterfaces_ProfilingRefreshHelper = " "
const jclassname_ProfilingRefreshHelper = "org.allbinary.canvas.ProfilingRefreshHelper"
var firstTime = true
var bestFrameProcessingTime = 0
var worstFrameProcessingTime = 0
var frameProcessingTimeElapsed = 0
static var instance = null
static func jget_instance():
    jclinit_ProfilingRefreshHelper()
    return instance
static func jset_instance(value):
    jclinit_ProfilingRefreshHelper()
    instance = value
    return value

static var jclinitstate_ProfilingRefreshHelper = false
static func jclinit_ProfilingRefreshHelper():
    if jclinitstate_ProfilingRefreshHelper:
        return
    jclinitstate_ProfilingRefreshHelper = true
    instance = ProfilingRefreshHelper.new().jinit_ProfilingRefreshHelper_0()

func jfields_ProfilingRefreshHelper():
    return self

static func getInstance_0():
    jclinit_ProfilingRefreshHelper()
    return ProfilingRefreshHelper.instance

func jinit_ProfilingRefreshHelper_0():
    jclinit_ProfilingRefreshHelper()
    super.jinit_AndroidGameStatistics_0()
    self.jfields_ProfilingRefreshHelper()
    pass
    return self

func initView_1(view):
    super.initView_1(view)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.frameProcessingTimeElapsed = getTimeDelayHelper_0().getStartTime_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.bestFrameProcessingTime = Integer.MAX_VALUE
    self.worstFrameProcessingTime = 0

func nextFrame_0():
    self.frameProcessingTimeElapsed = (System.currentTimeMillis_0() - self.frameProcessingTimeElapsed)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.firstTime != true):
        if (self.frameProcessingTimeElapsed > self.worstFrameProcessingTime):
            self.worstFrameProcessingTime = J.jd2i(self.frameProcessingTimeElapsed)
        if (self.frameProcessingTimeElapsed < self.bestFrameProcessingTime):
            self.bestFrameProcessingTime = J.jd2i(self.frameProcessingTimeElapsed)
    else:
        self.firstTime = false
    super.nextFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(super.toString_0()).append_1(" Worst: ").appendint_1(self.worstFrameProcessingTime).append_1(" Best: ").appendint_1(self.bestFrameProcessingTime))

