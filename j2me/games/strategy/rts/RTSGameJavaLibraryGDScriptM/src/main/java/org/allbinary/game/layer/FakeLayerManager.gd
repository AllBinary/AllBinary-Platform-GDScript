# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name FakeLayerManager
extends AllBinaryGameLayerManager

const jinterfaces_FakeLayerManager = " GeographicMapCompositeInterface "
const jclassname_FakeLayerManager = "org.allbinary.game.layer.FakeLayerManager"
var geographicMapInterfaceArray = null
var cachedGeographicMapCellTypes = null

func jfields_FakeLayerManager():
    self.geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
    self.cachedGeographicMapCellTypes = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
    return self

func jinit_FakeLayerManager_1(gameInfo):
    super.jinit_AllBinaryGameLayerManager_3(BasicColorFactory.getInstance_0().BLACK, BasicColorFactory.getInstance_0().WHITE, gameInfo)
    self.jfields_FakeLayerManager()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getGeographicMapInterface_0():
    return self.geographicMapInterfaceArray

func setGeographicMapInterface_1(geographicMapInterfaceArray):
    self.geographicMapInterfaceArray = geographicMapInterfaceArray
    self.cachedGeographicMapCellTypes = J.jnewarray(J.jlen(self.geographicMapInterfaceArray), null)

func geographicMapCellTypeArray_0():
    return self.cachedGeographicMapCellTypes

