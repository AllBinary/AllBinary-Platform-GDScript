# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
class_name ToolFactory
extends JObject

const jinterfaces_ToolFactory = " "
const jclassname_ToolFactory = "org.allbinary.graphics.j2me.workarea.tools.ToolFactory"
var logUtil = null
var commonStrings = null
var selectedTool = null
var tool_ = null
var SELECTED_LABEL = "Selected: "
static var instance = null
static func jget_instance():
    jclinit_ToolFactory()
    return instance
static func jset_instance(value):
    jclinit_ToolFactory()
    instance = value
    return value

static var jclinitstate_ToolFactory = false
static func jclinit_ToolFactory():
    if jclinitstate_ToolFactory:
        return
    jclinitstate_ToolFactory = true
    instance = ToolFactory.new().jinit_ToolFactory_0()

func jfields_ToolFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ToolFactory_0():
    jclinit_ToolFactory()
    super.jinit_JObject_0()
    self.jfields_ToolFactory()
    return self

static func getInstance_0():
    jclinit_ToolFactory()
    return ToolFactory.instance

func setSelectedTool_1(tool_):
    while true:
        StatusFactory.getInstance_0().setStatus_1((J.jstrs(self.SELECTED_LABEL) + J.jstrs(tool_)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.tool_ = tool_
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setSelectionTool", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getSelectedToolFactory_0():
    StatusFactory.getInstance_0().setStatus_1((J.jstrs("Tool In Use: ") + J.jstrs(self.tool_)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.tool_ != null):
        self.selectedTool = GraphicItemFactory.getInstance_0().getInstance_1(self.tool_)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3((J.jstrs("New Tool: ") + J.jstr(self.selectedTool)), self, "getSelectedToolFactory")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return self.selectedTool
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

