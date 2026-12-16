# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name SelectAdvancedRTSLayerVisitor
extends Visitor

const jinterfaces_SelectAdvancedRTSLayerVisitor = " "
const jclassname_SelectAdvancedRTSLayerVisitor = "org.allbinary.game.input.SelectAdvancedRTSLayerVisitor"
var selectedRTSLayersPlayerGameInput_pSelectAdvancedRTSLayerVisitor = null

func jfields_SelectAdvancedRTSLayerVisitor():
    return self

func jinit_SelectAdvancedRTSLayerVisitor_1(selectedRTSLayersPlayerGameInput):
    super.jinit_Visitor_0()
    self.jfields_SelectAdvancedRTSLayerVisitor()
    self.selectedRTSLayersPlayerGameInput_pSelectAdvancedRTSLayerVisitor = selectedRTSLayersPlayerGameInput
    return self

func visit_1(anyType):
    var selectedLayer = anyType
    if (not J.jsame(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance_0()) and (selectedLayer.getType_0() == BuildingLayer.getStaticType_0())):
        var rtsGameLayer = selectedLayer
        var assignWaypointsUtil = AssignWaypointsUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var list = self.selectedRTSLayersPlayerGameInput_pSelectAdvancedRTSLayerVisitor.getSelectedBasicArrayList_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var currentRTSLayer = null
        var unitLayer = null
        if true:
            var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while (index >= 0):
                currentRTSLayer = list.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (currentRTSLayer.getType_0() == UnitLayer.getStaticType_0()):
                    unitLayer = currentRTSLayer
                    unitLayer.setParentLayer_1(rtsGameLayer)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    assignWaypointsUtil.set_2(unitLayer, rtsGameLayer)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index - 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return NullUtil.getInstance_0().NULL_OBJECT

