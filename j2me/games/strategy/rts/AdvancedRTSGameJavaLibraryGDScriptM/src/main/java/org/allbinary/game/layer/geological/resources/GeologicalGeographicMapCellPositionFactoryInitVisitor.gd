# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
class_name GeologicalGeographicMapCellPositionFactoryInitVisitor
extends JObject

const jinterfaces_GeologicalGeographicMapCellPositionFactoryInitVisitor = " GeographicMapCellPositionFactoryInitVisitorInterface "
const jclassname_GeologicalGeographicMapCellPositionFactoryInitVisitor = "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactoryInitVisitor"

func jfields_GeologicalGeographicMapCellPositionFactoryInitVisitor():
    return self

func jinit_GeologicalGeographicMapCellPositionFactoryInitVisitor_0():
    super.jinit_JObject_0()
    self.jfields_GeologicalGeographicMapCellPositionFactoryInitVisitor()
    return self

func visit_2(tiledLayer, cellPosition):
    var geologicalGeographicMapCellPosition = (cellPosition)
    geologicalGeographicMapCellPosition.getGeologicalResource_0().init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

