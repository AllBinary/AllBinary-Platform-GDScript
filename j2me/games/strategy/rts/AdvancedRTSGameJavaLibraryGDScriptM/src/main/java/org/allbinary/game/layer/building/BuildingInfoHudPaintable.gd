# Generated Code Do Not Modify
# package org.allbinary.game.layer.building
class_name BuildingInfoHudPaintable
extends SelectionHudPaintable

const jinterfaces_BuildingInfoHudPaintable = " "
const jclassname_BuildingInfoHudPaintable = "org.allbinary.game.layer.building.BuildingInfoHudPaintable"
var logUtil = null
var HEALTH_pBuildingInfoHudPaintable = "Health:"
var productivityHud_pBuildingInfoHudPaintable = null
var efficiencyHud_pBuildingInfoHudPaintable = null
var healthHud_pBuildingInfoHudPaintable = null
var maxHealthHud_pBuildingInfoHudPaintable = null
var rtsLayer_pBuildingInfoHudPaintable = null
var currentHealth_pBuildingInfoHudPaintable = 0
static var instance = null
static func jget_instance():
    jclinit_BuildingInfoHudPaintable()
    return instance
static func jset_instance(value):
    jclinit_BuildingInfoHudPaintable()
    instance = value
    return value

static var jclinitstate_BuildingInfoHudPaintable = false
static func jclinit_BuildingInfoHudPaintable():
    if jclinitstate_BuildingInfoHudPaintable:
        return
    jclinitstate_BuildingInfoHudPaintable = true
    instance = BuildingInfoHudPaintable.new().jinit_BuildingInfoHudPaintable_0()

func jfields_BuildingInfoHudPaintable():
    self.logUtil = LogUtil.getInstance_0()
    self.rtsLayer_pBuildingInfoHudPaintable = NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER()
    return self

static func getInstance_0():
    jclinit_BuildingInfoHudPaintable()
    return BuildingInfoHudPaintable.instance

func jinit_BuildingInfoHudPaintable_0():
    jclinit_BuildingInfoHudPaintable()
    super.jinit_SelectionHudPaintable_0()
    self.jfields_BuildingInfoHudPaintable()
    var numberStringHudFactory = NumberStringHudFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var productivityHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
    var efficiencyHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
    var healthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
    var maxHealthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
    while true:
        var basicHudFactory = BasicHudFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basicColor = getBasicColorP_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var textX = self.textX
        var y = self.y
        productivityHud = BuildingNumberHud.new().jinit_BuildingNumberHud_9("Productivity:", 999, basicHudFactory, basicColor, textX, y, 1, 0, true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        efficiencyHud = BuildingNumberHud.new().jinit_BuildingNumberHud_9("Efficiency:", 999, basicHudFactory, basicColor, textX, y, 2, 0, false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        healthHud = BuildingNumberHud.new().jinit_BuildingNumberHud_9(self.HEALTH_pBuildingInfoHudPaintable, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        maxHealthHud = BuildingNumberHud.new().jinit_BuildingNumberHud_9("/ ", 99999, basicHudFactory, basicColor, textX, y, 3, (((int(J.s_length_0(self.HEALTH_pBuildingInfoHudPaintable) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.productivityHud_pBuildingInfoHudPaintable = productivityHud
    self.efficiencyHud_pBuildingInfoHudPaintable = efficiencyHud
    self.healthHud_pBuildingInfoHudPaintable = healthHud
    self.maxHealthHud_pBuildingInfoHudPaintable = maxHealthHud
    return self

func updateMeasurement_1(graphics):
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var totalLength = (((int(J.s_length_0(self.HEALTH_pBuildingInfoHudPaintable) + MathUtil.getInstance_0().getTotalDigits_1(self.currentHealth_pBuildingInfoHudPaintable)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxHealthHud_pBuildingInfoHudPaintable.setX_1((self.textX + MyFontProcessor.defaultStringWidth_2(font, totalLength)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor = MyFontProcessor.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setBasicColorP_1(basicColor):
    super.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.productivityHud_pBuildingInfoHudPaintable.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.efficiencyHud_pBuildingInfoHudPaintable.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.healthHud_pBuildingInfoHudPaintable.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxHealthHud_pBuildingInfoHudPaintable.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    super.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor.process_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.productivityHud_pBuildingInfoHudPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.efficiencyHud_pBuildingInfoHudPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.healthHud_pBuildingInfoHudPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxHealthHud_pBuildingInfoHudPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getAnimationInterface_0().paintXY_3(graphics, self.imageX, self.y)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSelectionInfo_0():
    var buildingLayer = self.rtsLayer_pBuildingInfoHudPaintable
    setName_1(buildingLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setAnimationInterface_1(buildingLayer.getVerticleBuildAnimationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.productivityHud_pBuildingInfoHudPaintable.set_1(buildingLayer.getProductivity_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.efficiencyHud_pBuildingInfoHudPaintable.set_1(J.jdiv(buildingLayer.getEfficiency_0(), 100))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.currentHealth_pBuildingInfoHudPaintable = buildingLayer.getHealthInterface_0().getHealth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.healthHud_pBuildingInfoHudPaintable.set_1(self.currentHealth_pBuildingInfoHudPaintable)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor = self.updateMyFontProcessor
    self.maxHealthHud_pBuildingInfoHudPaintable.set_1(buildingLayer.getHealthInterface_0().getMaxHealth_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRtsLayer_1(rtsLayer):
    self.rtsLayer_pBuildingInfoHudPaintable = rtsLayer
class BuildingNumberHud extends NumberStringHud:
    const jinterfaces_BuildingNumberHud = " "
    const jclassname_BuildingNumberHud = "org.allbinary.game.layer.building.BuildingNumberHud"
    var baseTextX_pBuildingNumberHud = 0
    var baseY_pBuildingNumberHud = 0
    var row_pBuildingNumberHud = 0
    var prefixLength_pBuildingNumberHud = 0
    var positionBeforeMeasurement_pBuildingNumberHud = false
    
    func jfields_BuildingNumberHud():
        return self
    
    func jinit_BuildingNumberHud_9(label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement):
        super.jinit_NumberStringHud_6(label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor)
        self.jfields_BuildingNumberHud()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.baseTextX_pBuildingNumberHud = baseTextX
        self.baseY_pBuildingNumberHud = baseY
        self.row_pBuildingNumberHud = row
        self.prefixLength_pBuildingNumberHud = prefixLength
        self.positionBeforeMeasurement_pBuildingNumberHud = positionBeforeMeasurement
        return self
    
    func updateMeasurement_1(graphics):
        if (not self.positionBeforeMeasurement_pBuildingNumberHud):
            super.updateMeasurement_1(graphics)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var font = graphics.getFont_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.updateMaxWidth = (((int(self.baseTextX_pBuildingNumberHud + (((int(self.prefixLength_pBuildingNumberHud * font.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.updateMaxHeight = (((int(self.baseY_pBuildingNumberHud + (((int(self.row_pBuildingNumberHud * font.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if self.positionBeforeMeasurement_pBuildingNumberHud:
            super.updateMeasurement_1(graphics)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

