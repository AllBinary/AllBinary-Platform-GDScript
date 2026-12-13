# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
class_name GraphicItemFactory
extends JObject

const jinterfaces_GraphicItemFactory = " "
const jclassname_GraphicItemFactory = "org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory"
var graphicItems = null
var DEFAULT = null
static var instance = null
static func jget_instance():
    jclinit_GraphicItemFactory()
    return instance
static func jset_instance(value):
    jclinit_GraphicItemFactory()
    instance = value
    return value

static var jclinitstate_GraphicItemFactory = false
static func jclinit_GraphicItemFactory():
    if jclinitstate_GraphicItemFactory:
        return
    jclinitstate_GraphicItemFactory = true
    instance = GraphicItemFactory.new().jinit_GraphicItemFactory_0()

func jfields_GraphicItemFactory():
    self.DEFAULT = SelectionToolFactory.new().jinit_SelectionToolFactory_0()
    return self

static func getInstance_0():
    jclinit_GraphicItemFactory()
    return GraphicItemFactory.instance

func jinit_GraphicItemFactory_0():
    jclinit_GraphicItemFactory()
    super.jinit_JObject_0()
    self.jfields_GraphicItemFactory()
    self.graphicItems = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.graphicItems.put_2(LinesGraphicItem.getStaticName_0(), LinesGraphicItemFactory.new().jinit_LinesGraphicItemFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInstance_1_String(itemName):
    var graphicsItemInterfaceFactoryInterface = self.graphicItems.get_1(itemName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (graphicsItemInterfaceFactoryInterface == null):
        graphicsItemInterfaceFactoryInterface = self.DEFAULT
    return graphicsItemInterfaceFactoryInterface

func getInstance_1_BasicArrayList(graphicItemNodeList):
    var numberOfItems = graphicItemNodeList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var graphicItemHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LOGGING.contains_1(LOGGING.MENUEVENT):
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < numberOfItems):
            var graphicItem = GraphicItemBuilder.getInstance_1(graphicItemNodeList.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            graphicItemHashMap.put_2(graphicItem.getTreeNode_0(), graphicItem)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return graphicItemHashMap

