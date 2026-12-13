# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
class_name TopUBoundBounceAIFactory
extends JObject

const jinterfaces_TopUBoundBounceAIFactory = " ArtificialIntelligenceInterfaceFactoryInterface "
const jclassname_TopUBoundBounceAIFactory = "org.allbinary.game.ag.ai.TopUBoundBounceAIFactory"

func jfields_TopUBoundBounceAIFactory():
    return self

func jinit_TopUBoundBounceAIFactory_0():
    super.jinit_JObject_0()
    self.jfields_TopUBoundBounceAIFactory()
    return self

func getInstance_3(hashtable, ownerLayerInterface, gameInput):
    var velocityInterfaceCompositeInterface = ownerLayerInterface
    var velocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var maxDistancePerTick = ((velocityInterface.getMaxForwardVelocity_0() >> (velocityInterface.getVelocityXBasicDecimalP_0().getScaledFactor_0() & 31)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var halfWidth = (((int((((int((((int(ownerLayerInterface.getWidth_0() * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + maxDistancePerTick) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var halfHeight = (((int((((int((((int(ownerLayerInterface.getHeight_0() * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + maxDistancePerTick) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var point = PointFactory.getInstance_0().createXY_2(halfWidth, (((int(halfHeight + 60) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var displayInfo = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var rectangle = Rectangle.new().jinit_Rectangle_3(point, ((((int((((int(displayInfo.getLastWidth_0() - halfWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - point.getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), ((((int((((int(displayInfo.getLastHeight_0() - halfHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - point.getY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return BoundBounceAI.new().jinit_BoundBounceAI_4(ownerLayerInterface, gameInput, TopULayerBounds.new().jinit_TopULayerBounds_1(rectangle), ReverseVelocityBoundsVisitor.new().jinit_ReverseVelocityBoundsVisitor_1(ownerLayerInterface))

