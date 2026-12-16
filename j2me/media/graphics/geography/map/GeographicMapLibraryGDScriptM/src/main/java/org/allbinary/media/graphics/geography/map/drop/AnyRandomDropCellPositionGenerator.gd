# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.drop
class_name AnyRandomDropCellPositionGenerator
extends BaseDropCellPositionGenerator

const jinterfaces_AnyRandomDropCellPositionGenerator = " "
const jclassname_AnyRandomDropCellPositionGenerator = "org.allbinary.media.graphics.geography.map.drop.AnyRandomDropCellPositionGenerator"
var list = null
var geographicMapInterface = null

func jfields_AnyRandomDropCellPositionGenerator():
    self.list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.geographicMapInterface = NullUtil.getInstance_0().NULL_OBJECT
    return self

func jinit_AnyRandomDropCellPositionGenerator_0():
    super.jinit_BaseDropCellPositionGenerator_0()
    self.jfields_AnyRandomDropCellPositionGenerator()
    return self

func update_2(allBinaryGameLayerManager, geographicMapInterface):
    self.geographicMapInterface = geographicMapInterface
    var basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var randomFactory = MyRandomFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var total = (((int(tiledLayer.getColumns_0() * tiledLayer.getRows_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var randomColumn = 0
    var randomRow = 0
    var geographicMapCellPosition = null
    if true:
        var index = total
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp2 = index
            if not ((jtemp2 >= 0)): break
            randomColumn = randomFactory.getAbsoluteNextInt_1(tiledLayer.getColumns_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            randomRow = randomFactory.getAbsoluteNextInt_1(tiledLayer.getRows_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            geographicMapCellPosition = basicGeographicMapCellPositionFactory.getAt_2(randomColumn, randomRow)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if isDropAllowedAt_1(geographicMapCellPosition):
                self.list.add_1(geographicMapCellPosition)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processTick_1(allBinaryLayerManager):
    pass

