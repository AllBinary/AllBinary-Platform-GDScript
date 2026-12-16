# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
class_name GeologicalGeographicMapCellPosition
extends GeographicMapCellPosition

const jinterfaces_GeologicalGeographicMapCellPosition = " "
const jclassname_GeologicalGeographicMapCellPosition = "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition"
var geologicalResource_pGeologicalGeographicMapCellPosition = null

func jfields_GeologicalGeographicMapCellPosition():
    return self

func jinit_GeologicalGeographicMapCellPosition_7(column, row, columns, rows, width, height, geologicalResource):
    super.jinit_GeographicMapCellPosition_6(column, row, columns, rows, width, height)
    self.jfields_GeologicalGeographicMapCellPosition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.geologicalResource_pGeologicalGeographicMapCellPosition = geologicalResource
    return self

func getGeologicalResource_0():
    return self.geologicalResource_pGeologicalGeographicMapCellPosition

