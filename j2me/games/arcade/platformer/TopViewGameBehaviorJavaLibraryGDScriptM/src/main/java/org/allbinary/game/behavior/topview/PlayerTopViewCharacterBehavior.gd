# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
class_name PlayerTopViewCharacterBehavior
extends TopViewCharacterBehavior

const jinterfaces_PlayerTopViewCharacterBehavior = " "
const jclassname_PlayerTopViewCharacterBehavior = "org.allbinary.game.behavior.topview.PlayerTopViewCharacterBehavior"
var logUtil = null

func jfields_PlayerTopViewCharacterBehavior():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PlayerTopViewCharacterBehavior_0():
    super.jinit_TopViewCharacterBehavior_0()
    self.jfields_PlayerTopViewCharacterBehavior()
    return self

func terrainEvent_6(layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition):
    TrackingEventHandler.getInstance_0().fireEvent_1(TrackingEventCircularStaticPool.getInstance_0().getNextInstance_1(layer))
    if JThrowable.any_pending and JThrowable.pending != null: return

func terrainMove_4(layer, geographicMapInterfaceArray, x, y):
    var basicGeographicMapUtil = BasicGeographicMapUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    basicGeographicMapUtil.setPosition_3(geographicMapInterfaceArray, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return

func moveIfOnScreen_3(layer, ax, ay):
    pass

func isTiledLayerMoveable_3(terrainTiledLayer, x, y):
    return (((((((int(terrainTiledLayer.getXP_0() + DisplayInfoSingleton.getInstance_0().getLastWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < terrainTiledLayer.getWidth_0()) or (x < 0))) and (((terrainTiledLayer.getXP_0() > 0) or (x > 0))))

