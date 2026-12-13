# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name CachingGeographicMapCellPositionFactory
extends BasicGeographicMapCellPositionFactory

const jinterfaces_CachingGeographicMapCellPositionFactory = " "
const jclassname_CachingGeographicMapCellPositionFactory = "org.allbinary.media.graphics.geography.map.CachingGeographicMapCellPositionFactory"

func jfields_CachingGeographicMapCellPositionFactory():
    return self

func jinit_CachingGeographicMapCellPositionFactory_1(geographicMapInterface):
    super.jinit_BasicGeographicMapCellPositionFactory_1(geographicMapInterface)
    self.jfields_CachingGeographicMapCellPositionFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func createInstance_4(i_column, i_row, width, height):
    var hashtable = GeographicMapCellPositionFactory.getHashtable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var cellPositionKey = CellPosition.toStringColRow_2(i_column, i_row)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var cellPositionCanBeNull = hashtable.get_1(cellPositionKey)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (cellPositionCanBeNull == null):
        cellPositionCanBeNull = self.geographicMapCellPositionFactoryInterface.getInstance_7(self.geographicMapInterface, i_column, i_row, getColumns_0(), getRows_0(), width, height)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.geographicMapCellPositionArray[i_row][i_column] = cellPositionCanBeNull
        hashtable.put_2(cellPositionKey, cellPositionCanBeNull)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return cellPositionCanBeNull

