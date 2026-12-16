# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
class_name GeologicalGeographicMapCellPositionFactory
extends JObject

const jinterfaces_GeologicalGeographicMapCellPositionFactory = " GeographicMapCellPositionFactoryInterface "
const jclassname_GeologicalGeographicMapCellPositionFactory = "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory"
var resourcePerMapCellType_pGeologicalGeographicMapCellPositionFactory = null

func jfields_GeologicalGeographicMapCellPositionFactory():
    return self

func jinit_GeologicalGeographicMapCellPositionFactory_1(resourcePerMapCellType):
    super.jinit_JObject_0()
    self.jfields_GeologicalGeographicMapCellPositionFactory()
    self.resourcePerMapCellType_pGeologicalGeographicMapCellPositionFactory = resourcePerMapCellType
    return self

func getInstance_7(geographicMapInterface, i_column, i_row, columns, rows, width, height):
    var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var resources = (((int(self.resourcePerMapCellType_pGeologicalGeographicMapCellPositionFactory[tiledLayer.getCell_2(i_column, i_row)] + MyRandomFactory.getInstance_0().getAbsoluteNextInt_1(1000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GeologicalGeographicMapCellPosition.new().jinit_GeologicalGeographicMapCellPosition_7(i_column, i_row, columns, rows, width, height, GeologicalResource.new().jinit_GeologicalResource_1(resources))

