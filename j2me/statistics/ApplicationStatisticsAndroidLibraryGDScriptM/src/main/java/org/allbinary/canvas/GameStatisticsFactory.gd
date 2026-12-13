# Generated Code Do Not Modify
# package org.allbinary.canvas
class_name GameStatisticsFactory
extends AndroidGameStatistics

const jinterfaces_GameStatisticsFactory = " "
const jclassname_GameStatisticsFactory = "org.allbinary.canvas.GameStatisticsFactory"
var stringBuffer = null
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_GameStatisticsFactory()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_GameStatisticsFactory()
    SINGLETON = value
    return value

static var jclinitstate_GameStatisticsFactory = false
static func jclinit_GameStatisticsFactory():
    if jclinitstate_GameStatisticsFactory:
        return
    jclinitstate_GameStatisticsFactory = true
    SINGLETON = GameStatisticsFactory.new().jinit_GameStatisticsFactory_0()

func jfields_GameStatisticsFactory():
    self.stringBuffer = StringMaker.new().jinit_StringMaker_0()
    return self

func jinit_GameStatisticsFactory_0():
    jclinit_GameStatisticsFactory()
    super.jinit_AndroidGameStatistics_0()
    self.jfields_GameStatisticsFactory()
    return self

static func getInstance_0():
    jclinit_GameStatisticsFactory()
    return GameStatisticsFactory.SINGLETON

func add_1(string):
    if (self.stringBuffer.length_0() > 12000):
        self.stringBuffer.delete_2(0, self.stringBuffer.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.stringBuffer.append_1("Old Stats Cleared")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stringBuffer.append_1(string)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(super.toString_0()).append_1(J.d_toString_0(self.stringBuffer)))

