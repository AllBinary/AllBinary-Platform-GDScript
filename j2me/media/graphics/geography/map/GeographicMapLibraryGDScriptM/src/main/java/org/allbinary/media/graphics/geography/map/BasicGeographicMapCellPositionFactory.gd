# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name BasicGeographicMapCellPositionFactory
extends JObject

const jinterfaces_BasicGeographicMapCellPositionFactory = " "
const jclassname_BasicGeographicMapCellPositionFactory = "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"
var logUtil = null
var geographicMapCellPositionArray = null
var geographicMapInterface = null
var geographicMapCellPositionFactoryInterface = null
var columns_pBasicGeographicMapCellPositionFactory = 0
var rows_pBasicGeographicMapCellPositionFactory = 0
var tiledLayer_pBasicGeographicMapCellPositionFactory = null

func jfields_BasicGeographicMapCellPositionFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicGeographicMapCellPositionFactory_1(geographicMapInterface):
    super.jinit_JObject_0()
    self.jfields_BasicGeographicMapCellPositionFactory()
    self.geographicMapInterface = geographicMapInterface
    self.geographicMapCellPositionFactoryInterface = self.geographicMapInterface.getGeographicMapCellPositionFactoryInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tiledLayer_pBasicGeographicMapCellPositionFactory = self.geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.columns_pBasicGeographicMapCellPositionFactory = self.tiledLayer_pBasicGeographicMapCellPositionFactory.getColumns_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rows_pBasicGeographicMapCellPositionFactory = self.tiledLayer_pBasicGeographicMapCellPositionFactory.getRows_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.geographicMapCellPositionArray = J.jnewarray2(self.rows_pBasicGeographicMapCellPositionFactory, self.columns_pBasicGeographicMapCellPositionFactory, null)
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    var tiledLayer = self.tiledLayer_pBasicGeographicMapCellPositionFactory
    var columns = getColumns_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rows = getRows_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var width = tiledLayer.getCellWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = tiledLayer.getCellHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var column = 0
        while (column < columns):
            if true:
                var row = 0
                while (row < rows):
                    createInstance_4(column, row, width, height)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    row = J.jint(row + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            column = J.jint(column + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func visit_1(geographicMapCelPositionFactoryInitVisitorInterface):
    var tiledLayer = self.tiledLayer_pBasicGeographicMapCellPositionFactory
    var columns = getColumns_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rows = getRows_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var cellPosition = null
        if true:
            var column = 0
            while (column < columns):
                if true:
                    var row = 0
                    while (row < rows):
                        cellPosition = getAt_2(column, row)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        geographicMapCelPositionFactoryInitVisitorInterface.visit_2(tiledLayer, cellPosition)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        row = J.jint(row + 1)
                if JThrowable.any_pending and JThrowable.pending != null: break
                column = J.jint(column + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonSeps = CommonSeps.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(commonSeps.BRACKET_OPEN).appendint_1(rows).append_1(commonSeps.BRACKET_CLOSE).append_1(commonSeps.BRACKET_OPEN).appendint_1(columns).append_1(commonSeps.BRACKET_CLOSE)), self, "visit", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAt_2(i_column, i_row):
    return self.geographicMapCellPositionArray[i_row][i_column]

func getInstance_1(anotherMapGeographicMapCellPosition):
    return getAt_2(anotherMapGeographicMapCellPosition.getColumn_0(), anotherMapGeographicMapCellPosition.getRow_0())

func createInstance_4(i_column, i_row, width, height):
    var cellPositionCanBeNull = self.geographicMapCellPositionArray[i_row][i_column]
    if (cellPositionCanBeNull == null):
        cellPositionCanBeNull = self.geographicMapCellPositionFactoryInterface.getInstance_7(self.geographicMapInterface, i_column, i_row, self.columns_pBasicGeographicMapCellPositionFactory, self.rows_pBasicGeographicMapCellPositionFactory, width, height)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.geographicMapCellPositionArray[i_row][i_column] = cellPositionCanBeNull
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return cellPositionCanBeNull

func getColumns_0():
    return self.columns_pBasicGeographicMapCellPositionFactory

func getRows_0():
    return self.rows_pBasicGeographicMapCellPositionFactory

