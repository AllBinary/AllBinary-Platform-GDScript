# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name MultipassWaypointPathRunnable
extends WaypointPathRunnableBase

const jinterfaces_MultipassWaypointPathRunnable = " "
const jclassname_MultipassWaypointPathRunnable = "org.allbinary.game.layer.MultipassWaypointPathRunnable"
var logUtil = null
var basicArrayListUtil_pMultipassWaypointPathRunnable = null
var multipassState_pMultipassWaypointPathRunnable = null
var done_pMultipassWaypointPathRunnable = false
var list_pMultipassWaypointPathRunnable = null
var pathFindingInfo_pMultipassWaypointPathRunnable = null
var FIRST_RUNNABLE_pMultipassWaypointPathRunnable = null
var SECOND_RUNNABLE_pMultipassWaypointPathRunnable = null
var END_RUNNABLE_pMultipassWaypointPathRunnable = null
var ALREADY_ENDED_RUNNABLE_pMultipassWaypointPathRunnable = null
var currentPassRunnable_pMultipassWaypointPathRunnable = null

func jfields_MultipassWaypointPathRunnable():
    self.logUtil = LogUtil.getInstance_0()
    self.basicArrayListUtil_pMultipassWaypointPathRunnable = BasicArrayListUtil.getInstance_0()
    self.multipassState_pMultipassWaypointPathRunnable = MultipassState.new().jinit_MultipassState_0()
    self.list_pMultipassWaypointPathRunnable = self.basicArrayListUtil_pMultipassWaypointPathRunnable.getImmutableInstance_0()
    self.pathFindingInfo_pMultipassWaypointPathRunnable = NullUtil.getInstance_0().NULL_OBJECT
    self.FIRST_RUNNABLE_pMultipassWaypointPathRunnable = FirstRunnable.jnew(self).jinit_FirstRunnable_1(self)
    self.SECOND_RUNNABLE_pMultipassWaypointPathRunnable = SecondRunnable.jnew(self).jinit_SecondRunnable_1(self)
    self.END_RUNNABLE_pMultipassWaypointPathRunnable = EndRunnable.jnew(self).jinit_EndRunnable_1(self)
    self.ALREADY_ENDED_RUNNABLE_pMultipassWaypointPathRunnable = MultipassWaypointPathRunnable.JAnon1.jnew(self).jinit_ARunnable_0().jfields_JAnon1()
    self.currentPassRunnable_pMultipassWaypointPathRunnable = self.FIRST_RUNNABLE_pMultipassWaypointPathRunnable
    return self

func jinit_MultipassWaypointPathRunnable_0():
    super.jinit_WaypointPathRunnableBase_0()
    self.jfields_MultipassWaypointPathRunnable()
    pass
    return self

func setRunning_1(isRunning):
    self.runningP = isRunning
    if self.runningP:
        reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.done_pMultipassWaypointPathRunnable = false
    if JThrowable.any_pending and JThrowable.pending != null: return

func run_0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        self.currentPassRunnable_pMultipassWaypointPathRunnable.run_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setRunning_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func reset2_0():
    self.multipassState_pMultipassWaypointPathRunnable.step = 0
    self.multipassState_pMultipassWaypointPathRunnable.iteration = 0
    self.multipassState_pMultipassWaypointPathRunnable.iteration2 = 0
    self.pathFindingInfo_pMultipassWaypointPathRunnable = NullUtil.getInstance_0().NULL_OBJECT
    if JThrowable.any_pending and JThrowable.pending != null: return

func finish_0():
    reset2_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.currentPassRunnable_pMultipassWaypointPathRunnable = self.ALREADY_ENDED_RUNNABLE_pMultipassWaypointPathRunnable
    self.done_pMultipassWaypointPathRunnable = true

func isDone_0():
    return self.done_pMultipassWaypointPathRunnable

func reset_0():
    reset2_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.currentPassRunnable_pMultipassWaypointPathRunnable = self.FIRST_RUNNABLE_pMultipassWaypointPathRunnable
    self.done_pMultipassWaypointPathRunnable = false

