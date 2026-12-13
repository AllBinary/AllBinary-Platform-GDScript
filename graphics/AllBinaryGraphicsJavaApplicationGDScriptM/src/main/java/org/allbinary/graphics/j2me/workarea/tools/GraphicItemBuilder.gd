# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
class_name GraphicItemBuilder
extends JObject

const jinterfaces_GraphicItemBuilder = " "
const jclassname_GraphicItemBuilder = "org.allbinary.graphics.j2me.workarea.tools.GraphicItemBuilder"

func jfields_GraphicItemBuilder():
    return self

func jinit_GraphicItemBuilder_0():
    super.jinit_JObject_0()
    self.jfields_GraphicItemBuilder()
    pass
    return self

static func getInstance_1(node):
    var graphicItemName = node.getNodeName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (J.s_compareTo_1(graphicItemName, PointsDomUtil.getInstance_0().LINES) == 0):
        return LinesGraphicItem.new().jinit_LinesGraphicItem_1(node)
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Graphic Item Does Not Exist: ") + J.jstrs(graphicItemName))))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

