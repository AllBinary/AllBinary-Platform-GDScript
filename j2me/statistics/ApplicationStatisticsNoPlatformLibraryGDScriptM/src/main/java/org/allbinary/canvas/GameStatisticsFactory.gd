# Generated Code Do Not Modify
# package org.allbinary.canvas
class_name GameStatisticsFactory
extends BaseGameStatistics

const jinterfaces_GameStatisticsFactory = " "
const jclassname_GameStatisticsFactory = "org.allbinary.canvas.GameStatisticsFactory"
static var instance = null
static func jget_instance():
    jclinit_GameStatisticsFactory()
    return instance
static func jset_instance(value):
    jclinit_GameStatisticsFactory()
    instance = value
    return value

static var jclinitstate_GameStatisticsFactory = false
static func jclinit_GameStatisticsFactory():
    if jclinitstate_GameStatisticsFactory:
        return
    jclinitstate_GameStatisticsFactory = true
    instance = GameStatisticsFactory.new().jinit_GameStatisticsFactory_0()

func jfields_GameStatisticsFactory():
    return self

func jinit_GameStatisticsFactory_0():
    jclinit_GameStatisticsFactory()
    super.jinit_BaseGameStatistics_0()
    self.jfields_GameStatisticsFactory()
    return self

static func getInstance_0():
    jclinit_GameStatisticsFactory()
    return GameStatisticsFactory.instance

func add_1(string):
    pass

func toString_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

