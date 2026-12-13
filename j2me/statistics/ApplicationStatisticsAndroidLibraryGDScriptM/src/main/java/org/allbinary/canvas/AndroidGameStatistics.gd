# Generated Code Do Not Modify
# package org.allbinary.canvas
class_name AndroidGameStatistics
extends BaseGameStatistics

const jinterfaces_AndroidGameStatistics = " "
const jclassname_AndroidGameStatistics = "org.allbinary.canvas.AndroidGameStatistics"
var view = null
var totalOnDraws = 0
var ANDROID_STRING_ARRAY = null
var TOTAL_ONDRAWS = " Total onDraws: "
var ONDRAWS_RATE = " onDraws(/10) Sec: "

func jfields_AndroidGameStatistics():
    self.view = BaseViewWrapper.NULL_VIEW_WRAPPER
    self.ANDROID_STRING_ARRAY = J.jnewarray(14, null)
    return self

func jinit_AndroidGameStatistics_0():
    super.jinit_BaseGameStatistics_0()
    self.jfields_AndroidGameStatistics()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < J.jlen(self.ANDROID_STRING_ARRAY)):
            self.ANDROID_STRING_ARRAY[index] = stringUtil.EMPTY_STRING
            index = J.jint(index + 1)
    return self

func initView_1(view):
    super.init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.view = ViewWrapper.new().jinit_ViewWrapper_1(view)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalOnDraws = 0

func process_0():
    self.view.postInvalidate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func nextOnDraw_0():
    self.totalOnDraws = self.totalOnDraws + 1

func toStringArray_0():
    var stringArray = super.toStringArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < J.jlen(stringArray)):
            self.ANDROID_STRING_ARRAY[index] = stringArray[index]
            index = J.jint(index + 1)
    var totalTime = getTimeDelayHelper_0().getElapsed_1(self.gameTickTimeDelayHelper.startTime)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    totalTime = (J.jdiv(totalTime, 10000))
    self.ANDROID_STRING_ARRAY[10] = self.TOTAL_ONDRAWS
    self.ANDROID_STRING_ARRAY[11] = Long.toString_1(self.totalOnDraws)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.ANDROID_STRING_ARRAY[12] = self.ONDRAWS_RATE
    self.ANDROID_STRING_ARRAY[13] = Long.toString_1(J.jdiv(self.totalOnDraws, totalTime))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.ANDROID_STRING_ARRAY

func toString_0():
    var totalTime = getTimeDelayHelper_0().getElapsed_1(self.gameTickTimeDelayHelper.startTime)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    totalTime = (J.jdiv(totalTime, 1000))
    if (totalTime > 0):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(super.toStringAt_1(totalTime))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (self.totalOnDraws > 0):
            stringBuffer.append_1(self.TOTAL_ONDRAWS)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(Long.toString_1(self.totalOnDraws))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(self.ONDRAWS_RATE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var drawsOverTime = Long.toString_1(J.jdiv(self.totalOnDraws, totalTime))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(drawsOverTime)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.d_toString_0(stringBuffer)
    else:
        return self.NOT
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