func processFirstRunnable_0():
    while true:
        self.pathFindingLayer.getWaypointRunnableLogHelper_0().start_1(self.pathFindingLayer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        reset2_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var geographicMapCellPosition = self.pathFindingLayer.getCurrentGeographicMapCellPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (geographicMapCellPosition == null):
            JThrowable.jraise(Exception.new().jinit_Exception_1("Should never be running here"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.pathFindingInfo_pMultipassWaypointPathRunnable = self.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathFindingInfo_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var localPathFindingInfo = self.pathFindingInfo_pMultipassWaypointPathRunnable
        self.list_pMultipassWaypointPathRunnable = self.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsList_3(geographicMapCellPosition, localPathFindingInfo, self.multipassState_pMultipassWaypointPathRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.list_pMultipassWaypointPathRunnable, self.basicArrayListUtil_pMultipassWaypointPathRunnable.getImmutableInstance_0()):
            self.END_RUNNABLE_pMultipassWaypointPathRunnable.run_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            self.currentPassRunnable_pMultipassWaypointPathRunnable = self.SECOND_RUNNABLE_pMultipassWaypointPathRunnable
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setRunning_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
        finish_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processSecondRunnable_0():
    while true:
        var geographicMapCellPosition = self.pathFindingLayer.getCurrentGeographicMapCellPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var localPathFindingInfo = self.pathFindingInfo_pMultipassWaypointPathRunnable
        self.list_pMultipassWaypointPathRunnable = self.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsList_3(geographicMapCellPosition, localPathFindingInfo, self.multipassState_pMultipassWaypointPathRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.list_pMultipassWaypointPathRunnable, self.basicArrayListUtil_pMultipassWaypointPathRunnable.getImmutableInstance_0()):
            self.END_RUNNABLE_pMultipassWaypointPathRunnable.run_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setRunning_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
        finish_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processEndRunnable_0():
    while true:
        var waypointBehavior = self.pathFindingLayer.getWaypointBehavior_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        waypointBehavior.setWaypointPathsList_1(self.list_pMultipassWaypointPathRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.pathFindingLayer.getWaypointRunnableLogHelper_0().end_1(self.pathFindingLayer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setRunning_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    finish_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
class FirstRunnable extends ARunnable:
    const jinterfaces_FirstRunnable = " "
    const jclassname_FirstRunnable = "org.allbinary.game.layer.FirstRunnable"
    var jouter = null
    static func jnew(o):
        var r = FirstRunnable.new()
        r.jouter = o
        return r
    var multipassWaypointPathRunnable_pFirstRunnable = null
    
    func jfields_FirstRunnable():
        return self
    
    func jinit_FirstRunnable_1(multipassWaypointPathRunnable):
        super.jinit_ARunnable_0()
        self.jfields_FirstRunnable()
        self.multipassWaypointPathRunnable_pFirstRunnable = multipassWaypointPathRunnable
        return self
    
    func run_0():
        self.multipassWaypointPathRunnable_pFirstRunnable.processFirstRunnable_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
class SecondRunnable extends ARunnable:
    const jinterfaces_SecondRunnable = " "
    const jclassname_SecondRunnable = "org.allbinary.game.layer.SecondRunnable"
    var jouter = null
    static func jnew(o):
        var r = SecondRunnable.new()
        r.jouter = o
        return r
    var multipassWaypointPathRunnable_pSecondRunnable = null
    
    func jfields_SecondRunnable():
        return self
    
    func jinit_SecondRunnable_1(multipassWaypointPathRunnable):
        super.jinit_ARunnable_0()
        self.jfields_SecondRunnable()
        self.multipassWaypointPathRunnable_pSecondRunnable = multipassWaypointPathRunnable
        return self
    
    func run_0():
        self.multipassWaypointPathRunnable_pSecondRunnable.processSecondRunnable_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
class EndRunnable extends ARunnable:
    const jinterfaces_EndRunnable = " "
    const jclassname_EndRunnable = "org.allbinary.game.layer.EndRunnable"
    var jouter = null
    static func jnew(o):
        var r = EndRunnable.new()
        r.jouter = o
        return r
    var multipassWaypointPathRunnable_pEndRunnable = null
    
    func jfields_EndRunnable():
        return self
    
    func jinit_EndRunnable_1(multipassWaypointPathRunnable):
        super.jinit_ARunnable_0()
        self.jfields_EndRunnable()
        self.multipassWaypointPathRunnable_pEndRunnable = multipassWaypointPathRunnable
        return self
    
    func run_0():
        self.multipassWaypointPathRunnable_pEndRunnable.processEndRunnable_0()
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends ARunnable:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func run_0():
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

