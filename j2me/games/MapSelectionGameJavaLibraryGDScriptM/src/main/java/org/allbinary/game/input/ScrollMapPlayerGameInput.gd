# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name ScrollMapPlayerGameInput
extends PlayerGameInput

const jinterfaces_ScrollMapPlayerGameInput = " "
const jclassname_ScrollMapPlayerGameInput = "org.allbinary.game.input.ScrollMapPlayerGameInput"
var inputProcessorArray = null
var border = 150
var inputList = null
var isSingleKeyProcessing = false
var geographicMapInterface = null
var maxBottom = 0
var maxRight = 0
var scrollMapEvent = null

func jfields_ScrollMapPlayerGameInput():
    self.inputProcessorArray = J.jnewarray(InputFactory.getInstance_0().MAX, null)
    self.isSingleKeyProcessing = (Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().SINGLE_KEY_PRESS))
    self.scrollMapEvent = ScrollMapEvent.new().jinit_ScrollMapEvent_1(self)
    return self

func jinit_ScrollMapPlayerGameInput_3(geographicMapInterface, list, playerInputId):
    super.jinit_PlayerGameInput_3(list, BasicArrayListD.new().jinit_BasicArrayListD_0(), playerInputId)
    self.jfields_ScrollMapPlayerGameInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initInputProcessors_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.geographicMapInterface = geographicMapInterface
    self.inputList = list
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func move_2(dx, dy):
    var terrainTiledLayer = self.geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    terrainTiledLayer.moveDXY_2((((int(-dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.scrollMapEvent.setDxDy_2((((int(-dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    ScrollMapEventHandler.getInstance_0().fireEvent_1(self.scrollMapEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_0():
    self.maxBottom = getSpecialHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxRight = getSpecialWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func scrollMiddleX_0():
    var terrainTiledLayer = self.geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var displayInfo = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    move_2((((int(-terrainTiledLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (terrainTiledLayer.getWidth_0() < displayInfo.getLastWidth_0()):
        var diffX = ((((((int(displayInfo.getLastWidth_0() - terrainTiledLayer.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >> (1 & 31)))
        if JThrowable.any_pending and JThrowable.pending != null: return
        move_2((((int(-diffX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var diffX = ((((((int(terrainTiledLayer.getWidth_0() - displayInfo.getLastWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >> (1 & 31)))
        if JThrowable.any_pending and JThrowable.pending != null: return
        move_2(diffX, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func scrollY_1(anchor):
    var terrainTiledLayer = self.geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var displayInfo = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (anchor == Graphics.jget_TOP()):
        self.logUtil.putF_3("Top", self, "scrollY")
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (anchor == Graphics.jget_BOTTOM()):
        self.logUtil.putF_3("Bottom", self, "scrollY")
        if JThrowable.any_pending and JThrowable.pending != null: return
        var diffY = ((((int(terrainTiledLayer.getHeight_0() - displayInfo.getLastHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        move_2(0, diffY)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (anchor == Graphics.jget_VCENTER()):
        self.logUtil.putF_3("Center", self, "scrollY")
        if JThrowable.any_pending and JThrowable.pending != null: return
        var diffY = J.jdiv(((((int(terrainTiledLayer.getHeight_0() - displayInfo.getLastHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
        if JThrowable.any_pending and JThrowable.pending != null: return
        move_2(0, diffY)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("No Such Anchor Supported"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func up_0():
    var y = (((int(self.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0() - 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if keepOnMapMinY_1(y):
        move_2(0, (((int(-10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func down_0():
    var y = (((int((((int(-self.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if keepOnMapMaxY_1(y):
        move_2(0, 10)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func right_0():
    var x = (((int(self.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0() + 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if keepOnMapMinX_1(x):
        move_2(10, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func left_0():
    var x = (((int((((int(-self.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if keepOnMapMaxX_1(x):
        move_2((((int(-10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func initInputProcessors_0():
    self.inputProcessorArray[Canvas.jget_UP()] = ScrollMapUpGameInputProcessor.new().jinit_ScrollMapUpGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputProcessorArray[Canvas.jget_DOWN()] = ScrollMapDownGameInputProcessor.new().jinit_ScrollMapDownGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputProcessorArray[Canvas.jget_KEY_NUM9()] = ScrollMapRightGameInputProcessor.new().jinit_ScrollMapRightGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputProcessorArray[Canvas.jget_KEY_NUM7()] = ScrollMapLeftGameInputProcessor.new().jinit_ScrollMapLeftGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    GameInputProcessorUtil.init_1(self.inputProcessorArray)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processInputKey_1(key):
    self.inputProcessorArray[key].processEvent_2(AllBinaryGameLayerManager.getNullInstance_0(), GameKeyEvent.jget_NONE())
    if JThrowable.any_pending and JThrowable.pending != null: return

func processInput_1(layerManager):
    while true:
        var size = self.inputList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var key = 0
        if true:
            var index = 0
            while (index < size):
                var gameKeyEvent = self.inputList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                key = gameKeyEvent.getKey_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                processInputKey_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if self.isSingleKeyProcessing:
            clear_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            update_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.gameInputStrings.PROCESS_INPUT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getSpecialHeight_0():
    var terrainTiledLayer = self.geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var displayInfo = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (terrainTiledLayer.getHeight_0() > displayInfo.getLastHeight_0()):
        return (((int(terrainTiledLayer.getHeight_0() - displayInfo.getLastHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    else:
        return ((((int(displayInfo.getLastHeight_0() - terrainTiledLayer.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + terrainTiledLayer.getCellHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func getSpecialWidth_0():
    var terrainTiledLayer = self.geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var displayInfo = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (terrainTiledLayer.getWidth_0() > displayInfo.getLastWidth_0()):
        return (((int(terrainTiledLayer.getWidth_0() - displayInfo.getLastWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    else:
        return ((((int(displayInfo.getLastWidth_0() - terrainTiledLayer.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + terrainTiledLayer.getCellWidth_0())
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func keepOnMapMaxY_1(newY):
    var y = self.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (y > (((int(self.maxBottom + self.border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        return false
    else:
        return true

func keepOnMapMinY_1(newY):
    var y = self.geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (y < (((int(-self.border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        return false
    else:
        return true

func keepOnMapMaxX_1(newX):
    var x = self.geographicMapInterface.getAllBinaryTiledLayer_0().getXP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (x < (((int((((int(-self.maxRight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - self.border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        return false
    else:
        return true

func keepOnMapMinX_1(newX):
    var x = self.geographicMapInterface.getAllBinaryTiledLayer_0().getXP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (x > self.border):
        return false
    else:
        return true

