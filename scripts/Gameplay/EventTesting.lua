print("=== Event Testing (Gameplay) Loading ===")

local function PrintEventWithArguments(event, argNames, ...)
    local totalArgs = select("#", ...) -- This captures the real count, even with nils

    if argNames == nil then
        argNames = {}
    end
    local arg_string = ""
    if totalArgs == 0 then
        arg_string = "None given"
    else
        for i = 1, totalArgs do
            -- Use tostring() so nil values print as "nil" instead of breaking the string
            if i > 1 then
                arg_string = arg_string .. ", "
            end
            local arg_name = argNames[i]
            if arg_name == nil then
                arg_name = tostring(i)
            end
            arg_string = arg_string .. arg_name .. ": " .. tostring(select(i, ...))
        end
    end
    print(
        event .. ": Turn: " .. Game.GetCurrentGameTurn() .. ", Arguments: " .. arg_string
    )
end

function ARXOrientationChanged(...)
    PrintEventWithArguments("Events.ARXOrientationChanged", nil, ...)
end

Events.ARXOrientationChanged.Add(ARXOrientationChanged)

function ARXTap(...)
    PrintEventWithArguments("Events.ARXTap", nil, ...)
end

Events.ARXTap.Add(ARXTap)

function AllianceAvailable(...)
    PrintEventWithArguments("Events.AllianceAvailable", nil, ...)
end

Events.AllianceAvailable.Add(AllianceAvailable)

function AllianceEnded(...)
    PrintEventWithArguments("Events.AllianceEnded", nil, ...)
end

Events.AllianceEnded.Add(AllianceEnded)

function AnarchyBegins(...)
    PrintEventWithArguments("Events.AnarchyBegins", nil, ...)
end

Events.AnarchyBegins.Add(AnarchyBegins)

function AnarchyEnds(...)
    PrintEventWithArguments("Events.AnarchyEnds", nil, ...)
end

Events.AnarchyEnds.Add(AnarchyEnds)

function BarbarianClanConversionDisabled(...)
    PrintEventWithArguments("Events.BarbarianClanConversionDisabled", nil, ...)
end

Events.BarbarianClanConversionDisabled.Add(BarbarianClanConversionDisabled)

function BarbarianClanConversionEnabled(...)
    PrintEventWithArguments("Events.BarbarianClanConversionEnabled", nil, ...)
end

Events.BarbarianClanConversionEnabled.Add(BarbarianClanConversionEnabled)

function BarbarianSpottedCity(...)
    PrintEventWithArguments("Events.BarbarianSpottedCity", nil, ...)
end

Events.BarbarianSpottedCity.Add(BarbarianSpottedCity)

function BeforeMultiplayerInviteProcessing(...)
    PrintEventWithArguments("Events.BeforeMultiplayerInviteProcessing", nil, ...)
end

Events.BeforeMultiplayerInviteProcessing.Add(BeforeMultiplayerInviteProcessing)

function BeginWonderReveal(...)
    PrintEventWithArguments("Events.BeginWonderReveal", nil, ...)
end

Events.BeginWonderReveal.Add(BeginWonderReveal)

function BeliefAdded(...)
    PrintEventWithArguments("Events.BeliefAdded", nil, ...)
end

Events.BeliefAdded.Add(BeliefAdded)

function BenchmarkEnd(...)
    PrintEventWithArguments("Events.BenchmarkEnd", nil, ...)
end

Events.BenchmarkEnd.Add(BenchmarkEnd)

function BenchmarkStart(...)
    PrintEventWithArguments("Events.BenchmarkStart", nil, ...)
end

Events.BenchmarkStart.Add(BenchmarkStart)

function BenchmarkToggleLookAt(...)
    PrintEventWithArguments("Events.BenchmarkToggleLookAt", nil, ...)
end

Events.BenchmarkToggleLookAt.Add(BenchmarkToggleLookAt)

function OnBuildingAddedToMap(...)
    -- correct arguments:
    -- iX, iY, buildingType, playerID, cityID, ?, ?
    -- 12	16	1	0	65536	0	0	nil	nil	nil
    local argNames = {"iX", "iY", "buildType", "playerID", "cityID"}
    PrintEventWithArguments("Events.BuildingAddedToMap", argNames, ...)
end

Events.BuildingAddedToMap.Add(OnBuildingAddedToMap)

function BuildingChanged(...)
    PrintEventWithArguments("Events.BuildingChanged", nil, ...)
end

Events.BuildingChanged.Add(BuildingChanged)

function CameraAnimationNotFound(...)
    PrintEventWithArguments("Events.CameraAnimationNotFound", nil, ...)
end

Events.CameraAnimationNotFound.Add(CameraAnimationNotFound)

function CameraAnimationStopped(...)
    PrintEventWithArguments("Events.CameraAnimationStopped", nil, ...)
end

Events.CameraAnimationStopped.Add(CameraAnimationStopped)

function Camera_Updated(...)
    PrintEventWithArguments("Events.Camera_Updated", nil, ...)
end

Events.Camera_Updated.Add(Camera_Updated)

function CapitalCityChanged(...)
    PrintEventWithArguments("Events.CapitalCityChanged", nil, ...)
end

Events.CapitalCityChanged.Add(CapitalCityChanged)

function OnCityAddedToMap(...)
    -- all extra arguments are nil
    local argNames = {"playerID", "cityID", "iX", "iY"}
    PrintEventWithArguments("Events.CityAddedToMap", argNames, ...)
end

Events.CityAddedToMap.Add(OnCityAddedToMap)

function CityCommandStarted(...)
    PrintEventWithArguments("Events.CityCommandStarted", nil, ...)
end

Events.CityCommandStarted.Add(CityCommandStarted)

function CityDefenseStatusChanged(...)
    PrintEventWithArguments("Events.CityDefenseStatusChanged", nil, ...)
end

Events.CityDefenseStatusChanged.Add(CityDefenseStatusChanged)

function CityFocusChanged(...)
    PrintEventWithArguments("Events.CityFocusChanged", nil, ...)
end

Events.CityFocusChanged.Add(CityFocusChanged)

function CityInitialized(...)
    PrintEventWithArguments("Events.CityInitialized", nil, ...)
end

Events.CityInitialized.Add(CityInitialized)

function CityLiberated(...)
    PrintEventWithArguments("Events.CityLiberated", nil, ...)
end

Events.CityLiberated.Add(CityLiberated)

function CityLoyaltyChanged(...)
    PrintEventWithArguments("Events.CityLoyaltyChanged", nil, ...)
end

Events.CityLoyaltyChanged.Add(CityLoyaltyChanged)

function CityMadePurchase(...)
    PrintEventWithArguments("Events.CityMadePurchase", nil, ...)
end

Events.CityMadePurchase.Add(CityMadePurchase)

function CityNameChanged(...)
    PrintEventWithArguments("Events.CityNameChanged", nil, ...)
end

Events.CityNameChanged.Add(CityNameChanged)

function CityOccupationChanged(...)
    PrintEventWithArguments("Events.CityOccupationChanged", nil, ...)
end

Events.CityOccupationChanged.Add(CityOccupationChanged)

function CityPopulationChanged(...)
    PrintEventWithArguments("Events.CityPopulationChanged", nil, ...)
end

Events.CityPopulationChanged.Add(CityPopulationChanged)

function CityPowerChanged(...)
    PrintEventWithArguments("Events.CityPowerChanged", nil, ...)
end

Events.CityPowerChanged.Add(CityPowerChanged)

function OnCityProductionChanged(...)
    -- a = type?  ie building, district, unit, project?
    -- b = type within type?  buildingType, districtType, unitType?
    -- c = -1 ???
    local argNames = {"playerID", "cityID"}
    PrintEventWithArguments("Events.CityProductionChanged", argNames, ...)
end

Events.CityProductionChanged.Add(OnCityProductionChanged)

function CityProductionCompleted(...)
    PrintEventWithArguments("Events.CityProductionCompleted", nil, ...)
end

Events.CityProductionCompleted.Add(CityProductionCompleted)

function CityProductionQueueChanged(...)
    PrintEventWithArguments("Events.CityProductionQueueChanged", nil, ...)
end

Events.CityProductionQueueChanged.Add(CityProductionQueueChanged)

function CityProductionUpdated(...)
    PrintEventWithArguments("Events.CityProductionUpdated", nil, ...)
end

Events.CityProductionUpdated.Add(CityProductionUpdated)

function CityProjectCompleted(...)
    PrintEventWithArguments("Events.CityProjectCompleted", nil, ...)
end

Events.CityProjectCompleted.Add(CityProjectCompleted)

function CityProjectCompletedNarrative(...)
    PrintEventWithArguments("Events.CityProjectCompletedNarrative", nil, ...)
end

Events.CityProjectCompletedNarrative.Add(CityProjectCompletedNarrative)

function CityReligionChanged(...)
    PrintEventWithArguments("Events.CityReligionChanged", nil, ...)
end

Events.CityReligionChanged.Add(CityReligionChanged)

function CityReligionFollowersChanged(...)
    PrintEventWithArguments("Events.CityReligionFollowersChanged", nil, ...)
end

Events.CityReligionFollowersChanged.Add(CityReligionFollowersChanged)

function CityRemovedFromMap(...)
    PrintEventWithArguments("Events.CityRemovedFromMap", nil, ...)
end

Events.CityRemovedFromMap.Add(CityRemovedFromMap)

function CitySelectionChanged(...)
    PrintEventWithArguments("Events.CitySelectionChanged", nil, ...)
end

Events.CitySelectionChanged.Add(CitySelectionChanged)

function CitySiegeStatusChanged(...)
    PrintEventWithArguments("Events.CitySiegeStatusChanged", nil, ...)
end

Events.CitySiegeStatusChanged.Add(CitySiegeStatusChanged)

function CityTileOwnershipChanged(...)
    PrintEventWithArguments("Events.CityTileOwnershipChanged", nil, ...)
end

Events.CityTileOwnershipChanged.Add(CityTileOwnershipChanged)

function CityTransfered(...)
    PrintEventWithArguments("Events.CityTransfered", nil, ...)
end

Events.CityTransfered.Add(CityTransfered)

function CityUnitsChanged(...)
    PrintEventWithArguments("Events.CityUnitsChanged", nil, ...)
end

Events.CityUnitsChanged.Add(CityUnitsChanged)

function CityVisibilityChanged(...)
    PrintEventWithArguments("Events.CityVisibilityChanged", nil, ...)
end

Events.CityVisibilityChanged.Add(CityVisibilityChanged)

function CityWorkerChanged(...)
    PrintEventWithArguments("Events.CityWorkerChanged", nil, ...)
end

Events.CityWorkerChanged.Add(CityWorkerChanged)

function CivicBoostTriggered(...)
    PrintEventWithArguments("Events.CivicBoostTriggered", nil, ...)
end

Events.CivicBoostTriggered.Add(CivicBoostTriggered)

function CivicChanged(...)
    PrintEventWithArguments("Events.CivicChanged", nil, ...)
end

Events.CivicChanged.Add(CivicChanged)

function OnCivicCompleted(...)
    -- 62	7	false	nil	nil
    local argNames = {"?", "iCivic"}
    PrintEventWithArguments("Events.CivicCompleted", argNames, ...)
end

Events.CivicCompleted.Add(OnCivicCompleted)

function CivicQueueChanged(...)
    PrintEventWithArguments("Events.CivicQueueChanged", nil, ...)
end

Events.CivicQueueChanged.Add(CivicQueueChanged)

function CivicsUnlocked(...)
    PrintEventWithArguments("Events.CivicsUnlocked", nil, ...)
end

Events.CivicsUnlocked.Add(CivicsUnlocked)

function CloudGameKilled(...)
    PrintEventWithArguments("Events.CloudGameKilled", nil, ...)
end

Events.CloudGameKilled.Add(CloudGameKilled)

function CloudGameQuit(...)
    PrintEventWithArguments("Events.CloudGameQuit", nil, ...)
end

Events.CloudGameQuit.Add(CloudGameQuit)

function CloudTurnCheckComplete(...)
    PrintEventWithArguments("Events.CloudTurnCheckComplete", nil, ...)
end

Events.CloudTurnCheckComplete.Add(CloudTurnCheckComplete)

function CloudUnseenCompleteCheckComplete(...)
    PrintEventWithArguments("Events.CloudUnseenCompleteCheckComplete", nil, ...)
end

Events.CloudUnseenCompleteCheckComplete.Add(CloudUnseenCompleteCheckComplete)

function CombatVisBegin(...)
    PrintEventWithArguments("Events.CombatVisBegin", nil, ...)
end

Events.CombatVisBegin.Add(CombatVisBegin)

function CombatVisEnd(...)
    PrintEventWithArguments("Events.CombatVisEnd", nil, ...)
end

Events.CombatVisEnd.Add(CombatVisEnd)

function CorporationAdded(...)
    PrintEventWithArguments("Events.CorporationAdded", nil, ...)
end

Events.CorporationAdded.Add(CorporationAdded)

function CorporationNameChanged(...)
    PrintEventWithArguments("Events.CorporationNameChanged", nil, ...)
end

Events.CorporationNameChanged.Add(CorporationNameChanged)

function CrossPlayDisplayMessage(...)
    PrintEventWithArguments("Events.CrossPlayDisplayMessage", nil, ...)
end

Events.CrossPlayDisplayMessage.Add(CrossPlayDisplayMessage)

function CrossPlayLoginStateUpdated(...)
    PrintEventWithArguments("Events.CrossPlayLoginStateUpdated", nil, ...)
end

Events.CrossPlayLoginStateUpdated.Add(CrossPlayLoginStateUpdated)

function CrossPlayServersConnected(...)
    PrintEventWithArguments("Events.CrossPlayServersConnected", nil, ...)
end

Events.CrossPlayServersConnected.Add(CrossPlayServersConnected)

function CrossPlayServersDisconnected(...)
    PrintEventWithArguments("Events.CrossPlayServersDisconnected", nil, ...)
end

Events.CrossPlayServersDisconnected.Add(CrossPlayServersDisconnected)

function CulturalIdentityCityConverted(...)
    PrintEventWithArguments("Events.CulturalIdentityCityConverted", nil, ...)
end

Events.CulturalIdentityCityConverted.Add(CulturalIdentityCityConverted)

function CulturalIdentityConversionOutcomeChanged(...)
    PrintEventWithArguments("Events.CulturalIdentityConversionOutcomeChanged", nil, ...)
end

Events.CulturalIdentityConversionOutcomeChanged.Add(CulturalIdentityConversionOutcomeChanged)

function CultureYieldChanged(...)
    PrintEventWithArguments("Events.CultureYieldChanged", nil, ...)
end

Events.CultureYieldChanged.Add(CultureYieldChanged)

function CycleUnitSelectionRequest(...)
    PrintEventWithArguments("Events.CycleUnitSelectionRequest", nil, ...)
end

Events.CycleUnitSelectionRequest.Add(CycleUnitSelectionRequest)

function DiplomacyDealEnacted(...)
    PrintEventWithArguments("Events.DiplomacyDealEnacted", nil, ...)
end

Events.DiplomacyDealEnacted.Add(DiplomacyDealEnacted)

function DiplomacyDeclareWar(...)
    PrintEventWithArguments("Events.DiplomacyDeclareWar", nil, ...)
end

Events.DiplomacyDeclareWar.Add(DiplomacyDeclareWar)

function DiplomacyIncomingDeal(...)
    PrintEventWithArguments("Events.DiplomacyIncomingDeal", nil, ...)
end

Events.DiplomacyIncomingDeal.Add(DiplomacyIncomingDeal)

function DiplomacyMakePeace(...)
    PrintEventWithArguments("Events.DiplomacyMakePeace", nil, ...)
end

Events.DiplomacyMakePeace.Add(DiplomacyMakePeace)

function DiplomacyMeet(...)
    PrintEventWithArguments("Events.DiplomacyMeet", nil, ...)
end

Events.DiplomacyMeet.Add(DiplomacyMeet)

function DiplomacyMeetMajors(...)
    PrintEventWithArguments("Events.DiplomacyMeetMajors", nil, ...)
end

Events.DiplomacyMeetMajors.Add(DiplomacyMeetMajors)

function DiplomacyRefusePeace(...)
    PrintEventWithArguments("Events.DiplomacyRefusePeace", nil, ...)
end

Events.DiplomacyRefusePeace.Add(DiplomacyRefusePeace)

function DiplomacyRelationshipChanged(...)
    PrintEventWithArguments("Events.DiplomacyRelationshipChanged", nil, ...)
end

Events.DiplomacyRelationshipChanged.Add(DiplomacyRelationshipChanged)

function DiplomacySessionClosed(...)
    PrintEventWithArguments("Events.DiplomacySessionClosed", nil, ...)
end

Events.DiplomacySessionClosed.Add(DiplomacySessionClosed)

function DiplomacyStatement(...)
    PrintEventWithArguments("Events.DiplomacyStatement", nil, ...)
end

Events.DiplomacyStatement.Add(DiplomacyStatement)

function OnDistrictAddedToMap(...)
    -- added more arguments as all had values that need researched
    -- -1851407529	1537796075	100	3
    local argNames = {"playerID", "districtID", "cityID", "iX", "iY", "districtType"}
    PrintEventWithArguments("Events.DistrictAddedToMap", argNames, ...)
end

Events.DistrictAddedToMap.Add(OnDistrictAddedToMap)

function DistrictBuildProgressChanged(...)
    PrintEventWithArguments("Events.DistrictBuildProgressChanged", nil, ...)
end

Events.DistrictBuildProgressChanged.Add(DistrictBuildProgressChanged)

function DistrictCombatChanged(...)
    PrintEventWithArguments("Events.DistrictCombatChanged", nil, ...)
end

Events.DistrictCombatChanged.Add(DistrictCombatChanged)

function DistrictDamageChanged(...)
    PrintEventWithArguments("Events.DistrictDamageChanged", nil, ...)
end

Events.DistrictDamageChanged.Add(DistrictDamageChanged)

function DistrictPillaged(...)
    PrintEventWithArguments("Events.DistrictPillaged", nil, ...)
end

Events.DistrictPillaged.Add(DistrictPillaged)

function DistrictRemovedFromMap(...)
    PrintEventWithArguments("Events.DistrictRemovedFromMap", nil, ...)
end

Events.DistrictRemovedFromMap.Add(DistrictRemovedFromMap)

function DistrictUnitsChanged(...)
    PrintEventWithArguments("Events.DistrictUnitsChanged", nil, ...)
end

Events.DistrictUnitsChanged.Add(DistrictUnitsChanged)

function DistrictVisibilityChanged(...)
    PrintEventWithArguments("Events.DistrictVisibilityChanged", nil, ...)
end

Events.DistrictVisibilityChanged.Add(DistrictVisibilityChanged)

function EOSInviteReceived(...)
    PrintEventWithArguments("Events.EOSInviteReceived", nil, ...)
end

Events.EOSInviteReceived.Add(EOSInviteReceived)

function EmergenciesUpdated(...)
    PrintEventWithArguments("Events.EmergenciesUpdated", nil, ...)
end

Events.EmergenciesUpdated.Add(EmergenciesUpdated)

function EmergencyAvailable(...)
    PrintEventWithArguments("Events.EmergencyAvailable", nil, ...)
end

Events.EmergencyAvailable.Add(EmergencyAvailable)

function EmergencyCompleted(...)
    PrintEventWithArguments("Events.EmergencyCompleted", nil, ...)
end

Events.EmergencyCompleted.Add(EmergencyCompleted)

function EmergencyRejected(...)
    PrintEventWithArguments("Events.EmergencyRejected", nil, ...)
end

Events.EmergencyRejected.Add(EmergencyRejected)

function EmergencyStarted(...)
    PrintEventWithArguments("Events.EmergencyStarted", nil, ...)
end

Events.EmergencyStarted.Add(EmergencyStarted)

function EndTurnBlockingChanged(...)
    PrintEventWithArguments("Events.EndTurnBlockingChanged", nil, ...)
end

Events.EndTurnBlockingChanged.Add(EndTurnBlockingChanged)

function EndTurnDirty(...)
    PrintEventWithArguments("Events.EndTurnDirty", nil, ...)
end

Events.EndTurnDirty.Add(EndTurnDirty)

function EndWonderReveal(...)
    PrintEventWithArguments("Events.EndWonderReveal", nil, ...)
end

Events.EndWonderReveal.Add(EndWonderReveal)

function EventPopupRequest(...)
    PrintEventWithArguments("Events.EventPopupRequest", nil, ...)
end

Events.EventPopupRequest.Add(EventPopupRequest)

function EventPopupResponse(...)
    PrintEventWithArguments("Events.EventPopupResponse", nil, ...)
end

Events.EventPopupResponse.Add(EventPopupResponse)

function ExitToMainMenu(...)
    PrintEventWithArguments("Events.ExitToMainMenu", nil, ...)
end

Events.ExitToMainMenu.Add(ExitToMainMenu)

function FaithChanged(...)
    PrintEventWithArguments("Events.FaithChanged", nil, ...)
end

Events.FaithChanged.Add(FaithChanged)

function FavorChanged(...)
    PrintEventWithArguments("Events.FavorChanged", nil, ...)
end

Events.FavorChanged.Add(FavorChanged)

function FeatureAddedToMap(...)
    PrintEventWithArguments("Events.FeatureAddedToMap", nil, ...)
end

Events.FeatureAddedToMap.Add(FeatureAddedToMap)

function FeatureChanged(...)
    PrintEventWithArguments("Events.FeatureChanged", nil, ...)
end

Events.FeatureChanged.Add(FeatureChanged)

function FeatureRemovedFromMap(...)
    PrintEventWithArguments("Events.FeatureRemovedFromMap", nil, ...)
end

Events.FeatureRemovedFromMap.Add(FeatureRemovedFromMap)

function FinishedGameplayContentConfigure(...)
    PrintEventWithArguments("Events.FinishedGameplayContentConfigure", nil, ...)
end

Events.FinishedGameplayContentConfigure.Add(FinishedGameplayContentConfigure)

function FiraxisLiveActivate(...)
    PrintEventWithArguments("Events.FiraxisLiveActivate", nil, ...)
end

Events.FiraxisLiveActivate.Add(FiraxisLiveActivate)

function FloodplainRevealed(...)
    PrintEventWithArguments("Events.FloodplainRevealed", nil, ...)
end

Events.FloodplainRevealed.Add(FloodplainRevealed)

function FrontEndPopup(...)
    PrintEventWithArguments("Events.FrontEndPopup", nil, ...)
end

Events.FrontEndPopup.Add(FrontEndPopup)

function GameConfigChanged(...)
    PrintEventWithArguments("Events.GameConfigChanged", nil, ...)
end

Events.GameConfigChanged.Add(GameConfigChanged)

function GameCoreEventPlaybackComplete(...)
    PrintEventWithArguments("Events.GameCoreEventPlaybackComplete", nil, ...)
end

Events.GameCoreEventPlaybackComplete.Add(GameCoreEventPlaybackComplete)

function GameCoreEventPublishComplete(...)
    PrintEventWithArguments("Events.GameCoreEventPublishComplete", nil, ...)
end

-- Spammy
--Events.GameCoreEventPublishComplete.Add(GameCoreEventPublishComplete)

function GameEraChanged(...)
    PrintEventWithArguments("Events.GameEraChanged", nil, ...)
end

Events.GameEraChanged.Add(GameEraChanged)

function GamePauseStateChanged(...)
    PrintEventWithArguments("Events.GamePauseStateChanged", nil, ...)
end

Events.GamePauseStateChanged.Add(GamePauseStateChanged)

function GamepadActiveChanged(...)
    PrintEventWithArguments("Events.GamepadActiveChanged", nil, ...)
end

Events.GamepadActiveChanged.Add(GamepadActiveChanged)

function GeothermalFissureRevealed(...)
    PrintEventWithArguments("Events.GeothermalFissureRevealed", nil, ...)
end

Events.GeothermalFissureRevealed.Add(GeothermalFissureRevealed)

function GoodyHutReward(...)
    PrintEventWithArguments("Events.GoodyHutReward", nil, ...)
end

Events.GoodyHutReward.Add(GoodyHutReward)

function GovDistrictPolicyUnlocked(...)
    PrintEventWithArguments("Events.GovDistrictPolicyUnlocked", nil, ...)
end

Events.GovDistrictPolicyUnlocked.Add(GovDistrictPolicyUnlocked)

function GovernmentChanged(...)
    PrintEventWithArguments("Events.GovernmentChanged", nil, ...)
end

Events.GovernmentChanged.Add(GovernmentChanged)

function GovernmentPolicyChanged(...)
    PrintEventWithArguments("Events.GovernmentPolicyChanged", nil, ...)
end

Events.GovernmentPolicyChanged.Add(GovernmentPolicyChanged)

function GovernmentPolicyObsoleted(...)
    PrintEventWithArguments("Events.GovernmentPolicyObsoleted", nil, ...)
end

Events.GovernmentPolicyObsoleted.Add(GovernmentPolicyObsoleted)

function GovernorAppointed(...)
    PrintEventWithArguments("Events.GovernorAppointed", nil, ...)
end

Events.GovernorAppointed.Add(GovernorAppointed)

function GovernorAssigned(...)
    PrintEventWithArguments("Events.GovernorAssigned", nil, ...)
end

Events.GovernorAssigned.Add(GovernorAssigned)

function GovernorChanged(...)
    PrintEventWithArguments("Events.GovernorChanged", nil, ...)
end

Events.GovernorChanged.Add(GovernorChanged)

function GovernorEjected(...)
    PrintEventWithArguments("Events.GovernorEjected", nil, ...)
end

Events.GovernorEjected.Add(GovernorEjected)

function GovernorPointsChanged(...)
    PrintEventWithArguments("Events.GovernorPointsChanged", nil, ...)
end

Events.GovernorPointsChanged.Add(GovernorPointsChanged)

function GovernorPromoted(...)
    PrintEventWithArguments("Events.GovernorPromoted", nil, ...)
end

Events.GovernorPromoted.Add(GovernorPromoted)

function GreatPeoplePointsChanged(...)
    PrintEventWithArguments("Events.GreatPeoplePointsChanged", nil, ...)
end

Events.GreatPeoplePointsChanged.Add(GreatPeoplePointsChanged)

function GreatWorkCreated(...)
    PrintEventWithArguments("Events.GreatWorkCreated", nil, ...)
end

Events.GreatWorkCreated.Add(GreatWorkCreated)

function GreatWorkMoved(...)
    PrintEventWithArguments("Events.GreatWorkMoved", nil, ...)
end

Events.GreatWorkMoved.Add(GreatWorkMoved)

function HideLeaderScreen(...)
    PrintEventWithArguments("Events.HideLeaderScreen", nil, ...)
end

Events.HideLeaderScreen.Add(HideLeaderScreen)

function HostPlayTogetherGame(...)
    PrintEventWithArguments("Events.HostPlayTogetherGame", nil, ...)
end

Events.HostPlayTogetherGame.Add(HostPlayTogetherGame)

function ImprovementActivated(...)
    PrintEventWithArguments("Events.ImprovementActivated", nil, ...)
end

Events.ImprovementActivated.Add(ImprovementActivated)

function ImprovementAddedToMap(...)
    PrintEventWithArguments("Events.ImprovementAddedToMap", nil, ...)
end

Events.ImprovementAddedToMap.Add(ImprovementAddedToMap)

function ImprovementChanged(...)
    PrintEventWithArguments("Events.ImprovementChanged", nil, ...)
end

Events.ImprovementChanged.Add(ImprovementChanged)

function ImprovementRemovedFromMap(...)
    PrintEventWithArguments("Events.ImprovementRemovedFromMap", nil, ...)
end

Events.ImprovementRemovedFromMap.Add(ImprovementRemovedFromMap)

function ImprovementVisibilityChanged(...)
    PrintEventWithArguments("Events.ImprovementVisibilityChanged", nil, ...)
end

Events.ImprovementVisibilityChanged.Add(ImprovementVisibilityChanged)

function InfluenceChanged(...)
    PrintEventWithArguments("Events.InfluenceChanged", nil, ...)
end

Events.InfluenceChanged.Add(InfluenceChanged)

function InfluenceGiven(...)
    PrintEventWithArguments("Events.InfluenceGiven", nil, ...)
end

Events.InfluenceGiven.Add(InfluenceGiven)

function InputActionFinished(...)
    PrintEventWithArguments("Events.InputActionFinished", nil, ...)
end

Events.InputActionFinished.Add(InputActionFinished)

function InputActionStarted(...)
    PrintEventWithArguments("Events.InputActionStarted", nil, ...)
end

Events.InputActionStarted.Add(InputActionStarted)

function InputActionTriggered(...)
    PrintEventWithArguments("Events.InputActionTriggered", nil, ...)
end

Events.InputActionTriggered.Add(InputActionTriggered)

function InputGestureRecorded(...)
    PrintEventWithArguments("Events.InputGestureRecorded", nil, ...)
end

Events.InputGestureRecorded.Add(InputGestureRecorded)

function InterfaceModeChanged(...)
    PrintEventWithArguments("Events.InterfaceModeChanged", nil, ...)
end

Events.InterfaceModeChanged.Add(InterfaceModeChanged)

function KickVoteComplete(...)
    PrintEventWithArguments("Events.KickVoteComplete", nil, ...)
end

Events.KickVoteComplete.Add(KickVoteComplete)

function KickVoteStarted(...)
    PrintEventWithArguments("Events.KickVoteStarted", nil, ...)
end

Events.KickVoteStarted.Add(KickVoteStarted)

function LeaderAnimationComplete(...)
    PrintEventWithArguments("Events.LeaderAnimationComplete", nil, ...)
end

Events.LeaderAnimationComplete.Add(LeaderAnimationComplete)

function LeaderPopup(...)
    PrintEventWithArguments("Events.LeaderPopup", nil, ...)
end

--Events.LeaderPopup.Add(LeaderPopup)

function LeaderScreenFinishedLoading(...)
    PrintEventWithArguments("Events.LeaderScreenFinishedLoading", nil, ...)
end

Events.LeaderScreenFinishedLoading.Add(LeaderScreenFinishedLoading)

function LeaveGameComplete(...)
    PrintEventWithArguments("Events.LeaveGameComplete", nil, ...)
end

Events.LeaveGameComplete.Add(LeaveGameComplete)

function LensChanged(...)
    PrintEventWithArguments("Events.LensChanged", nil, ...)
end

Events.LensChanged.Add(LensChanged)

function LensLayerOff(...)
    PrintEventWithArguments("Events.LensLayerOff", nil, ...)
end

Events.LensLayerOff.Add(LensLayerOff)

function LensLayerOn(...)
    PrintEventWithArguments("Events.LensLayerOn", nil, ...)
end

Events.LensLayerOn.Add(LensLayerOn)

function LevyCounterChanged(...)
    PrintEventWithArguments("Events.LevyCounterChanged", nil, ...)
end

Events.LevyCounterChanged.Add(LevyCounterChanged)

function LoadComplete(...)
    PrintEventWithArguments("Events.LoadComplete", nil, ...)
end

Events.LoadComplete.Add(LoadComplete)

function LoadGameViewStateDone(...)
    PrintEventWithArguments("Events.LoadGameViewStateDone", nil, ...)
end

Events.LoadGameViewStateDone.Add(LoadGameViewStateDone)

function OnLoadScreenClose(...)
    -- no arguments?
    PrintEventWithArguments("Events.LoadScreenClose", nil, ...)
end

Events.LoadScreenClose.Add(OnLoadScreenClose)

function LoadScreenContentReady(...)
    PrintEventWithArguments("Events.LoadScreenContentReady", nil, ...)
end

Events.LoadScreenContentReady.Add(LoadScreenContentReady)

function LocalPlayerChanged(...)
    PrintEventWithArguments("Events.LocalPlayerChanged", nil, ...)
end

Events.LocalPlayerChanged.Add(LocalPlayerChanged)

function LocalPlayerTurnBegin(...)
    PrintEventWithArguments("Events.LocalPlayerTurnBegin", nil, ...)
end

Events.LocalPlayerTurnBegin.Add(LocalPlayerTurnBegin)

function LocalPlayerTurnEnd(...)
    PrintEventWithArguments("Events.LocalPlayerTurnEnd", nil, ...)
end

Events.LocalPlayerTurnEnd.Add(LocalPlayerTurnEnd)

function LocalPlayerTurnUnready(...)
    PrintEventWithArguments("Events.LocalPlayerTurnUnready", nil, ...)
end

Events.LocalPlayerTurnUnready.Add(LocalPlayerTurnUnready)

function MapMaxMajorPlayersChanged(...)
    PrintEventWithArguments("Events.MapMaxMajorPlayersChanged", nil, ...)
end

Events.MapMaxMajorPlayersChanged.Add(MapMaxMajorPlayersChanged)

function MapMinMajorPlayersChanged(...)
    PrintEventWithArguments("Events.MapMinMajorPlayersChanged", nil, ...)
end

Events.MapMinMajorPlayersChanged.Add(MapMinMajorPlayersChanged)

function MapYieldsChanged(...)
    PrintEventWithArguments("Events.MapYieldsChanged", nil, ...)
end

Events.MapYieldsChanged.Add(MapYieldsChanged)

function MarketingPushDataUpdated(...)
    PrintEventWithArguments("Events.MarketingPushDataUpdated", nil, ...)
end

Events.MarketingPushDataUpdated.Add(MarketingPushDataUpdated)

function MatchEndTurnComplete(...)
    PrintEventWithArguments("Events.MatchEndTurnComplete", nil, ...)
end

Events.MatchEndTurnComplete.Add(MatchEndTurnComplete)

function ModStatusUpdated(...)
    PrintEventWithArguments("Events.ModStatusUpdated", nil, ...)
end

Events.ModStatusUpdated.Add(ModStatusUpdated)

function MultiplayerChat(...)
    PrintEventWithArguments("Events.MultiplayerChat", nil, ...)
end

Events.MultiplayerChat.Add(MultiplayerChat)

function MultiplayerConnectionFailed(...)
    PrintEventWithArguments("Events.MultiplayerConnectionFailed", nil, ...)
end

--Events.MultiplayerConnectionFailed.Add(MultiplayerConnectionFailed)

function MultiplayerGameAbandoned(...)
    PrintEventWithArguments("Events.MultiplayerGameAbandoned", nil, ...)
end

Events.MultiplayerGameAbandoned.Add(MultiplayerGameAbandoned)

function MultiplayerGameLastPlayer(...)
    PrintEventWithArguments("Events.MultiplayerGameLastPlayer", nil, ...)
end

Events.MultiplayerGameLastPlayer.Add(MultiplayerGameLastPlayer)

function MultiplayerGameLaunchFailed(...)
    PrintEventWithArguments("Events.MultiplayerGameLaunchFailed", nil, ...)
end

Events.MultiplayerGameLaunchFailed.Add(MultiplayerGameLaunchFailed)

function MultiplayerGameLaunched(...)
    PrintEventWithArguments("Events.MultiplayerGameLaunched", nil, ...)
end

Events.MultiplayerGameLaunched.Add(MultiplayerGameLaunched)

function MultiplayerGameListClear(...)
    PrintEventWithArguments("Events.MultiplayerGameListClear", nil, ...)
end

Events.MultiplayerGameListClear.Add(MultiplayerGameListClear)

function MultiplayerGameListComplete(...)
    PrintEventWithArguments("Events.MultiplayerGameListComplete", nil, ...)
end

Events.MultiplayerGameListComplete.Add(MultiplayerGameListComplete)

function MultiplayerGameListUpdated(...)
    PrintEventWithArguments("Events.MultiplayerGameListUpdated", nil, ...)
end

Events.MultiplayerGameListUpdated.Add(MultiplayerGameListUpdated)

function MultiplayerHostMigrated(...)
    PrintEventWithArguments("Events.MultiplayerHostMigrated", nil, ...)
end

Events.MultiplayerHostMigrated.Add(MultiplayerHostMigrated)

function MultiplayerJoinGameComplete(...)
    PrintEventWithArguments("Events.MultiplayerJoinGameComplete", nil, ...)
end

Events.MultiplayerJoinGameComplete.Add(MultiplayerJoinGameComplete)

function MultiplayerJoinRoomAttempt(...)
    PrintEventWithArguments("Events.MultiplayerJoinRoomAttempt", nil, ...)
end

Events.MultiplayerJoinRoomAttempt.Add(MultiplayerJoinRoomAttempt)

function MultiplayerJoinRoomComplete(...)
    PrintEventWithArguments("Events.MultiplayerJoinRoomComplete", nil, ...)
end

Events.MultiplayerJoinRoomComplete.Add(MultiplayerJoinRoomComplete)

function MultiplayerJoinRoomFailed(...)
    PrintEventWithArguments("Events.MultiplayerJoinRoomFailed", nil, ...)
end

Events.MultiplayerJoinRoomFailed.Add(MultiplayerJoinRoomFailed)

function MultiplayerMatchHostMigrated(...)
    PrintEventWithArguments("Events.MultiplayerMatchHostMigrated", nil, ...)
end

Events.MultiplayerMatchHostMigrated.Add(MultiplayerMatchHostMigrated)

function MultiplayerMatchmakingFailed(...)
    PrintEventWithArguments("Events.MultiplayerMatchmakingFailed", nil, ...)
end

Events.MultiplayerMatchmakingFailed.Add(MultiplayerMatchmakingFailed)

function MultiplayerNetRegistered(...)
    PrintEventWithArguments("Events.MultiplayerNetRegistered", nil, ...)
end

--Events.MultiplayerNetRegistered.Add(MultiplayerNetRegistered)

function MultiplayerPingTimesChanged(...)
    PrintEventWithArguments("Events.MultiplayerPingTimesChanged", nil, ...)
end

Events.MultiplayerPingTimesChanged.Add(MultiplayerPingTimesChanged)

function MultiplayerPlayerConnected(...)
    PrintEventWithArguments("Events.MultiplayerPlayerConnected", nil, ...)
end

Events.MultiplayerPlayerConnected.Add(MultiplayerPlayerConnected)

function MultiplayerPostPlayerDisconnected(...)
    PrintEventWithArguments("Events.MultiplayerPostPlayerDisconnected", nil, ...)
end

Events.MultiplayerPostPlayerDisconnected.Add(MultiplayerPostPlayerDisconnected)

function MultiplayerPrePlayerDisconnected(...)
    PrintEventWithArguments("Events.MultiplayerPrePlayerDisconnected", nil, ...)
end

Events.MultiplayerPrePlayerDisconnected.Add(MultiplayerPrePlayerDisconnected)

function MultiplayerSnapshotProcessed(...)
    PrintEventWithArguments("Events.MultiplayerSnapshotProcessed", nil, ...)
end

Events.MultiplayerSnapshotProcessed.Add(MultiplayerSnapshotProcessed)

function MultiplayerSnapshotRequested(...)
    PrintEventWithArguments("Events.MultiplayerSnapshotRequested", nil, ...)
end

Events.MultiplayerSnapshotRequested.Add(MultiplayerSnapshotRequested)

function My2KActivate(...)
    PrintEventWithArguments("Events.My2KActivate", nil, ...)
end

Events.My2KActivate.Add(My2KActivate)

function My2KLinkAccountResult(...)
    PrintEventWithArguments("Events.My2KLinkAccountResult", nil, ...)
end

Events.My2KLinkAccountResult.Add(My2KLinkAccountResult)

function NationalParkAdded(...)
    PrintEventWithArguments("Events.NationalParkAdded", nil, ...)
end

Events.NationalParkAdded.Add(NationalParkAdded)

function NationalParkRemoved(...)
    PrintEventWithArguments("Events.NationalParkRemoved", nil, ...)
end

Events.NationalParkRemoved.Add(NationalParkRemoved)

function NaturalWonderRevealed(...)
    PrintEventWithArguments("Events.NaturalWonderRevealed", nil, ...)
end

Events.NaturalWonderRevealed.Add(NaturalWonderRevealed)

function NotificationActivated(...)
    PrintEventWithArguments("Events.NotificationActivated", nil, ...)
end

Events.NotificationActivated.Add(NotificationActivated)

function NotificationAdded(...)
    PrintEventWithArguments("Events.NotificationAdded", nil, ...)
end

Events.NotificationAdded.Add(NotificationAdded)

function NotificationDismissed(...)
    PrintEventWithArguments("Events.NotificationDismissed", nil, ...)
end

Events.NotificationDismissed.Add(NotificationDismissed)

function NotificationRefreshRequested(...)
    PrintEventWithArguments("Events.NotificationRefreshRequested", nil, ...)
end

Events.NotificationRefreshRequested.Add(NotificationRefreshRequested)

function ObjectPairing(...)
    PrintEventWithArguments("Events.ObjectPairing", nil, ...)
end

Events.ObjectPairing.Add(ObjectPairing)

function OptionChangeRequiresAppRestart(...)
    PrintEventWithArguments("Events.OptionChangeRequiresAppRestart", nil, ...)
end

Events.OptionChangeRequiresAppRestart.Add(OptionChangeRequiresAppRestart)

function OptionChangeRequiresGameRestart(...)
    PrintEventWithArguments("Events.OptionChangeRequiresGameRestart", nil, ...)
end

Events.OptionChangeRequiresGameRestart.Add(OptionChangeRequiresGameRestart)

function OptionChangeRequiresResolutionAck(...)
    PrintEventWithArguments("Events.OptionChangeRequiresResolutionAck", nil, ...)
end

Events.OptionChangeRequiresResolutionAck.Add(OptionChangeRequiresResolutionAck)

function OverlaySystemInitialized(...)
    PrintEventWithArguments("Events.OverlaySystemInitialized", nil, ...)
end

Events.OverlaySystemInitialized.Add(OverlaySystemInitialized)

function PantheonFounded(...)
    PrintEventWithArguments("Events.PantheonFounded", nil, ...)
end

Events.PantheonFounded.Add(PantheonFounded)

function PhaseBegin(...)
    PrintEventWithArguments("Events.PhaseBegin", nil, ...)
end

Events.PhaseBegin.Add(PhaseBegin)

function PlayerAgeChanged(...)
    PrintEventWithArguments("Events.PlayerAgeChanged", nil, ...)
end

Events.PlayerAgeChanged.Add(PlayerAgeChanged)

function PlayerDarkAgeChanged(...)
    PrintEventWithArguments("Events.PlayerDarkAgeChanged", nil, ...)
end

Events.PlayerDarkAgeChanged.Add(PlayerDarkAgeChanged)

function PlayerDefeat(...)
    PrintEventWithArguments("Events.PlayerDefeat", nil, ...)
end

Events.PlayerDefeat.Add(PlayerDefeat)

function PlayerDestroyed(...)
    PrintEventWithArguments("Events.PlayerDestroyed", nil, ...)
end

Events.PlayerDestroyed.Add(PlayerDestroyed)

function PlayerEraChanged(...)
    PrintEventWithArguments("Events.PlayerEraChanged", nil, ...)
end

Events.PlayerEraChanged.Add(PlayerEraChanged)

function PlayerEraTransitionBegins(...)
    PrintEventWithArguments("Events.PlayerEraTransitionBegins", nil, ...)
end

Events.PlayerEraTransitionBegins.Add(PlayerEraTransitionBegins)

function PlayerInfoChanged(...)
    PrintEventWithArguments("Events.PlayerInfoChanged", nil, ...)
end

Events.PlayerInfoChanged.Add(PlayerInfoChanged)

function PlayerIntroduced(...)
    PrintEventWithArguments("Events.PlayerIntroduced", nil, ...)
end

Events.PlayerIntroduced.Add(PlayerIntroduced)

function PlayerOperationComplete(...)
    PrintEventWithArguments("Events.PlayerOperationComplete", nil, ...)
end

Events.PlayerOperationComplete.Add(PlayerOperationComplete)

function PlayerResourceChanged(...)
    PrintEventWithArguments("Events.PlayerResourceChanged", nil, ...)
end

Events.PlayerResourceChanged.Add(PlayerResourceChanged)

function PlayerRestored(...)
    PrintEventWithArguments("Events.PlayerRestored", nil, ...)
end

Events.PlayerRestored.Add(PlayerRestored)

function OnPlayerTurnActivated(...)
    -- a is boolean?
    local argNames = {"playerID"}
    PrintEventWithArguments("Events.PlayerTurnActivated", argNames, ...)
end

Events.PlayerTurnActivated.Add(OnPlayerTurnActivated)

function OnPlayerTurnDeactivated(...)
    -- a is a boolean (true on first message.  local player?  human player?)
    local argNames = {"playerID"}
    PrintEventWithArguments("Events.PlayerTurnDeactivated", argNames, ...)
end

Events.PlayerTurnDeactivated.Add(OnPlayerTurnDeactivated)

function PlayerVersionMismatchEvent(...)
    PrintEventWithArguments("Events.PlayerVersionMismatchEvent", nil, ...)
end

--Events.PlayerVersionMismatchEvent.Add(PlayerVersionMismatchEvent)

function PlotMarkerChanged(...)
    PrintEventWithArguments("Events.PlotMarkerChanged", nil, ...)
end

Events.PlotMarkerChanged.Add(PlotMarkerChanged)

function PlotPropertyChanged(...)
    PrintEventWithArguments("Events.PlotPropertyChanged", nil, ...)
end

Events.PlotPropertyChanged.Add(PlotPropertyChanged)

function PlotVisibilityChanged(...)
    PrintEventWithArguments("Events.PlotVisibilityChanged", nil, ...)
end

Events.PlotVisibilityChanged.Add(PlotVisibilityChanged)

function PlotYieldChanged(...)
    PrintEventWithArguments("Events.PlotYieldChanged", nil, ...)
end

Events.PlotYieldChanged.Add(PlotYieldChanged)

function PopupActivated(...)
    PrintEventWithArguments("Events.PopupActivated", nil, ...)
end

Events.PopupActivated.Add(PopupActivated)

function PostTourismBomb(...)
    PrintEventWithArguments("Events.PostTourismBomb", nil, ...)
end

Events.PostTourismBomb.Add(PostTourismBomb)

function PowerGeneratedFromResource(...)
    PrintEventWithArguments("Events.PowerGeneratedFromResource", nil, ...)
end

Events.PowerGeneratedFromResource.Add(PowerGeneratedFromResource)

function PreTurnBegin(...)
    PrintEventWithArguments("Events.PreTurnBegin", nil, ...)
end

Events.PreTurnBegin.Add(PreTurnBegin)

function QuestChanged(...)
    PrintEventWithArguments("Events.QuestChanged", nil, ...)
end

Events.QuestChanged.Add(QuestChanged)

function RandomEventOccurred(...)
    PrintEventWithArguments("Events.RandomEventOccurred", nil, ...)
end

Events.RandomEventOccurred.Add(RandomEventOccurred)

function RandomEventStarted(...)
    PrintEventWithArguments("Events.RandomEventStarted", nil, ...)
end

Events.RandomEventStarted.Add(RandomEventStarted)

function ReligionFounded(...)
    PrintEventWithArguments("Events.ReligionFounded", nil, ...)
end

Events.ReligionFounded.Add(ReligionFounded)

function RemotePlayerTurnBegin(...)
    PrintEventWithArguments("Events.RemotePlayerTurnBegin", nil, ...)
end

Events.RemotePlayerTurnBegin.Add(RemotePlayerTurnBegin)

function RemotePlayerTurnEnd(...)
    PrintEventWithArguments("Events.RemotePlayerTurnEnd", nil, ...)
end

Events.RemotePlayerTurnEnd.Add(RemotePlayerTurnEnd)

function ResearchChanged(...)
    PrintEventWithArguments("Events.ResearchChanged", nil, ...)
end

Events.ResearchChanged.Add(ResearchChanged)

function OnResearchCompleted(...)
    local argNames = {"?", "iTech"}
    PrintEventWithArguments("Events.ResearchCompleted", argNames, ...)
end

Events.ResearchCompleted.Add(OnResearchCompleted)

function ResearchQueueChanged(...)
    PrintEventWithArguments("Events.ResearchQueueChanged", nil, ...)
end

Events.ResearchQueueChanged.Add(ResearchQueueChanged)

function ResearchYieldChanged(...)
    PrintEventWithArguments("Events.ResearchYieldChanged", nil, ...)
end

Events.ResearchYieldChanged.Add(ResearchYieldChanged)

function ResourceAddedToMap(...)
    PrintEventWithArguments("Events.ResourceAddedToMap", nil, ...)
end

Events.ResourceAddedToMap.Add(ResourceAddedToMap)

function ResourceChanged(...)
    PrintEventWithArguments("Events.ResourceChanged", nil, ...)
end

Events.ResourceChanged.Add(ResourceChanged)

function ResourceRemovedFromMap(...)
    PrintEventWithArguments("Events.ResourceRemovedFromMap", nil, ...)
end

Events.ResourceRemovedFromMap.Add(ResourceRemovedFromMap)

function ResourceVisibilityChanged(...)
    PrintEventWithArguments("Events.ResourceVisibilityChanged", nil, ...)
end

Events.ResourceVisibilityChanged.Add(ResourceVisibilityChanged)

function RouteAddedToMap(...)
    PrintEventWithArguments("Events.RouteAddedToMap", nil, ...)
end

Events.RouteAddedToMap.Add(RouteAddedToMap)

function RouteChanged(...)
    PrintEventWithArguments("Events.RouteChanged", nil, ...)
end

Events.RouteChanged.Add(RouteChanged)

function RouteRemovedFromMap(...)
    PrintEventWithArguments("Events.RouteRemovedFromMap", nil, ...)
end

Events.RouteRemovedFromMap.Add(RouteRemovedFromMap)

function SaveComplete(...)
    PrintEventWithArguments("Events.SaveComplete", nil, ...)
end

Events.SaveComplete.Add(SaveComplete)

function ShowLeaderScreen(...)
    PrintEventWithArguments("Events.ShowLeaderScreen", nil, ...)
end

Events.ShowLeaderScreen.Add(ShowLeaderScreen)

function SpyAdded(...)
    PrintEventWithArguments("Events.SpyAdded", nil, ...)
end

Events.SpyAdded.Add(SpyAdded)

function SpyMissionCompleted(...)
    PrintEventWithArguments("Events.SpyMissionCompleted", nil, ...)
end

Events.SpyMissionCompleted.Add(SpyMissionCompleted)

function SpyMissionUpdated(...)
    PrintEventWithArguments("Events.SpyMissionUpdated", nil, ...)
end

Events.SpyMissionUpdated.Add(SpyMissionUpdated)

function SpyRemoved(...)
    PrintEventWithArguments("Events.SpyRemoved", nil, ...)
end

Events.SpyRemoved.Add(SpyRemoved)

function StatusMessage(...)
    PrintEventWithArguments("Events.StatusMessage", nil, ...)
end

Events.StatusMessage.Add(StatusMessage)

function SteamFriendsPresenceUpdated(...)
    PrintEventWithArguments("Events.SteamFriendsPresenceUpdated", nil, ...)
end

Events.SteamFriendsPresenceUpdated.Add(SteamFriendsPresenceUpdated)

function SteamFriendsStatusUpdated(...)
    PrintEventWithArguments("Events.SteamFriendsStatusUpdated", nil, ...)
end

Events.SteamFriendsStatusUpdated.Add(SteamFriendsStatusUpdated)

function SteamServersConnected(...)
    PrintEventWithArguments("Events.SteamServersConnected", nil, ...)
end

Events.SteamServersConnected.Add(SteamServersConnected)

function SteamServersDisconnected(...)
    PrintEventWithArguments("Events.SteamServersDisconnected", nil, ...)
end

Events.SteamServersDisconnected.Add(SteamServersDisconnected)

function SystemUpdateUI(...)
    PrintEventWithArguments("Events.SystemUpdateUI", nil, ...)
end

Events.SystemUpdateUI.Add(SystemUpdateUI)

function TakeUserToDLCScreen(...)
    PrintEventWithArguments("Events.TakeUserToDLCScreen", nil, ...)
end

Events.TakeUserToDLCScreen.Add(TakeUserToDLCScreen)

function TeamVictory(...)
    PrintEventWithArguments("Events.TeamVictory", nil, ...)
end

Events.TeamVictory.Add(TeamVictory)

function TechBoostTriggered(...)
    PrintEventWithArguments("Events.TechBoostTriggered", nil, ...)
end

Events.TechBoostTriggered.Add(TechBoostTriggered)

function TerrainTypeChanged(...)
    PrintEventWithArguments("Events.TerrainTypeChanged", nil, ...)
end

Events.TerrainTypeChanged.Add(TerrainTypeChanged)

function TradeRouteActivityChanged(...)
    PrintEventWithArguments("Events.TradeRouteActivityChanged", nil, ...)
end

Events.TradeRouteActivityChanged.Add(TradeRouteActivityChanged)

function TradeRouteAddedToMap(...)
    PrintEventWithArguments("Events.TradeRouteAddedToMap", nil, ...)
end

Events.TradeRouteAddedToMap.Add(TradeRouteAddedToMap)

function TradeRouteCapacityChanged(...)
    PrintEventWithArguments("Events.TradeRouteCapacityChanged", nil, ...)
end

Events.TradeRouteCapacityChanged.Add(TradeRouteCapacityChanged)

function TreasuryChanged(...)
    PrintEventWithArguments("Events.TreasuryChanged", nil, ...)
end

Events.TreasuryChanged.Add(TreasuryChanged)

function TurnBegin(...)
    PrintEventWithArguments("Events.TurnBegin", nil, ...)
end

Events.TurnBegin.Add(TurnBegin)

function TurnEnd(...)
    PrintEventWithArguments("Events.TurnEnd", nil, ...)
end

Events.TurnEnd.Add(TurnEnd)

function TurnTimerUpdated(...)
    PrintEventWithArguments("Events.TurnTimerUpdated", nil, ...)
end

Events.TurnTimerUpdated.Add(TurnTimerUpdated)

function UIIdle(...)
    PrintEventWithArguments("Events.UIIdle", nil, ...)
end

Events.UIIdle.Add(UIIdle)

function UnitAbilityGained(...)
    PrintEventWithArguments("Events.UnitAbilityGained", nil, ...)
end

Events.UnitAbilityGained.Add(UnitAbilityGained)

function UnitAbilityLost(...)
    PrintEventWithArguments("Events.UnitAbilityLost", nil, ...)
end

Events.UnitAbilityLost.Add(UnitAbilityLost)

function UnitActivate(...)
    PrintEventWithArguments("Events.UnitActivate", nil, ...)
end

Events.UnitActivate.Add(UnitActivate)

function UnitActivityChanged(...)
    PrintEventWithArguments("Events.UnitActivityChanged", nil, ...)
end

Events.UnitActivityChanged.Add(UnitActivityChanged)

function OnUnitAddedToMap(...)
    local argNames = {"playerID", "unitID", "iX", "iY"}
    PrintEventWithArguments("Events.UnitAddedToMap", argNames, ...)
end

Events.UnitAddedToMap.Add(OnUnitAddedToMap)

function UnitArtifactChanged(...)
    PrintEventWithArguments("Events.UnitArtifactChanged", nil, ...)
end

Events.UnitArtifactChanged.Add(UnitArtifactChanged)

function UnitCaptured(...)
    PrintEventWithArguments("Events.UnitCaptured", nil, ...)
end

Events.UnitCaptured.Add(UnitCaptured)

function UnitChargesChanged(...)
    PrintEventWithArguments("Events.UnitChargesChanged", nil, ...)
end

Events.UnitChargesChanged.Add(UnitChargesChanged)

function UnitCommandStarted(...)
    PrintEventWithArguments("Events.UnitCommandStarted", nil, ...)
end

Events.UnitCommandStarted.Add(UnitCommandStarted)

function UnitDamageChanged(...)
    PrintEventWithArguments("Events.UnitDamageChanged", nil, ...)
end

Events.UnitDamageChanged.Add(UnitDamageChanged)

function UnitEmbarkedStateChanged(...)
    PrintEventWithArguments("Events.UnitEmbarkedStateChanged", nil, ...)
end

Events.UnitEmbarkedStateChanged.Add(UnitEmbarkedStateChanged)

function UnitEnterFormation(...)
    PrintEventWithArguments("Events.UnitEnterFormation", nil, ...)
end

Events.UnitEnterFormation.Add(UnitEnterFormation)

function UnitExitFormation(...)
    PrintEventWithArguments("Events.UnitExitFormation", nil, ...)
end

Events.UnitExitFormation.Add(UnitExitFormation)

function UnitFormArmy(...)
    PrintEventWithArguments("Events.UnitFormArmy", nil, ...)
end

Events.UnitFormArmy.Add(UnitFormArmy)

function UnitFormCorps(...)
    PrintEventWithArguments("Events.UnitFormCorps", nil, ...)
end

Events.UnitFormCorps.Add(UnitFormCorps)

function UnitFortificationChanged(...)
    PrintEventWithArguments("Events.UnitFortificationChanged", nil, ...)
end

Events.UnitFortificationChanged.Add(UnitFortificationChanged)

function OnUnitGreatPersonActivated(...)
    local argNames = {"ownerID", "unitID", "greatPersonType", "greatPersonClass"}
    PrintEventWithArguments("Events.UnitGreatPersonActivated", argNames, ...)
end

Events.UnitGreatPersonActivated.Add(OnUnitGreatPersonActivated)

function OnUnitGreatPersonCreated(...)
    local argNames = {"ownerID", "unitID", "greatPersonClassID", "greatPersonIndividualID"}
    PrintEventWithArguments("Events.UnitGreatPersonCreated", argNames, ...)
end

Events.UnitGreatPersonCreated.Add(OnUnitGreatPersonCreated)

function UnitKilledInCombat(...)
    PrintEventWithArguments("Events.UnitKilledInCombat", nil, ...)
end

Events.UnitKilledInCombat.Add(UnitKilledInCombat)

function UnitMoveComplete(...)
    PrintEventWithArguments("Events.UnitMoveComplete", nil, ...)
end

Events.UnitMoveComplete.Add(UnitMoveComplete)

function UnitMoved(...)
    PrintEventWithArguments("Events.UnitMoved", nil, ...)
end

Events.UnitMoved.Add(UnitMoved)

function UnitMovementPointsChanged(...)
    PrintEventWithArguments("Events.UnitMovementPointsChanged", nil, ...)
end

Events.UnitMovementPointsChanged.Add(UnitMovementPointsChanged)

function UnitMovementPointsCleared(...)
    PrintEventWithArguments("Events.UnitMovementPointsCleared", nil, ...)
end

Events.UnitMovementPointsCleared.Add(UnitMovementPointsCleared)

function UnitMovementPointsRestored(...)
    PrintEventWithArguments("Events.UnitMovementPointsRestored", nil, ...)
end

Events.UnitMovementPointsRestored.Add(UnitMovementPointsRestored)

function UnitOperationAdded(...)
    PrintEventWithArguments("Events.UnitOperationAdded", nil, ...)
end

Events.UnitOperationAdded.Add(UnitOperationAdded)

function UnitOperationDeactivated(...)
    PrintEventWithArguments("Events.UnitOperationDeactivated", nil, ...)
end

Events.UnitOperationDeactivated.Add(UnitOperationDeactivated)

function UnitOperationSegmentComplete(...)
    PrintEventWithArguments("Events.UnitOperationSegmentComplete", nil, ...)
end

Events.UnitOperationSegmentComplete.Add(UnitOperationSegmentComplete)

function UnitOperationStarted(...)
    PrintEventWithArguments("Events.UnitOperationStarted", nil, ...)
end

Events.UnitOperationStarted.Add(UnitOperationStarted)

function UnitOperationsCleared(...)
    PrintEventWithArguments("Events.UnitOperationsCleared", nil, ...)
end

Events.UnitOperationsCleared.Add(UnitOperationsCleared)

function UnitPromoted(...)
    PrintEventWithArguments("Events.UnitPromoted", nil, ...)
end

Events.UnitPromoted.Add(UnitPromoted)

function UnitPromotionAvailable(...)
    PrintEventWithArguments("Events.UnitPromotionAvailable", nil, ...)
end

Events.UnitPromotionAvailable.Add(UnitPromotionAvailable)

function UnitRemovedFromMap(...)
    PrintEventWithArguments("Events.UnitRemovedFromMap", nil, ...)
end

Events.UnitRemovedFromMap.Add(UnitRemovedFromMap)

function UnitSelectionChanged(...)
    PrintEventWithArguments("Events.UnitSelectionChanged", nil, ...)
end

Events.UnitSelectionChanged.Add(UnitSelectionChanged)

function UnitSimPositionChanged(...)
    PrintEventWithArguments("Events.UnitSimPositionChanged", nil, ...)
end

Events.UnitSimPositionChanged.Add(UnitSimPositionChanged)

function UnitTeleported(...)
    PrintEventWithArguments("Events.UnitTeleported", nil, ...)
end

Events.UnitTeleported.Add(UnitTeleported)

function UnitUpgraded(...)
    PrintEventWithArguments("Events.UnitUpgraded", nil, ...)
end

Events.UnitUpgraded.Add(UnitUpgraded)

function UnitVisibilityChanged(...)
    PrintEventWithArguments("Events.UnitVisibilityChanged", nil, ...)
end

Events.UnitVisibilityChanged.Add(UnitVisibilityChanged)

function UpdateGraphicsOptions(...)
    PrintEventWithArguments("Events.UpdateGraphicsOptions", nil, ...)
end

Events.UpdateGraphicsOptions.Add(UpdateGraphicsOptions)

function UploadCloudEndTurnComplete(...)
    PrintEventWithArguments("Events.UploadCloudEndTurnComplete", nil, ...)
end

Events.UploadCloudEndTurnComplete.Add(UploadCloudEndTurnComplete)

function UploadCloudEndTurnStart(...)
    PrintEventWithArguments("Events.UploadCloudEndTurnStart", nil, ...)
end

Events.UploadCloudEndTurnStart.Add(UploadCloudEndTurnStart)

function UploadCloudPlayerConfigComplete(...)
    PrintEventWithArguments("Events.UploadCloudPlayerConfigComplete", nil, ...)
end

Events.UploadCloudPlayerConfigComplete.Add(UploadCloudPlayerConfigComplete)

function UserConfirmedClose(...)
    PrintEventWithArguments("Events.UserConfirmedClose", nil, ...)
end

Events.UserConfirmedClose.Add(UserConfirmedClose)

function UserOptionChanged(...)
    PrintEventWithArguments("Events.UserOptionChanged", nil, ...)
end

Events.UserOptionChanged.Add(UserOptionChanged)

function UserOptionsActivated(...)
    PrintEventWithArguments("Events.UserOptionsActivated", nil, ...)
end

Events.UserOptionsActivated.Add(UserOptionsActivated)

function UserRequestClose(...)
    PrintEventWithArguments("Events.UserRequestClose", nil, ...)
end

Events.UserRequestClose.Add(UserRequestClose)

function UserSetupWarning(...)
    PrintEventWithArguments("Events.UserSetupWarning", nil, ...)
end

Events.UserSetupWarning.Add(UserSetupWarning)

function VisualStateRestored(...)
    PrintEventWithArguments("Events.VisualStateRestored", nil, ...)
end

Events.VisualStateRestored.Add(VisualStateRestored)

function VolcanoRevealed(...)
    PrintEventWithArguments("Events.VolcanoRevealed", nil, ...)
end

Events.VolcanoRevealed.Add(VolcanoRevealed)

function WMDCountChanged(...)
    PrintEventWithArguments("Events.WMDCountChanged", nil, ...)
end

Events.WMDCountChanged.Add(WMDCountChanged)

function WMDDetonated(...)
    PrintEventWithArguments("Events.WMDDetonated", nil, ...)
end

Events.WMDDetonated.Add(WMDDetonated)

function WMDFalloutChanged(...)
    PrintEventWithArguments("Events.WMDFalloutChanged", nil, ...)
end

Events.WMDFalloutChanged.Add(WMDFalloutChanged)

function WonderCompleted(...)
    PrintEventWithArguments("Events.WonderCompleted", nil, ...)
end

Events.WonderCompleted.Add(WonderCompleted)

function WorldBuilderSignal(...)
    PrintEventWithArguments("Events.WorldBuilderSignal", nil, ...)
end

Events.WorldBuilderSignal.Add(WorldBuilderSignal)

function WorldCongressEmergencyReady(...)
    PrintEventWithArguments("Events.WorldCongressEmergencyReady", nil, ...)
end

Events.WorldCongressEmergencyReady.Add(WorldCongressEmergencyReady)

function WorldCongressFinished(...)
    PrintEventWithArguments("Events.WorldCongressFinished", nil, ...)
end

Events.WorldCongressFinished.Add(WorldCongressFinished)

function WorldCongressRibbonUpdate(...)
    PrintEventWithArguments("Events.WorldCongressRibbonUpdate", nil, ...)
end

Events.WorldCongressRibbonUpdate.Add(WorldCongressRibbonUpdate)

function WorldCongressSpecialSessionBeingCalled(...)
    PrintEventWithArguments("Events.WorldCongressSpecialSessionBeingCalled", nil, ...)
end

Events.WorldCongressSpecialSessionBeingCalled.Add(WorldCongressSpecialSessionBeingCalled)

function WorldCongressStage1(...)
    PrintEventWithArguments("Events.WorldCongressStage1", nil, ...)
end

Events.WorldCongressStage1.Add(WorldCongressStage1)

function WorldCongressStage2(...)
    PrintEventWithArguments("Events.WorldCongressStage2", nil, ...)
end

Events.WorldCongressStage2.Add(WorldCongressStage2)

function WorldRenderViewChanged(...)
    PrintEventWithArguments("Events.WorldRenderViewChanged", nil, ...)
end

Events.WorldRenderViewChanged.Add(WorldRenderViewChanged)

function WorldTextMessage(...)
    PrintEventWithArguments("Events.WorldTextMessage", nil, ...)
end

Events.WorldTextMessage.Add(WorldTextMessage)

function BuildingConstructed(...)
    -- arguments used to include bIsGold and bIsFaith, but not sure
    -- there is a boolean where bIsGold exists, but bIsFaith is nil
    local argNames = {"playerID", "cityID", "buildingType", "plotID"}
    PrintEventWithArguments("GameEvents.BuildingConstructed", argNames, ...)
end

GameEvents.BuildingConstructed.Add(BuildingConstructed)

function BuildingPillageStateChanged(...)
    PrintEventWithArguments("GameEvents.BuildingPillageStateChanged", nil, ...)
end

GameEvents.BuildingPillageStateChanged.Add(BuildingPillageStateChanged)

function CanUseResolutions(...)
    PrintEventWithArguments("GameEvents.CanUseResolutions", nil, ...)
end

GameEvents.CanUseResolutions.Add(CanUseResolutions)

function CityBuilt(...)
    PrintEventWithArguments("GameEvents.CityBuilt", nil, ...)
end

GameEvents.CityBuilt.Add(CityBuilt)

function CityConquered(...)
    PrintEventWithArguments("GameEvents.CityConquered", nil, ...)
end

GameEvents.CityConquered.Add(CityConquered)

function CivRoyale_GetSafeZone(...)
    PrintEventWithArguments("GameEvents.CivRoyale_GetSafeZone", nil, ...)
end

GameEvents.CivRoyale_GetSafeZone.Add(CivRoyale_GetSafeZone)

function CivRoyale_SmallSafeZone(...)
    PrintEventWithArguments("GameEvents.CivRoyale_SmallSafeZone", nil, ...)
end

GameEvents.CivRoyale_SmallSafeZone.Add(CivRoyale_SmallSafeZone)

function EventPopupChoice(...)
    PrintEventWithArguments("GameEvents.EventPopupChoice", nil, ...)
end

GameEvents.EventPopupChoice.Add(EventPopupChoice)

function FoundNewWorld(...)
    PrintEventWithArguments("GameEvents.FoundNewWorld", nil, ...)
end

GameEvents.FoundNewWorld.Add(FoundNewWorld)

function HasFourCities(...)
    PrintEventWithArguments("GameEvents.HasFourCities", nil, ...)
end

GameEvents.HasFourCities.Add(HasFourCities)

function OnCityPopulationChanged(...)
    PrintEventWithArguments("GameEvents.OnCityPopulationChanged", nil, ...)
end

GameEvents.OnCityPopulationChanged.Add(OnCityPopulationChanged)

function OnCivicCulturevated(...)
    PrintEventWithArguments("GameEvents.OnCivicCulturevated", nil, ...)
end

GameEvents.OnCivicCulturevated.Add(OnCivicCulturevated)

function OnCombatOccurred(...)
    PrintEventWithArguments("GameEvents.OnCombatOccurred", nil, ...)
end

GameEvents.OnCombatOccurred.Add(OnCombatOccurred)

function OnDistrictConstructed(...)
    -- a is boolean
    local argNames = {"playerID", "districtID", "iX", "iY"}
    PrintEventWithArguments("GameEvents.OnDistrictConstructed", argNames, ...)
end

GameEvents.OnDistrictConstructed.Add(OnDistrictConstructed)

function OnFaithEarned(...)
    PrintEventWithArguments("GameEvents.OnFaithEarned", nil, ...)
end

GameEvents.OnFaithEarned.Add(OnFaithEarned)

function OnGameTurnStarted(...)
    PrintEventWithArguments("GameEvents.OnGameTurnStarted", nil, ...)
end

GameEvents.OnGameTurnStarted.Add(OnGameTurnStarted)

function OnGreatPersonActivated(...)
    PrintEventWithArguments("GameEvents.OnGreatPersonActivated", nil, ...)
end

GameEvents.OnGreatPersonActivated.Add(OnGreatPersonActivated)

function OnImprovementPillaged(...)
    PrintEventWithArguments("GameEvents.OnImprovementPillaged", nil, ...)
end

GameEvents.OnImprovementPillaged.Add(OnImprovementPillaged)

function OnNuclearWeaponDetonated(...)
    PrintEventWithArguments("GameEvents.OnNuclearWeaponDetonated", nil, ...)
end

GameEvents.OnNuclearWeaponDetonated.Add(OnNuclearWeaponDetonated)

function OnPillage(...)
    PrintEventWithArguments("GameEvents.OnPillage", nil, ...)
end

GameEvents.OnPillage.Add(OnPillage)

function OnPlayerCommandSetObjectState(...)
    PrintEventWithArguments("GameEvents.OnPlayerCommandSetObjectState", nil, ...)
end

GameEvents.OnPlayerCommandSetObjectState.Add(OnPlayerCommandSetObjectState)

function OnPlayerGaveInfluenceToken(...)
    PrintEventWithArguments("GameEvents.OnPlayerGaveInfluenceToken", nil, ...)
end

GameEvents.OnPlayerGaveInfluenceToken.Add(OnPlayerGaveInfluenceToken)

function OnPlayerTurnEnded(...)
    PrintEventWithArguments("GameEvents.OnPlayerTurnEnded", nil, ...)
end

GameEvents.OnPlayerTurnEnded.Add(OnPlayerTurnEnded)

function OnUnitMoved(...)
    PrintEventWithArguments("GameEvents.OnUnitMoved", nil, ...)
end

GameEvents.OnUnitMoved.Add(OnUnitMoved)

function OnUnitRetreated(...)
    PrintEventWithArguments("GameEvents.OnUnitRetreated", nil, ...)
end

GameEvents.OnUnitRetreated.Add(OnUnitRetreated)

function OnWMDCountChanged(...)
    PrintEventWithArguments("GameEvents.OnWMDCountChanged", nil, ...)
end

GameEvents.OnWMDCountChanged.Add(OnWMDCountChanged)

function PiratesScenario_DeleteUnitsAtGoal(...)
    PrintEventWithArguments("GameEvents.PiratesScenario_DeleteUnitsAtGoal", nil, ...)
end

GameEvents.PiratesScenario_DeleteUnitsAtGoal.Add(PiratesScenario_DeleteUnitsAtGoal)

function PlayerTurnStartComplete(...)
    PrintEventWithArguments("GameEvents.PlayerTurnStartComplete", nil, ...)
end

GameEvents.PlayerTurnStartComplete.Add(PlayerTurnStartComplete)

function PlayerTurnStarted(...)
    PrintEventWithArguments("GameEvents.PlayerTurnStarted", nil, ...)
end

GameEvents.PlayerTurnStarted.Add(PlayerTurnStarted)

function PlotPropertyChanged(...)
    PrintEventWithArguments("GameEvents.PlotPropertyChanged", nil, ...)
end

GameEvents.PlotPropertyChanged.Add(PlotPropertyChanged)

function PolicyChanged(...)
    PrintEventWithArguments("GameEvents.PolicyChanged", nil, ...)
end

GameEvents.PolicyChanged.Add(PolicyChanged)

function PostUnitPromotionEarned(...)
    PrintEventWithArguments("GameEvents.PostUnitPromotionEarned", nil, ...)
end

GameEvents.PostUnitPromotionEarned.Add(PostUnitPromotionEarned)

function ScenarioCommand_BurnTreasureMap(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_BurnTreasureMap", nil, ...)
end

GameEvents.ScenarioCommand_BurnTreasureMap.Add(ScenarioCommand_BurnTreasureMap)

function ScenarioCommand_BuryTreasure(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_BuryTreasure", nil, ...)
end

GameEvents.ScenarioCommand_BuryTreasure.Add(ScenarioCommand_BuryTreasure)

function ScenarioCommand_CaptureBoat(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_CaptureBoat", nil, ...)
end

GameEvents.ScenarioCommand_CaptureBoat.Add(ScenarioCommand_CaptureBoat)

function ScenarioCommand_Careening(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_Careening", nil, ...)
end

GameEvents.ScenarioCommand_Careening.Add(ScenarioCommand_Careening)

function ScenarioCommand_DreadPirateActive(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_DreadPirateActive", nil, ...)
end

GameEvents.ScenarioCommand_DreadPirateActive.Add(ScenarioCommand_DreadPirateActive)

function ScenarioCommand_GrievingGift(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_GrievingGift", nil, ...)
end

GameEvents.ScenarioCommand_GrievingGift.Add(ScenarioCommand_GrievingGift)

function ScenarioCommand_HoarderActive(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_HoarderActive", nil, ...)
end

GameEvents.ScenarioCommand_HoarderActive.Add(ScenarioCommand_HoarderActive)

function ScenarioCommand_HolyFervor(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_HolyFervor", nil, ...)
end

GameEvents.ScenarioCommand_HolyFervor.Add(ScenarioCommand_HolyFervor)

function ScenarioCommand_Minister(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_Minister", nil, ...)
end

GameEvents.ScenarioCommand_Minister.Add(ScenarioCommand_Minister)

function ScenarioCommand_Pacify(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_Pacify", nil, ...)
end

GameEvents.ScenarioCommand_Pacify.Add(ScenarioCommand_Pacify)

function ScenarioCommand_PlaceTrap(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_PlaceTrap", nil, ...)
end

GameEvents.ScenarioCommand_PlaceTrap.Add(ScenarioCommand_PlaceTrap)

function ScenarioCommand_PrivateerActive(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_PrivateerActive", nil, ...)
end

GameEvents.ScenarioCommand_PrivateerActive.Add(ScenarioCommand_PrivateerActive)

function ScenarioCommand_Purge(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_Purge", nil, ...)
end

GameEvents.ScenarioCommand_Purge.Add(ScenarioCommand_Purge)

function ScenarioCommand_RoadVision(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_RoadVision", nil, ...)
end

GameEvents.ScenarioCommand_RoadVision.Add(ScenarioCommand_RoadVision)

function ScenarioCommand_ShoreParty(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_ShoreParty", nil, ...)
end

GameEvents.ScenarioCommand_ShoreParty.Add(ScenarioCommand_ShoreParty)

function ScenarioCommand_ShorePartyEmbark(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_ShorePartyEmbark", nil, ...)
end

GameEvents.ScenarioCommand_ShorePartyEmbark.Add(ScenarioCommand_ShorePartyEmbark)

function ScenarioCommand_Study(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_Study", nil, ...)
end

GameEvents.ScenarioCommand_Study.Add(ScenarioCommand_Study)

function ScenarioCommand_SwashbucklerActive(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_SwashbucklerActive", nil, ...)
end

GameEvents.ScenarioCommand_SwashbucklerActive.Add(ScenarioCommand_SwashbucklerActive)

function ScenarioCommand_UnitCloak(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_UnitCloak", nil, ...)
end

GameEvents.ScenarioCommand_UnitCloak.Add(ScenarioCommand_UnitCloak)

function ScenarioCommand_UnitRadSpread(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_UnitRadSpread", nil, ...)
end

GameEvents.ScenarioCommand_UnitRadSpread.Add(ScenarioCommand_UnitRadSpread)

function ScenarioCommand_UnitSacrifice(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_UnitSacrifice", nil, ...)
end

GameEvents.ScenarioCommand_UnitSacrifice.Add(ScenarioCommand_UnitSacrifice)

function ScenarioCommand_UnitShield(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_UnitShield", nil, ...)
end

GameEvents.ScenarioCommand_UnitShield.Add(ScenarioCommand_UnitShield)

function ScenarioCommand_VisitTavern(...)
    PrintEventWithArguments("GameEvents.ScenarioCommand_VisitTavern", nil, ...)
end

GameEvents.ScenarioCommand_VisitTavern.Add(ScenarioCommand_VisitTavern)

function TradeRoutePlundered(...)
    PrintEventWithArguments("GameEvents.TradeRoutePlundered", nil, ...)
end

GameEvents.TradeRoutePlundered.Add(TradeRoutePlundered)

function UnitCreated(...)
    PrintEventWithArguments("GameEvents.UnitCreated", nil, ...)
end

GameEvents.UnitCreated.Add(UnitCreated)

function UnitInitialized(...)
    PrintEventWithArguments("GameEvents.UnitInitialized", nil, ...)
end

GameEvents.UnitInitialized.Add(UnitInitialized)

function UnitTriggerGoodyHut(...)
    PrintEventWithArguments("GameEvents.UnitTriggerGoodyHut", nil, ...)
end

GameEvents.UnitTriggerGoodyHut.Add(UnitTriggerGoodyHut)

function WC_ValidateGovernanceDoctrine(...)
    PrintEventWithArguments("GameEvents.WC_ValidateGovernanceDoctrine", nil, ...)
end

GameEvents.WC_ValidateGovernanceDoctrine.Add(WC_ValidateGovernanceDoctrine)

function WC_Validate_ArmsControlTreaty(...)
    PrintEventWithArguments("GameEvents.WC_Validate_ArmsControlTreaty", nil, ...)
end

GameEvents.WC_Validate_ArmsControlTreaty.Add(WC_Validate_ArmsControlTreaty)

function WC_Validate_BorderControl(...)
    PrintEventWithArguments("GameEvents.WC_Validate_BorderControl", nil, ...)
end

GameEvents.WC_Validate_BorderControl.Add(WC_Validate_BorderControl)

function WC_Validate_DeforestationFeature(...)
    PrintEventWithArguments("GameEvents.WC_Validate_DeforestationFeature", nil, ...)
end

GameEvents.WC_Validate_DeforestationFeature.Add(WC_Validate_DeforestationFeature)

function WC_Validate_DiploVictory(...)
    PrintEventWithArguments("GameEvents.WC_Validate_DiploVictory", nil, ...)
end

GameEvents.WC_Validate_DiploVictory.Add(WC_Validate_DiploVictory)

function WC_Validate_ESPIONAGE_PACT(...)
    PrintEventWithArguments("GameEvents.WC_Validate_ESPIONAGE_PACT", nil, ...)
end

GameEvents.WC_Validate_ESPIONAGE_PACT.Add(WC_Validate_ESPIONAGE_PACT)

function WC_Validate_GreatWorkObjects(...)
    PrintEventWithArguments("GameEvents.WC_Validate_GreatWorkObjects", nil, ...)
end

GameEvents.WC_Validate_GreatWorkObjects.Add(WC_Validate_GreatWorkObjects)

function WC_Validate_LuxuryBan(...)
    PrintEventWithArguments("GameEvents.WC_Validate_LuxuryBan", nil, ...)
end

GameEvents.WC_Validate_LuxuryBan.Add(WC_Validate_LuxuryBan)

function WC_Validate_MILITARY_ADVISORY(...)
    PrintEventWithArguments("GameEvents.WC_Validate_MILITARY_ADVISORY", nil, ...)
end

GameEvents.WC_Validate_MILITARY_ADVISORY.Add(WC_Validate_MILITARY_ADVISORY)

function WC_Validate_MigrationTreaty(...)
    PrintEventWithArguments("GameEvents.WC_Validate_MigrationTreaty", nil, ...)
end

GameEvents.WC_Validate_MigrationTreaty.Add(WC_Validate_MigrationTreaty)

function WC_Validate_Patronage(...)
    PrintEventWithArguments("GameEvents.WC_Validate_Patronage", nil, ...)
end

GameEvents.WC_Validate_Patronage.Add(WC_Validate_Patronage)

function WC_Validate_PolicyTreaty(...)
    PrintEventWithArguments("GameEvents.WC_Validate_PolicyTreaty", nil, ...)
end

GameEvents.WC_Validate_PolicyTreaty.Add(WC_Validate_PolicyTreaty)

function WC_Validate_PowerBuilding(...)
    PrintEventWithArguments("GameEvents.WC_Validate_PowerBuilding", nil, ...)
end

GameEvents.WC_Validate_PowerBuilding.Add(WC_Validate_PowerBuilding)

function WC_Validate_PowerResourceBan(...)
    PrintEventWithArguments("GameEvents.WC_Validate_PowerResourceBan", nil, ...)
end

GameEvents.WC_Validate_PowerResourceBan.Add(WC_Validate_PowerResourceBan)

function WC_Validate_PublicWorks(...)
    PrintEventWithArguments("GameEvents.WC_Validate_PublicWorks", nil, ...)
end

GameEvents.WC_Validate_PublicWorks.Add(WC_Validate_PublicWorks)

function WC_Validate_TradeTreaty(...)
    PrintEventWithArguments("GameEvents.WC_Validate_TradeTreaty", nil, ...)
end

GameEvents.WC_Validate_TradeTreaty.Add(WC_Validate_TradeTreaty)

function WC_Validate_UrbanDevelopment(...)
    PrintEventWithArguments("GameEvents.WC_Validate_UrbanDevelopment", nil, ...)
end

GameEvents.WC_Validate_UrbanDevelopment.Add(WC_Validate_UrbanDevelopment)

function WC_Validate_WorldIdeology(...)
    PrintEventWithArguments("GameEvents.WC_Validate_WorldIdeology", nil, ...)
end

GameEvents.WC_Validate_WorldIdeology.Add(WC_Validate_WorldIdeology)

function WC_Validate_YieldBan(...)
    PrintEventWithArguments("GameEvents.WC_Validate_YieldBan", nil, ...)
end

GameEvents.WC_Validate_YieldBan.Add(WC_Validate_YieldBan)

function ActionPanel_ActivateNotification(...)
    PrintEventWithArguments("LuaEvents.ActionPanel_ActivateNotification", nil, ...)
end

LuaEvents.ActionPanel_ActivateNotification.Add(ActionPanel_ActivateNotification)

function ActionPanel_EndObserverMode(...)
    PrintEventWithArguments("LuaEvents.ActionPanel_EndObserverMode", nil, ...)
end

LuaEvents.ActionPanel_EndObserverMode.Add(ActionPanel_EndObserverMode)

function ActionPanel_ObserverModeTurnBegin(...)
    PrintEventWithArguments("LuaEvents.ActionPanel_ObserverModeTurnBegin", nil, ...)
end

LuaEvents.ActionPanel_ObserverModeTurnBegin.Add(ActionPanel_ObserverModeTurnBegin)

function ActionPanel_OpenChooseCivic(...)
    PrintEventWithArguments("LuaEvents.ActionPanel_OpenChooseCivic", nil, ...)
end

LuaEvents.ActionPanel_OpenChooseCivic.Add(ActionPanel_OpenChooseCivic)

function ActionPanel_OpenChooseResearch(...)
    PrintEventWithArguments("LuaEvents.ActionPanel_OpenChooseResearch", nil, ...)
end

LuaEvents.ActionPanel_OpenChooseResearch.Add(ActionPanel_OpenChooseResearch)

function AdvisorPopup_ClearActive(...)
    PrintEventWithArguments("LuaEvents.AdvisorPopup_ClearActive", nil, ...)
end

LuaEvents.AdvisorPopup_ClearActive.Add(AdvisorPopup_ClearActive)

function AdvisorPopup_ShowDetails(...)
    PrintEventWithArguments("LuaEvents.AdvisorPopup_ShowDetails", nil, ...)
end

LuaEvents.AdvisorPopup_ShowDetails.Add(AdvisorPopup_ShowDetails)

function Advisor_GovernmentOpenPolicies(...)
    PrintEventWithArguments("LuaEvents.Advisor_GovernmentOpenPolicies", nil, ...)
end

LuaEvents.Advisor_GovernmentOpenPolicies.Add(Advisor_GovernmentOpenPolicies)

function Advisor_ToggleTimeline(...)
    PrintEventWithArguments("LuaEvents.Advisor_ToggleTimeline", nil, ...)
end

LuaEvents.Advisor_ToggleTimeline.Add(Advisor_ToggleTimeline)

function AutoPlayEnd(...)
    PrintEventWithArguments("LuaEvents.AutoPlayEnd", nil, ...)
end

LuaEvents.AutoPlayEnd.Add(AutoPlayEnd)

function AutoPlayStart(...)
    PrintEventWithArguments("LuaEvents.AutoPlayStart", nil, ...)
end

LuaEvents.AutoPlayStart.Add(AutoPlayStart)

function AutoProfilerBenchmarkFinished(...)
    PrintEventWithArguments("LuaEvents.AutoProfilerBenchmarkFinished", nil, ...)
end

LuaEvents.AutoProfilerBenchmarkFinished.Add(AutoProfilerBenchmarkFinished)

function AutomationAppUpdateComplete(...)
    PrintEventWithArguments("LuaEvents.AutomationAppUpdateComplete", nil, ...)
end

LuaEvents.AutomationAppUpdateComplete.Add(AutomationAppUpdateComplete)

function AutomationComplete(...)
    PrintEventWithArguments("LuaEvents.AutomationComplete", nil, ...)
end

LuaEvents.AutomationComplete.Add(AutomationComplete)

function AutomationGameEnded(...)
    PrintEventWithArguments("LuaEvents.AutomationGameEnded", nil, ...)
end

LuaEvents.AutomationGameEnded.Add(AutomationGameEnded)

function AutomationGameStarted(...)
    PrintEventWithArguments("LuaEvents.AutomationGameStarted", nil, ...)
end

LuaEvents.AutomationGameStarted.Add(AutomationGameStarted)

function AutomationMainMenuStarted(...)
    PrintEventWithArguments("LuaEvents.AutomationMainMenuStarted", nil, ...)
end

LuaEvents.AutomationMainMenuStarted.Add(AutomationMainMenuStarted)

function AutomationPostGameInitialization(...)
    PrintEventWithArguments("LuaEvents.AutomationPostGameInitialization", nil, ...)
end

LuaEvents.AutomationPostGameInitialization.Add(AutomationPostGameInitialization)

function AutomationRunTest(...)
    PrintEventWithArguments("LuaEvents.AutomationRunTest", nil, ...)
end

LuaEvents.AutomationRunTest.Add(AutomationRunTest)

function AutomationStart(...)
    PrintEventWithArguments("LuaEvents.AutomationStart", nil, ...)
end

LuaEvents.AutomationStart.Add(AutomationStart)

function AutomationStopTest(...)
    PrintEventWithArguments("LuaEvents.AutomationStopTest", nil, ...)
end

LuaEvents.AutomationStopTest.Add(AutomationStopTest)

function AutomationTestComplete(...)
    PrintEventWithArguments("LuaEvents.AutomationTestComplete", nil, ...)
end

LuaEvents.AutomationTestComplete.Add(AutomationTestComplete)

function Automation_AddToNarrationQueue(...)
    PrintEventWithArguments("LuaEvents.Automation_AddToNarrationQueue", nil, ...)
end

LuaEvents.Automation_AddToNarrationQueue.Add(Automation_AddToNarrationQueue)

function ChallengePackageUpdated(...)
    PrintEventWithArguments("LuaEvents.ChallengePackageUpdated", nil, ...)
end

LuaEvents.ChallengePackageUpdated.Add(ChallengePackageUpdated)

function ChangeMPLobbyMode(...)
    PrintEventWithArguments("LuaEvents.ChangeMPLobbyMode", nil, ...)
end

LuaEvents.ChangeMPLobbyMode.Add(ChangeMPLobbyMode)

function ChatPanel_OnChatReceived(...)
    PrintEventWithArguments("LuaEvents.ChatPanel_OnChatReceived", nil, ...)
end

LuaEvents.ChatPanel_OnChatReceived.Add(ChatPanel_OnChatReceived)

function ChatPanel_PlayerTargetChanged(...)
    PrintEventWithArguments("LuaEvents.ChatPanel_PlayerTargetChanged", nil, ...)
end

LuaEvents.ChatPanel_PlayerTargetChanged.Add(ChatPanel_PlayerTargetChanged)

function CityBannerManager_CityPanelOverview(...)
    PrintEventWithArguments("LuaEvents.CityBannerManager_CityPanelOverview", nil, ...)
end

LuaEvents.CityBannerManager_CityPanelOverview.Add(CityBannerManager_CityPanelOverview)

function CityBannerManager_OpenTreatWithTribePopup(...)
    PrintEventWithArguments("LuaEvents.CityBannerManager_OpenTreatWithTribePopup", nil, ...)
end

LuaEvents.CityBannerManager_OpenTreatWithTribePopup.Add(CityBannerManager_OpenTreatWithTribePopup)

function CityBannerManager_ProductionToggle(...)
    PrintEventWithArguments("LuaEvents.CityBannerManager_ProductionToggle", nil, ...)
end

LuaEvents.CityBannerManager_ProductionToggle.Add(CityBannerManager_ProductionToggle)

function CityBannerManager_RaiseMinorCivPanel(...)
    PrintEventWithArguments("LuaEvents.CityBannerManager_RaiseMinorCivPanel", nil, ...)
end

LuaEvents.CityBannerManager_RaiseMinorCivPanel.Add(CityBannerManager_RaiseMinorCivPanel)

function CityBannerManager_ShowEnemyCityOverview(...)
    PrintEventWithArguments("LuaEvents.CityBannerManager_ShowEnemyCityOverview", nil, ...)
end

LuaEvents.CityBannerManager_ShowEnemyCityOverview.Add(CityBannerManager_ShowEnemyCityOverview)

function CityBannerManager_TalkToLeader(...)
    PrintEventWithArguments("LuaEvents.CityBannerManager_TalkToLeader", nil, ...)
end

LuaEvents.CityBannerManager_TalkToLeader.Add(CityBannerManager_TalkToLeader)

function CityBannerManager_UpdateRangeStrike(...)
    PrintEventWithArguments("LuaEvents.CityBannerManager_UpdateRangeStrike", nil, ...)
end

LuaEvents.CityBannerManager_UpdateRangeStrike.Add(CityBannerManager_UpdateRangeStrike)

function CityPanelCulture_ToggleLoyalty(...)
    PrintEventWithArguments("LuaEvents.CityPanelCulture_ToggleLoyalty", nil, ...)
end

LuaEvents.CityPanelCulture_ToggleLoyalty.Add(CityPanelCulture_ToggleLoyalty)

function CityPanelOverview_CloseButton(...)
    PrintEventWithArguments("LuaEvents.CityPanelOverview_CloseButton", nil, ...)
end

LuaEvents.CityPanelOverview_CloseButton.Add(CityPanelOverview_CloseButton)

function CityPanelOverview_Opened(...)
    PrintEventWithArguments("LuaEvents.CityPanelOverview_Opened", nil, ...)
end

LuaEvents.CityPanelOverview_Opened.Add(CityPanelOverview_Opened)

function CityPanelTabRefresh(...)
    PrintEventWithArguments("LuaEvents.CityPanelTabRefresh", nil, ...)
end

LuaEvents.CityPanelTabRefresh.Add(CityPanelTabRefresh)

function CityPanel_ChooseProduction(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ChooseProduction", nil, ...)
end

LuaEvents.CityPanel_ChooseProduction.Add(CityPanel_ChooseProduction)

function CityPanel_ChoosePurchase(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ChoosePurchase", nil, ...)
end

LuaEvents.CityPanel_ChoosePurchase.Add(CityPanel_ChoosePurchase)

function CityPanel_LiveCityDataChanged(...)
    PrintEventWithArguments("LuaEvents.CityPanel_LiveCityDataChanged", nil, ...)
end

LuaEvents.CityPanel_LiveCityDataChanged.Add(CityPanel_LiveCityDataChanged)

function CityPanel_ProductionClose(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ProductionClose", nil, ...)
end

LuaEvents.CityPanel_ProductionClose.Add(CityPanel_ProductionClose)

function CityPanel_ProductionOpen(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ProductionOpen", nil, ...)
end

LuaEvents.CityPanel_ProductionOpen.Add(CityPanel_ProductionOpen)

function CityPanel_ProductionOpenForQueue(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ProductionOpenForQueue", nil, ...)
end

LuaEvents.CityPanel_ProductionOpenForQueue.Add(CityPanel_ProductionOpenForQueue)

function CityPanel_PurchaseFaithOpen(...)
    PrintEventWithArguments("LuaEvents.CityPanel_PurchaseFaithOpen", nil, ...)
end

LuaEvents.CityPanel_PurchaseFaithOpen.Add(CityPanel_PurchaseFaithOpen)

function CityPanel_PurchaseGoldOpen(...)
    PrintEventWithArguments("LuaEvents.CityPanel_PurchaseGoldOpen", nil, ...)
end

LuaEvents.CityPanel_PurchaseGoldOpen.Add(CityPanel_PurchaseGoldOpen)

function CityPanel_PurchasePlot(...)
    PrintEventWithArguments("LuaEvents.CityPanel_PurchasePlot", nil, ...)
end

LuaEvents.CityPanel_PurchasePlot.Add(CityPanel_PurchasePlot)

function CityPanel_SetOverViewState(...)
    PrintEventWithArguments("LuaEvents.CityPanel_SetOverViewState", nil, ...)
end

LuaEvents.CityPanel_SetOverViewState.Add(CityPanel_SetOverViewState)

function CityPanel_ShowOverviewPanel(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ShowOverviewPanel", nil, ...)
end

LuaEvents.CityPanel_ShowOverviewPanel.Add(CityPanel_ShowOverviewPanel)

function CityPanel_ToggleManageCitizens(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleManageCitizens", nil, ...)
end

LuaEvents.CityPanel_ToggleManageCitizens.Add(CityPanel_ToggleManageCitizens)

function CityPanel_ToggleOverviewBuildings(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleOverviewBuildings", nil, ...)
end

LuaEvents.CityPanel_ToggleOverviewBuildings.Add(CityPanel_ToggleOverviewBuildings)

function CityPanel_ToggleOverviewCitizens(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleOverviewCitizens", nil, ...)
end

LuaEvents.CityPanel_ToggleOverviewCitizens.Add(CityPanel_ToggleOverviewCitizens)

function CityPanel_ToggleOverviewLoyalty(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleOverviewLoyalty", nil, ...)
end

LuaEvents.CityPanel_ToggleOverviewLoyalty.Add(CityPanel_ToggleOverviewLoyalty)

function CityPanel_ToggleOverviewPower(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleOverviewPower", nil, ...)
end

LuaEvents.CityPanel_ToggleOverviewPower.Add(CityPanel_ToggleOverviewPower)

function CityPanel_ToggleOverviewReligion(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleOverviewReligion", nil, ...)
end

LuaEvents.CityPanel_ToggleOverviewReligion.Add(CityPanel_ToggleOverviewReligion)

function CityStatePicker_Initialize(...)
    PrintEventWithArguments("LuaEvents.CityStatePicker_Initialize", nil, ...)
end

LuaEvents.CityStatePicker_Initialize.Add(CityStatePicker_Initialize)

function CityStatePicker_SetParameterValue(...)
    PrintEventWithArguments("LuaEvents.CityStatePicker_SetParameterValue", nil, ...)
end

LuaEvents.CityStatePicker_SetParameterValue.Add(CityStatePicker_SetParameterValue)

function CityStatePicker_SetParameterValues(...)
    PrintEventWithArguments("LuaEvents.CityStatePicker_SetParameterValues", nil, ...)
end

LuaEvents.CityStatePicker_SetParameterValues.Add(CityStatePicker_SetParameterValues)

function CityStates_ConfirmWarDialog(...)
    PrintEventWithArguments("LuaEvents.CityStates_ConfirmWarDialog", nil, ...)
end

LuaEvents.CityStates_ConfirmWarDialog.Add(CityStates_ConfirmWarDialog)

function Civ6Common_ConfirmWarDialog(...)
    PrintEventWithArguments("LuaEvents.Civ6Common_ConfirmWarDialog", nil, ...)
end

LuaEvents.Civ6Common_ConfirmWarDialog.Add(Civ6Common_ConfirmWarDialog)

function CivRoyaleIntro_StartMatchMaking(...)
    PrintEventWithArguments("LuaEvents.CivRoyaleIntro_StartMatchMaking", nil, ...)
end

LuaEvents.CivRoyaleIntro_StartMatchMaking.Add(CivRoyaleIntro_StartMatchMaking)

function CivicBoostUnlockedPopup_RefreshCivicBoostList(...)
    PrintEventWithArguments("LuaEvents.CivicBoostUnlockedPopup_RefreshCivicBoostList", nil, ...)
end

LuaEvents.CivicBoostUnlockedPopup_RefreshCivicBoostList.Add(CivicBoostUnlockedPopup_RefreshCivicBoostList)

function CivicChooser_ForceHideWorldTracker(...)
    PrintEventWithArguments("LuaEvents.CivicChooser_ForceHideWorldTracker", nil, ...)
end

LuaEvents.CivicChooser_ForceHideWorldTracker.Add(CivicChooser_ForceHideWorldTracker)

function CivicChooser_RestoreWorldTracker(...)
    PrintEventWithArguments("LuaEvents.CivicChooser_RestoreWorldTracker", nil, ...)
end

LuaEvents.CivicChooser_RestoreWorldTracker.Add(CivicChooser_RestoreWorldTracker)

function CivicsChooser_RaiseCivicsTree(...)
    PrintEventWithArguments("LuaEvents.CivicsChooser_RaiseCivicsTree", nil, ...)
end

LuaEvents.CivicsChooser_RaiseCivicsTree.Add(CivicsChooser_RaiseCivicsTree)

function CivicsTree_CloseCivicsTree(...)
    PrintEventWithArguments("LuaEvents.CivicsTree_CloseCivicsTree", nil, ...)
end

LuaEvents.CivicsTree_CloseCivicsTree.Add(CivicsTree_CloseCivicsTree)

function CivicsTree_OpenCivicsTree(...)
    PrintEventWithArguments("LuaEvents.CivicsTree_OpenCivicsTree", nil, ...)
end

LuaEvents.CivicsTree_OpenCivicsTree.Add(CivicsTree_OpenCivicsTree)

function ClimateScreen_Closed(...)
    PrintEventWithArguments("LuaEvents.ClimateScreen_Closed", nil, ...)
end

LuaEvents.ClimateScreen_Closed.Add(ClimateScreen_Closed)

function ClimateScreen_Opened(...)
    PrintEventWithArguments("LuaEvents.ClimateScreen_Opened", nil, ...)
end

LuaEvents.ClimateScreen_Opened.Add(ClimateScreen_Opened)

function CloseAnyQueuedMy2KPopup(...)
    PrintEventWithArguments("LuaEvents.CloseAnyQueuedMy2KPopup", nil, ...)
end

LuaEvents.CloseAnyQueuedMy2KPopup.Add(CloseAnyQueuedMy2KPopup)

function CongressButton_ResumeCongress(...)
    PrintEventWithArguments("LuaEvents.CongressButton_ResumeCongress", nil, ...)
end

LuaEvents.CongressButton_ResumeCongress.Add(CongressButton_ResumeCongress)

function CongressButton_ShowCongressResults(...)
    PrintEventWithArguments("LuaEvents.CongressButton_ShowCongressResults", nil, ...)
end

LuaEvents.CongressButton_ShowCongressResults.Add(CongressButton_ShowCongressResults)

function DiploBasePopup_HideUI(...)
    PrintEventWithArguments("LuaEvents.DiploBasePopup_HideUI", nil, ...)
end

LuaEvents.DiploBasePopup_HideUI.Add(DiploBasePopup_HideUI)

function DiploPopup_DealUpdated(...)
    PrintEventWithArguments("LuaEvents.DiploPopup_DealUpdated", nil, ...)
end

LuaEvents.DiploPopup_DealUpdated.Add(DiploPopup_DealUpdated)

function DiploPopup_HideDeal(...)
    PrintEventWithArguments("LuaEvents.DiploPopup_HideDeal", nil, ...)
end

LuaEvents.DiploPopup_HideDeal.Add(DiploPopup_HideDeal)

function DiploPopup_ShowMakeDeal(...)
    PrintEventWithArguments("LuaEvents.DiploPopup_ShowMakeDeal", nil, ...)
end

LuaEvents.DiploPopup_ShowMakeDeal.Add(DiploPopup_ShowMakeDeal)

function DiploPopup_ShowMakeDemand(...)
    PrintEventWithArguments("LuaEvents.DiploPopup_ShowMakeDemand", nil, ...)
end

LuaEvents.DiploPopup_ShowMakeDemand.Add(DiploPopup_ShowMakeDemand)

function DiploPopup_TalkToLeader(...)
    PrintEventWithArguments("LuaEvents.DiploPopup_TalkToLeader", nil, ...)
end

LuaEvents.DiploPopup_TalkToLeader.Add(DiploPopup_TalkToLeader)

function DiploScene_CinemaSequence(...)
    PrintEventWithArguments("LuaEvents.DiploScene_CinemaSequence", nil, ...)
end

LuaEvents.DiploScene_CinemaSequence.Add(DiploScene_CinemaSequence)

function DiploScene_LeaderSelect(...)
    PrintEventWithArguments("LuaEvents.DiploScene_LeaderSelect", nil, ...)
end

LuaEvents.DiploScene_LeaderSelect.Add(DiploScene_LeaderSelect)

function DiploScene_RefreshOverviewRows(...)
    PrintEventWithArguments("LuaEvents.DiploScene_RefreshOverviewRows", nil, ...)
end

LuaEvents.DiploScene_RefreshOverviewRows.Add(DiploScene_RefreshOverviewRows)

function DiploScene_RefreshTabs(...)
    PrintEventWithArguments("LuaEvents.DiploScene_RefreshTabs", nil, ...)
end

LuaEvents.DiploScene_RefreshTabs.Add(DiploScene_RefreshTabs)

function DiploScene_SceneClosed(...)
    PrintEventWithArguments("LuaEvents.DiploScene_SceneClosed", nil, ...)
end

LuaEvents.DiploScene_SceneClosed.Add(DiploScene_SceneClosed)

function DiploScene_SceneOpened(...)
    PrintEventWithArguments("LuaEvents.DiploScene_SceneOpened", nil, ...)
end

LuaEvents.DiploScene_SceneOpened.Add(DiploScene_SceneOpened)

function DiploScene_SetDealAnimation(...)
    PrintEventWithArguments("LuaEvents.DiploScene_SetDealAnimation", nil, ...)
end

LuaEvents.DiploScene_SetDealAnimation.Add(DiploScene_SetDealAnimation)

function DiplomacyActionView_ConfirmWarDialog(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_ConfirmWarDialog", nil, ...)
end

LuaEvents.DiplomacyActionView_ConfirmWarDialog.Add(DiplomacyActionView_ConfirmWarDialog)

function DiplomacyActionView_HideCongress(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_HideCongress", nil, ...)
end

LuaEvents.DiplomacyActionView_HideCongress.Add(DiplomacyActionView_HideCongress)

function DiplomacyActionView_HideIngameUI(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_HideIngameUI", nil, ...)
end

LuaEvents.DiplomacyActionView_HideIngameUI.Add(DiplomacyActionView_HideIngameUI)

function DiplomacyActionView_OpenLite(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_OpenLite", nil, ...)
end

LuaEvents.DiplomacyActionView_OpenLite.Add(DiplomacyActionView_OpenLite)

function DiplomacyActionView_ResumeCongress(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_ResumeCongress", nil, ...)
end

LuaEvents.DiplomacyActionView_ResumeCongress.Add(DiplomacyActionView_ResumeCongress)

function DiplomacyActionView_ShowCongressResults(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_ShowCongressResults", nil, ...)
end

LuaEvents.DiplomacyActionView_ShowCongressResults.Add(DiplomacyActionView_ShowCongressResults)

function DiplomacyActionView_ShowIngameUI(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_ShowIngameUI", nil, ...)
end

LuaEvents.DiplomacyActionView_ShowIngameUI.Add(DiplomacyActionView_ShowIngameUI)

function DiplomacyRibbon_OpenDiplomacyActionView(...)
    PrintEventWithArguments("LuaEvents.DiplomacyRibbon_OpenDiplomacyActionView", nil, ...)
end

LuaEvents.DiplomacyRibbon_OpenDiplomacyActionView.Add(DiplomacyRibbon_OpenDiplomacyActionView)

function EditHotseatPlayer_UpdatePlayer(...)
    PrintEventWithArguments("LuaEvents.EditHotseatPlayer_UpdatePlayer", nil, ...)
end

LuaEvents.EditHotseatPlayer_UpdatePlayer.Add(EditHotseatPlayer_UpdatePlayer)

function EndGameMenu_Closed(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_Closed", nil, ...)
end

LuaEvents.EndGameMenu_Closed.Add(EndGameMenu_Closed)

function EndGameMenu_OneMoreTurn(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_OneMoreTurn", nil, ...)
end

LuaEvents.EndGameMenu_OneMoreTurn.Add(EndGameMenu_OneMoreTurn)

function EndGameMenu_OpenHistoricMoments(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_OpenHistoricMoments", nil, ...)
end

LuaEvents.EndGameMenu_OpenHistoricMoments.Add(EndGameMenu_OpenHistoricMoments)

function EndGameMenu_Shown(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_Shown", nil, ...)
end

LuaEvents.EndGameMenu_Shown.Add(EndGameMenu_Shown)

function EndGameMenu_StartObserverMode(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_StartObserverMode", nil, ...)
end

LuaEvents.EndGameMenu_StartObserverMode.Add(EndGameMenu_StartObserverMode)

function EndGameMenu_ViewingPlayerDefeat(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_ViewingPlayerDefeat", nil, ...)
end

LuaEvents.EndGameMenu_ViewingPlayerDefeat.Add(EndGameMenu_ViewingPlayerDefeat)

function EnterCrossPlayLobby(...)
    PrintEventWithArguments("LuaEvents.EnterCrossPlayLobby", nil, ...)
end

LuaEvents.EnterCrossPlayLobby.Add(EnterCrossPlayLobby)

function EraProgressPanel_Close(...)
    PrintEventWithArguments("LuaEvents.EraProgressPanel_Close", nil, ...)
end

LuaEvents.EraProgressPanel_Close.Add(EraProgressPanel_Close)

function EraProgressPanel_Open(...)
    PrintEventWithArguments("LuaEvents.EraProgressPanel_Open", nil, ...)
end

LuaEvents.EraProgressPanel_Open.Add(EraProgressPanel_Open)

function EraReviewPopup_MakeDedication(...)
    PrintEventWithArguments("LuaEvents.EraReviewPopup_MakeDedication", nil, ...)
end

LuaEvents.EraReviewPopup_MakeDedication.Add(EraReviewPopup_MakeDedication)

function EraReviewPopup_Show(...)
    PrintEventWithArguments("LuaEvents.EraReviewPopup_Show", nil, ...)
end

LuaEvents.EraReviewPopup_Show.Add(EraReviewPopup_Show)

function EspionageChooser_ShowMissionBriefing(...)
    PrintEventWithArguments("LuaEvents.EspionageChooser_ShowMissionBriefing", nil, ...)
end

LuaEvents.EspionageChooser_ShowMissionBriefing.Add(EspionageChooser_ShowMissionBriefing)

function EspionagePopup_MissionBriefingClosed(...)
    PrintEventWithArguments("LuaEvents.EspionagePopup_MissionBriefingClosed", nil, ...)
end

LuaEvents.EspionagePopup_MissionBriefingClosed.Add(EspionagePopup_MissionBriefingClosed)

function EventPopupRequest(...)
    PrintEventWithArguments("LuaEvents.EventPopupRequest", nil, ...)
end

LuaEvents.EventPopupRequest.Add(EventPopupRequest)

function FileListQueryComplete(...)
    PrintEventWithArguments("LuaEvents.FileListQueryComplete", nil, ...)
end

LuaEvents.FileListQueryComplete.Add(FileListQueryComplete)

function FileListQueryResults(...)
    PrintEventWithArguments("LuaEvents.FileListQueryResults", nil, ...)
end

LuaEvents.FileListQueryResults.Add(FileListQueryResults)

function FrontEndPopup_CloseConfirmationWithoutAction(...)
    PrintEventWithArguments("LuaEvents.FrontEndPopup_CloseConfirmationWithoutAction", nil, ...)
end

LuaEvents.FrontEndPopup_CloseConfirmationWithoutAction.Add(FrontEndPopup_CloseConfirmationWithoutAction)

function FullscreenMap_Closed(...)
    PrintEventWithArguments("LuaEvents.FullscreenMap_Closed", nil, ...)
end

LuaEvents.FullscreenMap_Closed.Add(FullscreenMap_Closed)

function FullscreenMap_Shown(...)
    PrintEventWithArguments("LuaEvents.FullscreenMap_Shown", nil, ...)
end

LuaEvents.FullscreenMap_Shown.Add(FullscreenMap_Shown)

function GameDebug_AddValue(...)
    PrintEventWithArguments("LuaEvents.GameDebug_AddValue", nil, ...)
end

LuaEvents.GameDebug_AddValue.Add(GameDebug_AddValue)

function GameDebug_GetValues(...)
    PrintEventWithArguments("LuaEvents.GameDebug_GetValues", nil, ...)
end

LuaEvents.GameDebug_GetValues.Add(GameDebug_GetValues)

function GameDebug_Return(...)
    PrintEventWithArguments("LuaEvents.GameDebug_Return", nil, ...)
end

LuaEvents.GameDebug_Return.Add(GameDebug_Return)

function GlobalReportsList_OpenResources(...)
    PrintEventWithArguments("LuaEvents.GlobalReportsList_OpenResources", nil, ...)
end

LuaEvents.GlobalReportsList_OpenResources.Add(GlobalReportsList_OpenResources)

function GovernmentScreen_PolicyTabOpen(...)
    PrintEventWithArguments("LuaEvents.GovernmentScreen_PolicyTabOpen", nil, ...)
end

LuaEvents.GovernmentScreen_PolicyTabOpen.Add(GovernmentScreen_PolicyTabOpen)

function Government_CloseGovernment(...)
    PrintEventWithArguments("LuaEvents.Government_CloseGovernment", nil, ...)
end

LuaEvents.Government_CloseGovernment.Add(Government_CloseGovernment)

function Government_OpenGovernment(...)
    PrintEventWithArguments("LuaEvents.Government_OpenGovernment", nil, ...)
end

LuaEvents.Government_OpenGovernment.Add(Government_OpenGovernment)

function GovernorAssignmentChooser_Close(...)
    PrintEventWithArguments("LuaEvents.GovernorAssignmentChooser_Close", nil, ...)
end

LuaEvents.GovernorAssignmentChooser_Close.Add(GovernorAssignmentChooser_Close)

function GovernorAssignmentChooser_RequestAssignment(...)
    PrintEventWithArguments("LuaEvents.GovernorAssignmentChooser_RequestAssignment", nil, ...)
end

LuaEvents.GovernorAssignmentChooser_RequestAssignment.Add(GovernorAssignmentChooser_RequestAssignment)

function GovernorDetailsPanel_OpenDetails(...)
    PrintEventWithArguments("LuaEvents.GovernorDetailsPanel_OpenDetails", nil, ...)
end

LuaEvents.GovernorDetailsPanel_OpenDetails.Add(GovernorDetailsPanel_OpenDetails)

function GovernorPanel_AssignDetails(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_AssignDetails", nil, ...)
end

LuaEvents.GovernorPanel_AssignDetails.Add(GovernorPanel_AssignDetails)

function GovernorPanel_CancelAssignment(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_CancelAssignment", nil, ...)
end

LuaEvents.GovernorPanel_CancelAssignment.Add(GovernorPanel_CancelAssignment)

function GovernorPanel_Close(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_Close", nil, ...)
end

LuaEvents.GovernorPanel_Close.Add(GovernorPanel_Close)

function GovernorPanel_Closed(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_Closed", nil, ...)
end

LuaEvents.GovernorPanel_Closed.Add(GovernorPanel_Closed)

function GovernorPanel_ClosedDetails(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_ClosedDetails", nil, ...)
end

LuaEvents.GovernorPanel_ClosedDetails.Add(GovernorPanel_ClosedDetails)

function GovernorPanel_Open(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_Open", nil, ...)
end

LuaEvents.GovernorPanel_Open.Add(GovernorPanel_Open)

function GovernorPanel_Opened(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_Opened", nil, ...)
end

LuaEvents.GovernorPanel_Opened.Add(GovernorPanel_Opened)

function GovernorPanel_Toggle(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_Toggle", nil, ...)
end

LuaEvents.GovernorPanel_Toggle.Add(GovernorPanel_Toggle)

function GreatPeopleHeroPanel_Close(...)
    PrintEventWithArguments("LuaEvents.GreatPeopleHeroPanel_Close", nil, ...)
end

LuaEvents.GreatPeopleHeroPanel_Close.Add(GreatPeopleHeroPanel_Close)

function GreatPeopleHeroPanel_Show(...)
    PrintEventWithArguments("LuaEvents.GreatPeopleHeroPanel_Show", nil, ...)
end

LuaEvents.GreatPeopleHeroPanel_Show.Add(GreatPeopleHeroPanel_Show)

function GreatPeopleHeroPanel_SizeChanged(...)
    PrintEventWithArguments("LuaEvents.GreatPeopleHeroPanel_SizeChanged", nil, ...)
end

LuaEvents.GreatPeopleHeroPanel_SizeChanged.Add(GreatPeopleHeroPanel_SizeChanged)

function GreatPeoplePopup_ClearHeroes(...)
    PrintEventWithArguments("LuaEvents.GreatPeoplePopup_ClearHeroes", nil, ...)
end

LuaEvents.GreatPeoplePopup_ClearHeroes.Add(GreatPeoplePopup_ClearHeroes)

function GreatPeoplePopup_RefreshHeroes(...)
    PrintEventWithArguments("LuaEvents.GreatPeoplePopup_RefreshHeroes", nil, ...)
end

LuaEvents.GreatPeoplePopup_RefreshHeroes.Add(GreatPeoplePopup_RefreshHeroes)

function GreatPeople_CloseGreatPeople(...)
    PrintEventWithArguments("LuaEvents.GreatPeople_CloseGreatPeople", nil, ...)
end

LuaEvents.GreatPeople_CloseGreatPeople.Add(GreatPeople_CloseGreatPeople)

function GreatPeople_OpenGreatPeople(...)
    PrintEventWithArguments("LuaEvents.GreatPeople_OpenGreatPeople", nil, ...)
end

LuaEvents.GreatPeople_OpenGreatPeople.Add(GreatPeople_OpenGreatPeople)

function GreatWorkCreated_OpenGreatWorksOverview(...)
    PrintEventWithArguments("LuaEvents.GreatWorkCreated_OpenGreatWorksOverview", nil, ...)
end

LuaEvents.GreatWorkCreated_OpenGreatWorksOverview.Add(GreatWorkCreated_OpenGreatWorksOverview)

function GreatWorksOverview_ViewGreatWork(...)
    PrintEventWithArguments("LuaEvents.GreatWorksOverview_ViewGreatWork", nil, ...)
end

LuaEvents.GreatWorksOverview_ViewGreatWork.Add(GreatWorksOverview_ViewGreatWork)

function GreatWorks_CloseGreatWorks(...)
    PrintEventWithArguments("LuaEvents.GreatWorks_CloseGreatWorks", nil, ...)
end

LuaEvents.GreatWorks_CloseGreatWorks.Add(GreatWorks_CloseGreatWorks)

function GreatWorks_OpenGreatWorks(...)
    PrintEventWithArguments("LuaEvents.GreatWorks_OpenGreatWorks", nil, ...)
end

LuaEvents.GreatWorks_OpenGreatWorks.Add(GreatWorks_OpenGreatWorks)

function HeroesPopup_ShowNewHero(...)
    PrintEventWithArguments("LuaEvents.HeroesPopup_ShowNewHero", nil, ...)
end

LuaEvents.HeroesPopup_ShowNewHero.Add(HeroesPopup_ShowNewHero)

function HistoricMoments_Close(...)
    PrintEventWithArguments("LuaEvents.HistoricMoments_Close", nil, ...)
end

LuaEvents.HistoricMoments_Close.Add(HistoricMoments_Close)

function HistoricMoments_Closed(...)
    PrintEventWithArguments("LuaEvents.HistoricMoments_Closed", nil, ...)
end

LuaEvents.HistoricMoments_Closed.Add(HistoricMoments_Closed)

function HistoricMoments_Opened(...)
    PrintEventWithArguments("LuaEvents.HistoricMoments_Opened", nil, ...)
end

LuaEvents.HistoricMoments_Opened.Add(HistoricMoments_Opened)

function HostGame_SetLoadGameServerType(...)
    PrintEventWithArguments("LuaEvents.HostGame_SetLoadGameServerType", nil, ...)
end

LuaEvents.HostGame_SetLoadGameServerType.Add(HostGame_SetLoadGameServerType)

function HostGame_ShowStagingRoom(...)
    PrintEventWithArguments("LuaEvents.HostGame_ShowStagingRoom", nil, ...)
end

LuaEvents.HostGame_ShowStagingRoom.Add(HostGame_ShowStagingRoom)

function InGameTopOptionsMenu_Close(...)
    PrintEventWithArguments("LuaEvents.InGameTopOptionsMenu_Close", nil, ...)
end

LuaEvents.InGameTopOptionsMenu_Close.Add(InGameTopOptionsMenu_Close)

function InGameTopOptionsMenu_SetLoadGameServerType(...)
    PrintEventWithArguments("LuaEvents.InGameTopOptionsMenu_SetLoadGameServerType", nil, ...)
end

LuaEvents.InGameTopOptionsMenu_SetLoadGameServerType.Add(InGameTopOptionsMenu_SetLoadGameServerType)

function InGameTopOptionsMenu_Show(...)
    PrintEventWithArguments("LuaEvents.InGameTopOptionsMenu_Show", nil, ...)
end

LuaEvents.InGameTopOptionsMenu_Show.Add(InGameTopOptionsMenu_Show)

function InGameTopOptionsMenu_ShowExpansionIntro(...)
    PrintEventWithArguments("LuaEvents.InGameTopOptionsMenu_ShowExpansionIntro", nil, ...)
end

LuaEvents.InGameTopOptionsMenu_ShowExpansionIntro.Add(InGameTopOptionsMenu_ShowExpansionIntro)

function InGame_OpenInGameOptionsMenu(...)
    PrintEventWithArguments("LuaEvents.InGame_OpenInGameOptionsMenu", nil, ...)
end

LuaEvents.InGame_OpenInGameOptionsMenu.Add(InGame_OpenInGameOptionsMenu)

function JoiningRoom_ShowStagingRoom(...)
    PrintEventWithArguments("LuaEvents.JoiningRoom_ShowStagingRoom", nil, ...)
end

LuaEvents.JoiningRoom_ShowStagingRoom.Add(JoiningRoom_ShowStagingRoom)

function JoiningRoom_Showing(...)
    PrintEventWithArguments("LuaEvents.JoiningRoom_Showing", nil, ...)
end

LuaEvents.JoiningRoom_Showing.Add(JoiningRoom_Showing)

function LaunchBar_CheckPopupsOpen(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_CheckPopupsOpen", nil, ...)
end

LuaEvents.LaunchBar_CheckPopupsOpen.Add(LaunchBar_CheckPopupsOpen)

function LaunchBar_CloseChoosers(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_CloseChoosers", nil, ...)
end

LuaEvents.LaunchBar_CloseChoosers.Add(LaunchBar_CloseChoosers)

function LaunchBar_CloseCivicsTree(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_CloseCivicsTree", nil, ...)
end

LuaEvents.LaunchBar_CloseCivicsTree.Add(LaunchBar_CloseCivicsTree)

function LaunchBar_CloseGovernmentPanel(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_CloseGovernmentPanel", nil, ...)
end

LuaEvents.LaunchBar_CloseGovernmentPanel.Add(LaunchBar_CloseGovernmentPanel)

function LaunchBar_CloseGreatPeoplePopup(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_CloseGreatPeoplePopup", nil, ...)
end

LuaEvents.LaunchBar_CloseGreatPeoplePopup.Add(LaunchBar_CloseGreatPeoplePopup)

function LaunchBar_CloseGreatWorksOverview(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_CloseGreatWorksOverview", nil, ...)
end

LuaEvents.LaunchBar_CloseGreatWorksOverview.Add(LaunchBar_CloseGreatWorksOverview)

function LaunchBar_ClosePantheonChooser(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_ClosePantheonChooser", nil, ...)
end

LuaEvents.LaunchBar_ClosePantheonChooser.Add(LaunchBar_ClosePantheonChooser)

function LaunchBar_CloseReligionPanel(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_CloseReligionPanel", nil, ...)
end

LuaEvents.LaunchBar_CloseReligionPanel.Add(LaunchBar_CloseReligionPanel)

function LaunchBar_CloseTechTree(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_CloseTechTree", nil, ...)
end

LuaEvents.LaunchBar_CloseTechTree.Add(LaunchBar_CloseTechTree)

function LaunchBar_GovernmentOpenGovernments(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_GovernmentOpenGovernments", nil, ...)
end

LuaEvents.LaunchBar_GovernmentOpenGovernments.Add(LaunchBar_GovernmentOpenGovernments)

function LaunchBar_GovernmentOpenMyGovernment(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_GovernmentOpenMyGovernment", nil, ...)
end

LuaEvents.LaunchBar_GovernmentOpenMyGovernment.Add(LaunchBar_GovernmentOpenMyGovernment)

function LaunchBar_OpenGreatPeoplePopup(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_OpenGreatPeoplePopup", nil, ...)
end

LuaEvents.LaunchBar_OpenGreatPeoplePopup.Add(LaunchBar_OpenGreatPeoplePopup)

function LaunchBar_OpenGreatWorksOverview(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_OpenGreatWorksOverview", nil, ...)
end

LuaEvents.LaunchBar_OpenGreatWorksOverview.Add(LaunchBar_OpenGreatWorksOverview)

function LaunchBar_OpenPantheonChooser(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_OpenPantheonChooser", nil, ...)
end

LuaEvents.LaunchBar_OpenPantheonChooser.Add(LaunchBar_OpenPantheonChooser)

function LaunchBar_OpenReligionPanel(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_OpenReligionPanel", nil, ...)
end

LuaEvents.LaunchBar_OpenReligionPanel.Add(LaunchBar_OpenReligionPanel)

function LaunchBar_RaiseCivicsTree(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_RaiseCivicsTree", nil, ...)
end

LuaEvents.LaunchBar_RaiseCivicsTree.Add(LaunchBar_RaiseCivicsTree)

function LaunchBar_RaiseTechTree(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_RaiseTechTree", nil, ...)
end

LuaEvents.LaunchBar_RaiseTechTree.Add(LaunchBar_RaiseTechTree)

function LaunchBar_Resize(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_Resize", nil, ...)
end

LuaEvents.LaunchBar_Resize.Add(LaunchBar_Resize)

function Launchbar_Expansion2_ClimateScreen_Close(...)
    PrintEventWithArguments("LuaEvents.Launchbar_Expansion2_ClimateScreen_Close", nil, ...)
end

LuaEvents.Launchbar_Expansion2_ClimateScreen_Close.Add(Launchbar_Expansion2_ClimateScreen_Close)

function Launchbar_ToggleClimateScreen(...)
    PrintEventWithArguments("LuaEvents.Launchbar_ToggleClimateScreen", nil, ...)
end

LuaEvents.Launchbar_ToggleClimateScreen.Add(Launchbar_ToggleClimateScreen)

function LeaderPicker_Initialize(...)
    PrintEventWithArguments("LuaEvents.LeaderPicker_Initialize", nil, ...)
end

LuaEvents.LeaderPicker_Initialize.Add(LeaderPicker_Initialize)

function LeaderPicker_SetParameterValues(...)
    PrintEventWithArguments("LuaEvents.LeaderPicker_SetParameterValues", nil, ...)
end

LuaEvents.LeaderPicker_SetParameterValues.Add(LeaderPicker_SetParameterValues)

function Lobby_RaiseHostGame(...)
    PrintEventWithArguments("LuaEvents.Lobby_RaiseHostGame", nil, ...)
end

LuaEvents.Lobby_RaiseHostGame.Add(Lobby_RaiseHostGame)

function Lower_State_Transition(...)
    PrintEventWithArguments("LuaEvents.Lower_State_Transition", nil, ...)
end

LuaEvents.Lower_State_Transition.Add(Lower_State_Transition)

function MainMenu_LaunchError(...)
    PrintEventWithArguments("LuaEvents.MainMenu_LaunchError", nil, ...)
end

LuaEvents.MainMenu_LaunchError.Add(MainMenu_LaunchError)

function MainMenu_RaiseHostGame(...)
    PrintEventWithArguments("LuaEvents.MainMenu_RaiseHostGame", nil, ...)
end

LuaEvents.MainMenu_RaiseHostGame.Add(MainMenu_RaiseHostGame)

function MainMenu_SetLoadGameServerType(...)
    PrintEventWithArguments("LuaEvents.MainMenu_SetLoadGameServerType", nil, ...)
end

LuaEvents.MainMenu_SetLoadGameServerType.Add(MainMenu_SetLoadGameServerType)

function MainMenu_ShowAdditionalContent(...)
    PrintEventWithArguments("LuaEvents.MainMenu_ShowAdditionalContent", nil, ...)
end

LuaEvents.MainMenu_ShowAdditionalContent.Add(MainMenu_ShowAdditionalContent)

function MainMenu_ShowCivRoyaleIntro(...)
    PrintEventWithArguments("LuaEvents.MainMenu_ShowCivRoyaleIntro", nil, ...)
end

LuaEvents.MainMenu_ShowCivRoyaleIntro.Add(MainMenu_ShowCivRoyaleIntro)

function MainMenu_ShowPiratesIntro(...)
    PrintEventWithArguments("LuaEvents.MainMenu_ShowPiratesIntro", nil, ...)
end

LuaEvents.MainMenu_ShowPiratesIntro.Add(MainMenu_ShowPiratesIntro)

function MainMenu_UserRequestClose(...)
    PrintEventWithArguments("LuaEvents.MainMenu_UserRequestClose", nil, ...)
end

LuaEvents.MainMenu_UserRequestClose.Add(MainMenu_UserRequestClose)

function MapPinPopup_RequestChatPlayerTarget(...)
    PrintEventWithArguments("LuaEvents.MapPinPopup_RequestChatPlayerTarget", nil, ...)
end

LuaEvents.MapPinPopup_RequestChatPlayerTarget.Add(MapPinPopup_RequestChatPlayerTarget)

function MapPinPopup_RequestMapPin(...)
    PrintEventWithArguments("LuaEvents.MapPinPopup_RequestMapPin", nil, ...)
end

LuaEvents.MapPinPopup_RequestMapPin.Add(MapPinPopup_RequestMapPin)

function MapPinPopup_SendPinToChat(...)
    PrintEventWithArguments("LuaEvents.MapPinPopup_SendPinToChat", nil, ...)
end

LuaEvents.MapPinPopup_SendPinToChat.Add(MapPinPopup_SendPinToChat)

function MapSearch_PanelClosed(...)
    PrintEventWithArguments("LuaEvents.MapSearch_PanelClosed", nil, ...)
end

LuaEvents.MapSearch_PanelClosed.Add(MapSearch_PanelClosed)

function MapSearch_PanelOpened(...)
    PrintEventWithArguments("LuaEvents.MapSearch_PanelOpened", nil, ...)
end

LuaEvents.MapSearch_PanelOpened.Add(MapSearch_PanelOpened)

function MapSelect_ClearMapData(...)
    PrintEventWithArguments("LuaEvents.MapSelect_ClearMapData", nil, ...)
end

LuaEvents.MapSelect_ClearMapData.Add(MapSelect_ClearMapData)

function MapSelect_PopulatedMaps(...)
    PrintEventWithArguments("LuaEvents.MapSelect_PopulatedMaps", nil, ...)
end

LuaEvents.MapSelect_PopulatedMaps.Add(MapSelect_PopulatedMaps)

function MapSelect_SetMapByValue(...)
    PrintEventWithArguments("LuaEvents.MapSelect_SetMapByValue", nil, ...)
end

LuaEvents.MapSelect_SetMapByValue.Add(MapSelect_SetMapByValue)

function MinimapPanel_AddContinentColorPair(...)
    PrintEventWithArguments("LuaEvents.MinimapPanel_AddContinentColorPair", nil, ...)
end

LuaEvents.MinimapPanel_AddContinentColorPair.Add(MinimapPanel_AddContinentColorPair)

function MinimapPanel_CloseAllLenses(...)
    PrintEventWithArguments("LuaEvents.MinimapPanel_CloseAllLenses", nil, ...)
end

LuaEvents.MinimapPanel_CloseAllLenses.Add(MinimapPanel_CloseAllLenses)

function MinimapPanel_RefreshMinimapOptions(...)
    PrintEventWithArguments("LuaEvents.MinimapPanel_RefreshMinimapOptions", nil, ...)
end

LuaEvents.MinimapPanel_RefreshMinimapOptions.Add(MinimapPanel_RefreshMinimapOptions)

function MinimapPanel_ToggleGrid(...)
    PrintEventWithArguments("LuaEvents.MinimapPanel_ToggleGrid", nil, ...)
end

LuaEvents.MinimapPanel_ToggleGrid.Add(MinimapPanel_ToggleGrid)

function ModsIAP(...)
    PrintEventWithArguments("LuaEvents.ModsIAP", nil, ...)
end

LuaEvents.ModsIAP.Add(ModsIAP)

function ModsIAPAutoUpdate(...)
    PrintEventWithArguments("LuaEvents.ModsIAPAutoUpdate", nil, ...)
end

LuaEvents.ModsIAPAutoUpdate.Add(ModsIAPAutoUpdate)

function Mods_UpdateHostGameSettings(...)
    PrintEventWithArguments("LuaEvents.Mods_UpdateHostGameSettings", nil, ...)
end

LuaEvents.Mods_UpdateHostGameSettings.Add(Mods_UpdateHostGameSettings)

function MultiSelectWindow_Initialize(...)
    PrintEventWithArguments("LuaEvents.MultiSelectWindow_Initialize", nil, ...)
end

LuaEvents.MultiSelectWindow_Initialize.Add(MultiSelectWindow_Initialize)

function MultiSelectWindow_SetParameterValues(...)
    PrintEventWithArguments("LuaEvents.MultiSelectWindow_SetParameterValues", nil, ...)
end

LuaEvents.MultiSelectWindow_SetParameterValues.Add(MultiSelectWindow_SetParameterValues)

function MultiplayerPopup(...)
    PrintEventWithArguments("LuaEvents.MultiplayerPopup", nil, ...)
end

LuaEvents.MultiplayerPopup.Add(MultiplayerPopup)

function Multiplayer_ExitShell(...)
    PrintEventWithArguments("LuaEvents.Multiplayer_ExitShell", nil, ...)
end

LuaEvents.Multiplayer_ExitShell.Add(Multiplayer_ExitShell)

function MyScreen_Closed(...)
    PrintEventWithArguments("LuaEvents.MyScreen_Closed", nil, ...)
end

LuaEvents.MyScreen_Closed.Add(MyScreen_Closed)

function MyScreen_Opened(...)
    PrintEventWithArguments("LuaEvents.MyScreen_Opened", nil, ...)
end

LuaEvents.MyScreen_Opened.Add(MyScreen_Opened)

function NaturalDisasterPopup_Closed(...)
    PrintEventWithArguments("LuaEvents.NaturalDisasterPopup_Closed", nil, ...)
end

LuaEvents.NaturalDisasterPopup_Closed.Add(NaturalDisasterPopup_Closed)

function NaturalDisasterPopup_Shown(...)
    PrintEventWithArguments("LuaEvents.NaturalDisasterPopup_Shown", nil, ...)
end

LuaEvents.NaturalDisasterPopup_Shown.Add(NaturalDisasterPopup_Shown)

function NaturalWonderPopup_Closed(...)
    PrintEventWithArguments("LuaEvents.NaturalWonderPopup_Closed", nil, ...)
end

LuaEvents.NaturalWonderPopup_Closed.Add(NaturalWonderPopup_Closed)

function NaturalWonderPopup_Shown(...)
    PrintEventWithArguments("LuaEvents.NaturalWonderPopup_Shown", nil, ...)
end

LuaEvents.NaturalWonderPopup_Shown.Add(NaturalWonderPopup_Shown)

function NewGameInitialized(...)
    PrintEventWithArguments("LuaEvents.NewGameInitialized", nil, ...)
end

LuaEvents.NewGameInitialized.Add(NewGameInitialized)

function NotificationPanel_ChooseProduction(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_ChooseProduction", nil, ...)
end

LuaEvents.NotificationPanel_ChooseProduction.Add(NotificationPanel_ChooseProduction)

function NotificationPanel_EmergencyClicked(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_EmergencyClicked", nil, ...)
end

LuaEvents.NotificationPanel_EmergencyClicked.Add(NotificationPanel_EmergencyClicked)

function NotificationPanel_GovernmentOpenGovernments(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_GovernmentOpenGovernments", nil, ...)
end

LuaEvents.NotificationPanel_GovernmentOpenGovernments.Add(NotificationPanel_GovernmentOpenGovernments)

function NotificationPanel_GovernmentOpenPolicies(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_GovernmentOpenPolicies", nil, ...)
end

LuaEvents.NotificationPanel_GovernmentOpenPolicies.Add(NotificationPanel_GovernmentOpenPolicies)

function NotificationPanel_GrievanceTalkToLeader(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_GrievanceTalkToLeader", nil, ...)
end

LuaEvents.NotificationPanel_GrievanceTalkToLeader.Add(NotificationPanel_GrievanceTalkToLeader)

function NotificationPanel_HeroDiscovered(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_HeroDiscovered", nil, ...)
end

LuaEvents.NotificationPanel_HeroDiscovered.Add(NotificationPanel_HeroDiscovered)

function NotificationPanel_HeroExpired(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_HeroExpired", nil, ...)
end

LuaEvents.NotificationPanel_HeroExpired.Add(NotificationPanel_HeroExpired)

function NotificationPanel_OpenArtifactPanel(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenArtifactPanel", nil, ...)
end

LuaEvents.NotificationPanel_OpenArtifactPanel.Add(NotificationPanel_OpenArtifactPanel)

function NotificationPanel_OpenCityStatesSendEnvoys(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenCityStatesSendEnvoys", nil, ...)
end

LuaEvents.NotificationPanel_OpenCityStatesSendEnvoys.Add(NotificationPanel_OpenCityStatesSendEnvoys)

function NotificationPanel_OpenDisloyalCityChooser(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenDisloyalCityChooser", nil, ...)
end

LuaEvents.NotificationPanel_OpenDisloyalCityChooser.Add(NotificationPanel_OpenDisloyalCityChooser)

function NotificationPanel_OpenEspionageEscape(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenEspionageEscape", nil, ...)
end

LuaEvents.NotificationPanel_OpenEspionageEscape.Add(NotificationPanel_OpenEspionageEscape)

function NotificationPanel_OpenGreatPeoplePopup(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenGreatPeoplePopup", nil, ...)
end

LuaEvents.NotificationPanel_OpenGreatPeoplePopup.Add(NotificationPanel_OpenGreatPeoplePopup)

function NotificationPanel_OpenPantheonChooser(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenPantheonChooser", nil, ...)
end

LuaEvents.NotificationPanel_OpenPantheonChooser.Add(NotificationPanel_OpenPantheonChooser)

function NotificationPanel_OpenRazeCityChooser(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenRazeCityChooser", nil, ...)
end

LuaEvents.NotificationPanel_OpenRazeCityChooser.Add(NotificationPanel_OpenRazeCityChooser)

function NotificationPanel_OpenReligionPanel(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenReligionPanel", nil, ...)
end

LuaEvents.NotificationPanel_OpenReligionPanel.Add(NotificationPanel_OpenReligionPanel)

function NotificationPanel_OpenWorldCongressProposeEmergencies(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenWorldCongressProposeEmergencies", nil, ...)
end

LuaEvents.NotificationPanel_OpenWorldCongressProposeEmergencies.Add(NotificationPanel_OpenWorldCongressProposeEmergencies)

function NotificationPanel_OpenWorldCongressResults(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenWorldCongressResults", nil, ...)
end

LuaEvents.NotificationPanel_OpenWorldCongressResults.Add(NotificationPanel_OpenWorldCongressResults)

function NotificationPanel_ResumeCongress(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_ResumeCongress", nil, ...)
end

LuaEvents.NotificationPanel_ResumeCongress.Add(NotificationPanel_ResumeCongress)

function NotificationPanel_SecretSocietyDiscovered(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_SecretSocietyDiscovered", nil, ...)
end

LuaEvents.NotificationPanel_SecretSocietyDiscovered.Add(NotificationPanel_SecretSocietyDiscovered)

function NotificationPanel_SecretSocietyJoined(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_SecretSocietyJoined", nil, ...)
end

LuaEvents.NotificationPanel_SecretSocietyJoined.Add(NotificationPanel_SecretSocietyJoined)

function NotificationPanel_ShowCivicBoost(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_ShowCivicBoost", nil, ...)
end

LuaEvents.NotificationPanel_ShowCivicBoost.Add(NotificationPanel_ShowCivicBoost)

function NotificationPanel_ShowCivicDiscovered(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_ShowCivicDiscovered", nil, ...)
end

LuaEvents.NotificationPanel_ShowCivicDiscovered.Add(NotificationPanel_ShowCivicDiscovered)

function NotificationPanel_ShowContinentLens(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_ShowContinentLens", nil, ...)
end

LuaEvents.NotificationPanel_ShowContinentLens.Add(NotificationPanel_ShowContinentLens)

function NotificationPanel_ShowRelicCreated(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_ShowRelicCreated", nil, ...)
end

LuaEvents.NotificationPanel_ShowRelicCreated.Add(NotificationPanel_ShowRelicCreated)

function NotificationPanel_ShowTechBoost(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_ShowTechBoost", nil, ...)
end

LuaEvents.NotificationPanel_ShowTechBoost.Add(NotificationPanel_ShowTechBoost)

function NotificationPanel_ShowTechDiscovered(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_ShowTechDiscovered", nil, ...)
end

LuaEvents.NotificationPanel_ShowTechDiscovered.Add(NotificationPanel_ShowTechDiscovered)

function NotificationPanel_UserNotificationActivate(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_UserNotificationActivate", nil, ...)
end

LuaEvents.NotificationPanel_UserNotificationActivate.Add(NotificationPanel_UserNotificationActivate)

function OnPlagueLensOn(...)
    PrintEventWithArguments("LuaEvents.OnPlagueLensOn", nil, ...)
end

LuaEvents.OnPlagueLensOn.Add(OnPlagueLensOn)

function OnRaisePopupInGame(...)
    PrintEventWithArguments("LuaEvents.OnRaisePopupInGame", nil, ...)
end

LuaEvents.OnRaisePopupInGame.Add(OnRaisePopupInGame)

function OnViewLoyaltyLens(...)
    PrintEventWithArguments("LuaEvents.OnViewLoyaltyLens", nil, ...)
end

LuaEvents.OnViewLoyaltyLens.Add(OnViewLoyaltyLens)

function OnViewPlagueLens(...)
    PrintEventWithArguments("LuaEvents.OnViewPlagueLens", nil, ...)
end

LuaEvents.OnViewPlagueLens.Add(OnViewPlagueLens)

function OnViewPowerLens(...)
    PrintEventWithArguments("LuaEvents.OnViewPowerLens", nil, ...)
end

LuaEvents.OnViewPowerLens.Add(OnViewPowerLens)

function OnViewReligionLens(...)
    PrintEventWithArguments("LuaEvents.OnViewReligionLens", nil, ...)
end

LuaEvents.OnViewReligionLens.Add(OnViewReligionLens)

function OpenCivilopedia(...)
    PrintEventWithArguments("LuaEvents.OpenCivilopedia", nil, ...)
end

LuaEvents.OpenCivilopedia.Add(OpenCivilopedia)

function PBCNotificationPopup_ShowUnseenComplete(...)
    PrintEventWithArguments("LuaEvents.PBCNotificationPopup_ShowUnseenComplete", nil, ...)
end

LuaEvents.PBCNotificationPopup_ShowUnseenComplete.Add(PBCNotificationPopup_ShowUnseenComplete)

function PBCNotificationPopup_ShowYourTurn(...)
    PrintEventWithArguments("LuaEvents.PBCNotificationPopup_ShowYourTurn", nil, ...)
end

LuaEvents.PBCNotificationPopup_ShowYourTurn.Add(PBCNotificationPopup_ShowYourTurn)

function PBCNotifyRemind_ShowOptions(...)
    PrintEventWithArguments("LuaEvents.PBCNotifyRemind_ShowOptions", nil, ...)
end

LuaEvents.PBCNotifyRemind_ShowOptions.Add(PBCNotifyRemind_ShowOptions)

function PantheonChooser_CloseReligion(...)
    PrintEventWithArguments("LuaEvents.PantheonChooser_CloseReligion", nil, ...)
end

LuaEvents.PantheonChooser_CloseReligion.Add(PantheonChooser_CloseReligion)

function PantheonChooser_OpenReligion(...)
    PrintEventWithArguments("LuaEvents.PantheonChooser_OpenReligion", nil, ...)
end

LuaEvents.PantheonChooser_OpenReligion.Add(PantheonChooser_OpenReligion)

function PantheonChooser_OpenReligionPanel(...)
    PrintEventWithArguments("LuaEvents.PantheonChooser_OpenReligionPanel", nil, ...)
end

LuaEvents.PantheonChooser_OpenReligionPanel.Add(PantheonChooser_OpenReligionPanel)

function PartialScreenHooks_CloseAllExcept(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseAllExcept", nil, ...)
end

LuaEvents.PartialScreenHooks_CloseAllExcept.Add(PartialScreenHooks_CloseAllExcept)

function PartialScreenHooks_CloseCityStates(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseCityStates", nil, ...)
end

LuaEvents.PartialScreenHooks_CloseCityStates.Add(PartialScreenHooks_CloseCityStates)

function PartialScreenHooks_CloseEraProgressPanel(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseEraProgressPanel", nil, ...)
end

LuaEvents.PartialScreenHooks_CloseEraProgressPanel.Add(PartialScreenHooks_CloseEraProgressPanel)

function PartialScreenHooks_CloseEspionage(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseEspionage", nil, ...)
end

LuaEvents.PartialScreenHooks_CloseEspionage.Add(PartialScreenHooks_CloseEspionage)

function PartialScreenHooks_CloseReportsList(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseReportsList", nil, ...)
end

LuaEvents.PartialScreenHooks_CloseReportsList.Add(PartialScreenHooks_CloseReportsList)

function PartialScreenHooks_CloseTradeOverview(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseTradeOverview", nil, ...)
end

LuaEvents.PartialScreenHooks_CloseTradeOverview.Add(PartialScreenHooks_CloseTradeOverview)

function PartialScreenHooks_CloseWorldRankings(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseWorldRankings", nil, ...)
end

LuaEvents.PartialScreenHooks_CloseWorldRankings.Add(PartialScreenHooks_CloseWorldRankings)

function PartialScreenHooks_Expansion1_ToggleEraProgress(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_Expansion1_ToggleEraProgress", nil, ...)
end

LuaEvents.PartialScreenHooks_Expansion1_ToggleEraProgress.Add(PartialScreenHooks_Expansion1_ToggleEraProgress)

function PartialScreenHooks_Expansion2_MyScreen(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_Expansion2_MyScreen", nil, ...)
end

LuaEvents.PartialScreenHooks_Expansion2_MyScreen.Add(PartialScreenHooks_Expansion2_MyScreen)

function PartialScreenHooks_OpenCityStates(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenCityStates", nil, ...)
end

LuaEvents.PartialScreenHooks_OpenCityStates.Add(PartialScreenHooks_OpenCityStates)

function PartialScreenHooks_OpenEraProgressPanel(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenEraProgressPanel", nil, ...)
end

LuaEvents.PartialScreenHooks_OpenEraProgressPanel.Add(PartialScreenHooks_OpenEraProgressPanel)

function PartialScreenHooks_OpenEspionage(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenEspionage", nil, ...)
end

LuaEvents.PartialScreenHooks_OpenEspionage.Add(PartialScreenHooks_OpenEspionage)

function PartialScreenHooks_OpenReportsList(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenReportsList", nil, ...)
end

LuaEvents.PartialScreenHooks_OpenReportsList.Add(PartialScreenHooks_OpenReportsList)

function PartialScreenHooks_OpenTradeOverview(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenTradeOverview", nil, ...)
end

LuaEvents.PartialScreenHooks_OpenTradeOverview.Add(PartialScreenHooks_OpenTradeOverview)

function PartialScreenHooks_OpenWorldRankings(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenWorldRankings", nil, ...)
end

LuaEvents.PartialScreenHooks_OpenWorldRankings.Add(PartialScreenHooks_OpenWorldRankings)

function PartialScreenHooks_OpenWorldRankingsCulture(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenWorldRankingsCulture", nil, ...)
end

LuaEvents.PartialScreenHooks_OpenWorldRankingsCulture.Add(PartialScreenHooks_OpenWorldRankingsCulture)

function PartialScreenHooks_Realize(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_Realize", nil, ...)
end

LuaEvents.PartialScreenHooks_Realize.Add(PartialScreenHooks_Realize)

function PartialScreenHooks_ToggleWorldRankings(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_ToggleWorldRankings", nil, ...)
end

LuaEvents.PartialScreenHooks_ToggleWorldRankings.Add(PartialScreenHooks_ToggleWorldRankings)

function PausePanel_OpenInGameOptionsMenu(...)
    PrintEventWithArguments("LuaEvents.PausePanel_OpenInGameOptionsMenu", nil, ...)
end

LuaEvents.PausePanel_OpenInGameOptionsMenu.Add(PausePanel_OpenInGameOptionsMenu)

function PiratesIntro_StartMatchMaking(...)
    PrintEventWithArguments("LuaEvents.PiratesIntro_StartMatchMaking", nil, ...)
end

LuaEvents.PiratesIntro_StartMatchMaking.Add(PiratesIntro_StartMatchMaking)

function PlayTutorial(...)
    PrintEventWithArguments("LuaEvents.PlayTutorial", nil, ...)
end

LuaEvents.PlayTutorial.Add(PlayTutorial)

function PlayerChange_Close(...)
    PrintEventWithArguments("LuaEvents.PlayerChange_Close", nil, ...)
end

LuaEvents.PlayerChange_Close.Add(PlayerChange_Close)

function PlayerChange_OpenInGameOptionsMenu(...)
    PrintEventWithArguments("LuaEvents.PlayerChange_OpenInGameOptionsMenu", nil, ...)
end

LuaEvents.PlayerChange_OpenInGameOptionsMenu.Add(PlayerChange_OpenInGameOptionsMenu)

function PlayerChange_Show(...)
    PrintEventWithArguments("LuaEvents.PlayerChange_Show", nil, ...)
end

LuaEvents.PlayerChange_Show.Add(PlayerChange_Show)

function PlotInfo_HideYieldIcons(...)
    PrintEventWithArguments("LuaEvents.PlotInfo_HideYieldIcons", nil, ...)
end

LuaEvents.PlotInfo_HideYieldIcons.Add(PlotInfo_HideYieldIcons)

function PlotInfo_ShowYieldIcons(...)
    PrintEventWithArguments("LuaEvents.PlotInfo_ShowYieldIcons", nil, ...)
end

LuaEvents.PlotInfo_ShowYieldIcons.Add(PlotInfo_ShowYieldIcons)

function PlotInfo_UpdatePlotTooltip(...)
    PrintEventWithArguments("LuaEvents.PlotInfo_UpdatePlotTooltip", nil, ...)
end

LuaEvents.PlotInfo_UpdatePlotTooltip.Add(PlotInfo_UpdatePlotTooltip)

function PrideMoments_ToggleTimeline(...)
    PrintEventWithArguments("LuaEvents.PrideMoments_ToggleTimeline", nil, ...)
end

LuaEvents.PrideMoments_ToggleTimeline.Add(PrideMoments_ToggleTimeline)

function ProductionManager_SelectedIndexChanged(...)
    PrintEventWithArguments("LuaEvents.ProductionManager_SelectedIndexChanged", nil, ...)
end

LuaEvents.ProductionManager_SelectedIndexChanged.Add(ProductionManager_SelectedIndexChanged)

function ProductionPanel_CancelManagerSelection(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_CancelManagerSelection", nil, ...)
end

LuaEvents.ProductionPanel_CancelManagerSelection.Add(ProductionPanel_CancelManagerSelection)

function ProductionPanel_Close(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_Close", nil, ...)
end

LuaEvents.ProductionPanel_Close.Add(ProductionPanel_Close)

function ProductionPanel_CloseManager(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_CloseManager", nil, ...)
end

LuaEvents.ProductionPanel_CloseManager.Add(ProductionPanel_CloseManager)

function ProductionPanel_IsQueueOpen(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_IsQueueOpen", nil, ...)
end

LuaEvents.ProductionPanel_IsQueueOpen.Add(ProductionPanel_IsQueueOpen)

function ProductionPanel_ListModeChanged(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_ListModeChanged", nil, ...)
end

LuaEvents.ProductionPanel_ListModeChanged.Add(ProductionPanel_ListModeChanged)

function ProductionPanel_Open(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_Open", nil, ...)
end

LuaEvents.ProductionPanel_Open.Add(ProductionPanel_Open)

function ProductionPanel_OpenManager(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_OpenManager", nil, ...)
end

LuaEvents.ProductionPanel_OpenManager.Add(ProductionPanel_OpenManager)

function ProductionPanel_ProductionClicked(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_ProductionClicked", nil, ...)
end

LuaEvents.ProductionPanel_ProductionClicked.Add(ProductionPanel_ProductionClicked)

function ProductionPanel_ToggleManager(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_ToggleManager", nil, ...)
end

LuaEvents.ProductionPanel_ToggleManager.Add(ProductionPanel_ToggleManager)

function ProjectBuiltPopup_Closed(...)
    PrintEventWithArguments("LuaEvents.ProjectBuiltPopup_Closed", nil, ...)
end

LuaEvents.ProjectBuiltPopup_Closed.Add(ProjectBuiltPopup_Closed)

function ProjectBuiltPopup_Shown(...)
    PrintEventWithArguments("LuaEvents.ProjectBuiltPopup_Shown", nil, ...)
end

LuaEvents.ProjectBuiltPopup_Shown.Add(ProjectBuiltPopup_Shown)

function Raise_State_Transition(...)
    PrintEventWithArguments("LuaEvents.Raise_State_Transition", nil, ...)
end

LuaEvents.Raise_State_Transition.Add(Raise_State_Transition)

function RefreshTechBoostList(...)
    PrintEventWithArguments("LuaEvents.RefreshTechBoostList", nil, ...)
end

LuaEvents.RefreshTechBoostList.Add(RefreshTechBoostList)

function RelicScreen_RelicScreenOpened(...)
    PrintEventWithArguments("LuaEvents.RelicScreen_RelicScreenOpened", nil, ...)
end

LuaEvents.RelicScreen_RelicScreenOpened.Add(RelicScreen_RelicScreenOpened)

function Religion_CloseReligion(...)
    PrintEventWithArguments("LuaEvents.Religion_CloseReligion", nil, ...)
end

LuaEvents.Religion_CloseReligion.Add(Religion_CloseReligion)

function Religion_OpenReligion(...)
    PrintEventWithArguments("LuaEvents.Religion_OpenReligion", nil, ...)
end

LuaEvents.Religion_OpenReligion.Add(Religion_OpenReligion)

function ReportsList_OpenCityStatus(...)
    PrintEventWithArguments("LuaEvents.ReportsList_OpenCityStatus", nil, ...)
end

LuaEvents.ReportsList_OpenCityStatus.Add(ReportsList_OpenCityStatus)

function ReportsList_OpenGossip(...)
    PrintEventWithArguments("LuaEvents.ReportsList_OpenGossip", nil, ...)
end

LuaEvents.ReportsList_OpenGossip.Add(ReportsList_OpenGossip)

function ReportsList_OpenResources(...)
    PrintEventWithArguments("LuaEvents.ReportsList_OpenResources", nil, ...)
end

LuaEvents.ReportsList_OpenResources.Add(ReportsList_OpenResources)

function ReportsList_OpenYields(...)
    PrintEventWithArguments("LuaEvents.ReportsList_OpenYields", nil, ...)
end

LuaEvents.ReportsList_OpenYields.Add(ReportsList_OpenYields)

function ResearchChooser_ForceHideWorldTracker(...)
    PrintEventWithArguments("LuaEvents.ResearchChooser_ForceHideWorldTracker", nil, ...)
end

LuaEvents.ResearchChooser_ForceHideWorldTracker.Add(ResearchChooser_ForceHideWorldTracker)

function ResearchChooser_RaiseTechTree(...)
    PrintEventWithArguments("LuaEvents.ResearchChooser_RaiseTechTree", nil, ...)
end

LuaEvents.ResearchChooser_RaiseTechTree.Add(ResearchChooser_RaiseTechTree)

function ResearchChooser_RestoreWorldTracker(...)
    PrintEventWithArguments("LuaEvents.ResearchChooser_RestoreWorldTracker", nil, ...)
end

LuaEvents.ResearchChooser_RestoreWorldTracker.Add(ResearchChooser_RestoreWorldTracker)

function ResetMenus(...)
    PrintEventWithArguments("LuaEvents.ResetMenus", nil, ...)
end

LuaEvents.ResetMenus.Add(ResetMenus)

function RockBandMoviePopup_Closed(...)
    PrintEventWithArguments("LuaEvents.RockBandMoviePopup_Closed", nil, ...)
end

LuaEvents.RockBandMoviePopup_Closed.Add(RockBandMoviePopup_Closed)

function RockBandMoviePopup_OpenRockBandPopup(...)
    PrintEventWithArguments("LuaEvents.RockBandMoviePopup_OpenRockBandPopup", nil, ...)
end

LuaEvents.RockBandMoviePopup_OpenRockBandPopup.Add(RockBandMoviePopup_OpenRockBandPopup)

function RockBandMoviePopup_Shown(...)
    PrintEventWithArguments("LuaEvents.RockBandMoviePopup_Shown", nil, ...)
end

LuaEvents.RockBandMoviePopup_Shown.Add(RockBandMoviePopup_Shown)

function SetCityCiv(...)
    PrintEventWithArguments("LuaEvents.SetCityCiv", nil, ...)
end

LuaEvents.SetCityCiv.Add(SetCityCiv)

function SetKickPlayer(...)
    PrintEventWithArguments("LuaEvents.SetKickPlayer", nil, ...)
end

LuaEvents.SetKickPlayer.Add(SetKickPlayer)

function ShowEndGame(...)
    PrintEventWithArguments("LuaEvents.ShowEndGame", nil, ...)
end

LuaEvents.ShowEndGame.Add(ShowEndGame)

function ShowEnemyCityDetails(...)
    PrintEventWithArguments("LuaEvents.ShowEnemyCityDetails", nil, ...)
end

LuaEvents.ShowEnemyCityDetails.Add(ShowEnemyCityDetails)

function StagingRoom_EnsureHostGame(...)
    PrintEventWithArguments("LuaEvents.StagingRoom_EnsureHostGame", nil, ...)
end

LuaEvents.StagingRoom_EnsureHostGame.Add(StagingRoom_EnsureHostGame)

function StagingRoom_SetPlayerID(...)
    PrintEventWithArguments("LuaEvents.StagingRoom_SetPlayerID", nil, ...)
end

LuaEvents.StagingRoom_SetPlayerID.Add(StagingRoom_SetPlayerID)

function StartCrossPlay(...)
    PrintEventWithArguments("LuaEvents.StartCrossPlay", nil, ...)
end

LuaEvents.StartCrossPlay.Add(StartCrossPlay)

function StartKickVote(...)
    PrintEventWithArguments("LuaEvents.StartKickVote", nil, ...)
end

LuaEvents.StartKickVote.Add(StartKickVote)

function StateTransition_SignalRaised(...)
    PrintEventWithArguments("LuaEvents.StateTransition_SignalRaised", nil, ...)
end

LuaEvents.StateTransition_SignalRaised.Add(StateTransition_SignalRaised)

function StrageticView_MapPlacement_ProductionOpen(...)
    PrintEventWithArguments("LuaEvents.StrageticView_MapPlacement_ProductionOpen", nil, ...)
end

LuaEvents.StrageticView_MapPlacement_ProductionOpen.Add(StrageticView_MapPlacement_ProductionOpen)

function StrategicView_MapPlacement_AddDistrictPlacementShadowHexes(...)
    PrintEventWithArguments("LuaEvents.StrategicView_MapPlacement_AddDistrictPlacementShadowHexes", nil, ...)
end

LuaEvents.StrategicView_MapPlacement_AddDistrictPlacementShadowHexes.Add(StrategicView_MapPlacement_AddDistrictPlacementShadowHexes)

function StrategicView_MapPlacement_ClearDistrictPlacementShadowHexes(...)
    PrintEventWithArguments("LuaEvents.StrategicView_MapPlacement_ClearDistrictPlacementShadowHexes", nil, ...)
end

LuaEvents.StrategicView_MapPlacement_ClearDistrictPlacementShadowHexes.Add(StrategicView_MapPlacement_ClearDistrictPlacementShadowHexes)

function SwitchLayoutPopup_OpenSwitchLayoutPopup(...)
    PrintEventWithArguments("LuaEvents.SwitchLayoutPopup_OpenSwitchLayoutPopup", nil, ...)
end

LuaEvents.SwitchLayoutPopup_OpenSwitchLayoutPopup.Add(SwitchLayoutPopup_OpenSwitchLayoutPopup)

function TechCivicCompletedPopup_CivicShown(...)
    PrintEventWithArguments("LuaEvents.TechCivicCompletedPopup_CivicShown", nil, ...)
end

LuaEvents.TechCivicCompletedPopup_CivicShown.Add(TechCivicCompletedPopup_CivicShown)

function TechCivicCompletedPopup_GovernmentOpenGovernments(...)
    PrintEventWithArguments("LuaEvents.TechCivicCompletedPopup_GovernmentOpenGovernments", nil, ...)
end

LuaEvents.TechCivicCompletedPopup_GovernmentOpenGovernments.Add(TechCivicCompletedPopup_GovernmentOpenGovernments)

function TechCivicCompletedPopup_GovernmentOpenPolicies(...)
    PrintEventWithArguments("LuaEvents.TechCivicCompletedPopup_GovernmentOpenPolicies", nil, ...)
end

LuaEvents.TechCivicCompletedPopup_GovernmentOpenPolicies.Add(TechCivicCompletedPopup_GovernmentOpenPolicies)

function TechCivicCompletedPopup_TechShown(...)
    PrintEventWithArguments("LuaEvents.TechCivicCompletedPopup_TechShown", nil, ...)
end

LuaEvents.TechCivicCompletedPopup_TechShown.Add(TechCivicCompletedPopup_TechShown)

function TechTree_CloseTechTree(...)
    PrintEventWithArguments("LuaEvents.TechTree_CloseTechTree", nil, ...)
end

LuaEvents.TechTree_CloseTechTree.Add(TechTree_CloseTechTree)

function TechTree_OpenTechTree(...)
    PrintEventWithArguments("LuaEvents.TechTree_OpenTechTree", nil, ...)
end

LuaEvents.TechTree_OpenTechTree.Add(TechTree_OpenTechTree)

function ToggleCivilopedia(...)
    PrintEventWithArguments("LuaEvents.ToggleCivilopedia", nil, ...)
end

LuaEvents.ToggleCivilopedia.Add(ToggleCivilopedia)

function TopPanel_CloseReportsScreen(...)
    PrintEventWithArguments("LuaEvents.TopPanel_CloseReportsScreen", nil, ...)
end

LuaEvents.TopPanel_CloseReportsScreen.Add(TopPanel_CloseReportsScreen)

function TopPanel_OpenDiplomacyActionView(...)
    PrintEventWithArguments("LuaEvents.TopPanel_OpenDiplomacyActionView", nil, ...)
end

LuaEvents.TopPanel_OpenDiplomacyActionView.Add(TopPanel_OpenDiplomacyActionView)

function TopPanel_OpenReportsScreen(...)
    PrintEventWithArguments("LuaEvents.TopPanel_OpenReportsScreen", nil, ...)
end

LuaEvents.TopPanel_OpenReportsScreen.Add(TopPanel_OpenReportsScreen)

function TradeOriginChooser_SetTradeUnitStatus(...)
    PrintEventWithArguments("LuaEvents.TradeOriginChooser_SetTradeUnitStatus", nil, ...)
end

LuaEvents.TradeOriginChooser_SetTradeUnitStatus.Add(TradeOriginChooser_SetTradeUnitStatus)

function TradeOverview_SelectRouteFromOverview(...)
    PrintEventWithArguments("LuaEvents.TradeOverview_SelectRouteFromOverview", nil, ...)
end

LuaEvents.TradeOverview_SelectRouteFromOverview.Add(TradeOverview_SelectRouteFromOverview)

function TradeRouteChooser_Close(...)
    PrintEventWithArguments("LuaEvents.TradeRouteChooser_Close", nil, ...)
end

LuaEvents.TradeRouteChooser_Close.Add(TradeRouteChooser_Close)

function TradeRouteChooser_CloseIfPopups(...)
    PrintEventWithArguments("LuaEvents.TradeRouteChooser_CloseIfPopups", nil, ...)
end

LuaEvents.TradeRouteChooser_CloseIfPopups.Add(TradeRouteChooser_CloseIfPopups)

function TradeRouteChooser_Open(...)
    PrintEventWithArguments("LuaEvents.TradeRouteChooser_Open", nil, ...)
end

LuaEvents.TradeRouteChooser_Open.Add(TradeRouteChooser_Open)

function TradeRouteChooser_ReOpen(...)
    PrintEventWithArguments("LuaEvents.TradeRouteChooser_ReOpen", nil, ...)
end

LuaEvents.TradeRouteChooser_ReOpen.Add(TradeRouteChooser_ReOpen)

function TradeRouteChooser_RouteConsidered(...)
    PrintEventWithArguments("LuaEvents.TradeRouteChooser_RouteConsidered", nil, ...)
end

LuaEvents.TradeRouteChooser_RouteConsidered.Add(TradeRouteChooser_RouteConsidered)

function TradeRouteChooser_SetTradeUnitStatus(...)
    PrintEventWithArguments("LuaEvents.TradeRouteChooser_SetTradeUnitStatus", nil, ...)
end

LuaEvents.TradeRouteChooser_SetTradeUnitStatus.Add(TradeRouteChooser_SetTradeUnitStatus)

function TunerEnterDebugMode(...)
    PrintEventWithArguments("LuaEvents.TunerEnterDebugMode", nil, ...)
end

LuaEvents.TunerEnterDebugMode.Add(TunerEnterDebugMode)

function TunerExitDebugMode(...)
    PrintEventWithArguments("LuaEvents.TunerExitDebugMode", nil, ...)
end

LuaEvents.TunerExitDebugMode.Add(TunerExitDebugMode)

function TunerMapLButtonUp(...)
    PrintEventWithArguments("LuaEvents.TunerMapLButtonUp", nil, ...)
end

LuaEvents.TunerMapLButtonUp.Add(TunerMapLButtonUp)

function TunerMapRButtonDown(...)
    PrintEventWithArguments("LuaEvents.TunerMapRButtonDown", nil, ...)
end

LuaEvents.TunerMapRButtonDown.Add(TunerMapRButtonDown)

function TurnBlockerChooseProduction(...)
    PrintEventWithArguments("LuaEvents.TurnBlockerChooseProduction", nil, ...)
end

LuaEvents.TurnBlockerChooseProduction.Add(TurnBlockerChooseProduction)

function TutorialGoals_Hiding(...)
    PrintEventWithArguments("LuaEvents.TutorialGoals_Hiding", nil, ...)
end

LuaEvents.TutorialGoals_Hiding.Add(TutorialGoals_Hiding)

function TutorialGoals_Showing(...)
    PrintEventWithArguments("LuaEvents.TutorialGoals_Showing", nil, ...)
end

LuaEvents.TutorialGoals_Showing.Add(TutorialGoals_Showing)

function TutorialUIRoot_AdvisorLower(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_AdvisorLower", nil, ...)
end

LuaEvents.TutorialUIRoot_AdvisorLower.Add(TutorialUIRoot_AdvisorLower)

function TutorialUIRoot_AdvisorRaise(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_AdvisorRaise", nil, ...)
end

LuaEvents.TutorialUIRoot_AdvisorRaise.Add(TutorialUIRoot_AdvisorRaise)

function TutorialUIRoot_CloseGoals(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_CloseGoals", nil, ...)
end

LuaEvents.TutorialUIRoot_CloseGoals.Add(TutorialUIRoot_CloseGoals)

function TutorialUIRoot_DisableActionForAll(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_DisableActionForAll", nil, ...)
end

LuaEvents.TutorialUIRoot_DisableActionForAll.Add(TutorialUIRoot_DisableActionForAll)

function TutorialUIRoot_DisableActions(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_DisableActions", nil, ...)
end

LuaEvents.TutorialUIRoot_DisableActions.Add(TutorialUIRoot_DisableActions)

function TutorialUIRoot_DisableSettleHintLens(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_DisableSettleHintLens", nil, ...)
end

LuaEvents.TutorialUIRoot_DisableSettleHintLens.Add(TutorialUIRoot_DisableSettleHintLens)

function TutorialUIRoot_DisableTechAndCivicPopups(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_DisableTechAndCivicPopups", nil, ...)
end

LuaEvents.TutorialUIRoot_DisableTechAndCivicPopups.Add(TutorialUIRoot_DisableTechAndCivicPopups)

function TutorialUIRoot_EnableActionForAll(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_EnableActionForAll", nil, ...)
end

LuaEvents.TutorialUIRoot_EnableActionForAll.Add(TutorialUIRoot_EnableActionForAll)

function TutorialUIRoot_EnableActions(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_EnableActions", nil, ...)
end

LuaEvents.TutorialUIRoot_EnableActions.Add(TutorialUIRoot_EnableActions)

function TutorialUIRoot_EnableTechAndCivicPopups(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_EnableTechAndCivicPopups", nil, ...)
end

LuaEvents.TutorialUIRoot_EnableTechAndCivicPopups.Add(TutorialUIRoot_EnableTechAndCivicPopups)

function TutorialUIRoot_FilterKeysActive(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_FilterKeysActive", nil, ...)
end

LuaEvents.TutorialUIRoot_FilterKeysActive.Add(TutorialUIRoot_FilterKeysActive)

function TutorialUIRoot_FilterKeysDisabled(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_FilterKeysDisabled", nil, ...)
end

LuaEvents.TutorialUIRoot_FilterKeysDisabled.Add(TutorialUIRoot_FilterKeysDisabled)

function TutorialUIRoot_GoalAdd(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_GoalAdd", nil, ...)
end

LuaEvents.TutorialUIRoot_GoalAdd.Add(TutorialUIRoot_GoalAdd)

function TutorialUIRoot_GoalAutoRemove(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_GoalAutoRemove", nil, ...)
end

LuaEvents.TutorialUIRoot_GoalAutoRemove.Add(TutorialUIRoot_GoalAutoRemove)

function TutorialUIRoot_GoalMarkComplete(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_GoalMarkComplete", nil, ...)
end

LuaEvents.TutorialUIRoot_GoalMarkComplete.Add(TutorialUIRoot_GoalMarkComplete)

function TutorialUIRoot_GoalRemove(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_GoalRemove", nil, ...)
end

LuaEvents.TutorialUIRoot_GoalRemove.Add(TutorialUIRoot_GoalRemove)

function TutorialUIRoot_GoalsLoadFromDisk(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_GoalsLoadFromDisk", nil, ...)
end

LuaEvents.TutorialUIRoot_GoalsLoadFromDisk.Add(TutorialUIRoot_GoalsLoadFromDisk)

function TutorialUIRoot_HideWorldPointer(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_HideWorldPointer", nil, ...)
end

LuaEvents.TutorialUIRoot_HideWorldPointer.Add(TutorialUIRoot_HideWorldPointer)

function TutorialUIRoot_OpenGoals(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_OpenGoals", nil, ...)
end

LuaEvents.TutorialUIRoot_OpenGoals.Add(TutorialUIRoot_OpenGoals)

function TutorialUIRoot_ShowWorldPointer(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_ShowWorldPointer", nil, ...)
end

LuaEvents.TutorialUIRoot_ShowWorldPointer.Add(TutorialUIRoot_ShowWorldPointer)

function TutorialUIRoot_SimpleInGameMenu(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_SimpleInGameMenu", nil, ...)
end

LuaEvents.TutorialUIRoot_SimpleInGameMenu.Add(TutorialUIRoot_SimpleInGameMenu)

function Tutorial_AddUnitHexRestriction(...)
    PrintEventWithArguments("LuaEvents.Tutorial_AddUnitHexRestriction", nil, ...)
end

LuaEvents.Tutorial_AddUnitHexRestriction.Add(Tutorial_AddUnitHexRestriction)

function Tutorial_AddUnitMoveRestriction(...)
    PrintEventWithArguments("LuaEvents.Tutorial_AddUnitMoveRestriction", nil, ...)
end

LuaEvents.Tutorial_AddUnitMoveRestriction.Add(Tutorial_AddUnitMoveRestriction)

function Tutorial_CityPanelOpen(...)
    PrintEventWithArguments("LuaEvents.Tutorial_CityPanelOpen", nil, ...)
end

LuaEvents.Tutorial_CityPanelOpen.Add(Tutorial_CityPanelOpen)

function Tutorial_ClearAllHexMoveRestrictions(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ClearAllHexMoveRestrictions", nil, ...)
end

LuaEvents.Tutorial_ClearAllHexMoveRestrictions.Add(Tutorial_ClearAllHexMoveRestrictions)

function Tutorial_CloseAllLaunchBarScreens(...)
    PrintEventWithArguments("LuaEvents.Tutorial_CloseAllLaunchBarScreens", nil, ...)
end

LuaEvents.Tutorial_CloseAllLaunchBarScreens.Add(Tutorial_CloseAllLaunchBarScreens)

function Tutorial_CloseAllPartialScreens(...)
    PrintEventWithArguments("LuaEvents.Tutorial_CloseAllPartialScreens", nil, ...)
end

LuaEvents.Tutorial_CloseAllPartialScreens.Add(Tutorial_CloseAllPartialScreens)

function Tutorial_ConstrainMovement(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ConstrainMovement", nil, ...)
end

LuaEvents.Tutorial_ConstrainMovement.Add(Tutorial_ConstrainMovement)

function Tutorial_ContextDisableItems(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ContextDisableItems", nil, ...)
end

LuaEvents.Tutorial_ContextDisableItems.Add(Tutorial_ContextDisableItems)

function Tutorial_DisableMapCancel(...)
    PrintEventWithArguments("LuaEvents.Tutorial_DisableMapCancel", nil, ...)
end

LuaEvents.Tutorial_DisableMapCancel.Add(Tutorial_DisableMapCancel)

function Tutorial_DisableMapDrag(...)
    PrintEventWithArguments("LuaEvents.Tutorial_DisableMapDrag", nil, ...)
end

LuaEvents.Tutorial_DisableMapDrag.Add(Tutorial_DisableMapDrag)

function Tutorial_DisableMapSelect(...)
    PrintEventWithArguments("LuaEvents.Tutorial_DisableMapSelect", nil, ...)
end

LuaEvents.Tutorial_DisableMapSelect.Add(Tutorial_DisableMapSelect)

function Tutorial_EndTutorialRestrictions(...)
    PrintEventWithArguments("LuaEvents.Tutorial_EndTutorialRestrictions", nil, ...)
end

LuaEvents.Tutorial_EndTutorialRestrictions.Add(Tutorial_EndTutorialRestrictions)

function Tutorial_ForceHideWorldTracker(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ForceHideWorldTracker", nil, ...)
end

LuaEvents.Tutorial_ForceHideWorldTracker.Add(Tutorial_ForceHideWorldTracker)

function Tutorial_HideYieldIcons(...)
    PrintEventWithArguments("LuaEvents.Tutorial_HideYieldIcons", nil, ...)
end

LuaEvents.Tutorial_HideYieldIcons.Add(Tutorial_HideYieldIcons)

function Tutorial_PlotToolTipsOff(...)
    PrintEventWithArguments("LuaEvents.Tutorial_PlotToolTipsOff", nil, ...)
end

LuaEvents.Tutorial_PlotToolTipsOff.Add(Tutorial_PlotToolTipsOff)

function Tutorial_PlotToolTipsOn(...)
    PrintEventWithArguments("LuaEvents.Tutorial_PlotToolTipsOn", nil, ...)
end

LuaEvents.Tutorial_PlotToolTipsOn.Add(Tutorial_PlotToolTipsOn)

function Tutorial_ProductionOpen(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ProductionOpen", nil, ...)
end

LuaEvents.Tutorial_ProductionOpen.Add(Tutorial_ProductionOpen)

function Tutorial_RemoveUnitHexRestriction(...)
    PrintEventWithArguments("LuaEvents.Tutorial_RemoveUnitHexRestriction", nil, ...)
end

LuaEvents.Tutorial_RemoveUnitHexRestriction.Add(Tutorial_RemoveUnitHexRestriction)

function Tutorial_RemoveUnitMoveRestrictions(...)
    PrintEventWithArguments("LuaEvents.Tutorial_RemoveUnitMoveRestrictions", nil, ...)
end

LuaEvents.Tutorial_RemoveUnitMoveRestrictions.Add(Tutorial_RemoveUnitMoveRestrictions)

function Tutorial_ResearchOpen(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ResearchOpen", nil, ...)
end

LuaEvents.Tutorial_ResearchOpen.Add(Tutorial_ResearchOpen)

function Tutorial_RestoreWorldTracker(...)
    PrintEventWithArguments("LuaEvents.Tutorial_RestoreWorldTracker", nil, ...)
end

LuaEvents.Tutorial_RestoreWorldTracker.Add(Tutorial_RestoreWorldTracker)

function Tutorial_ShowYieldIcons(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ShowYieldIcons", nil, ...)
end

LuaEvents.Tutorial_ShowYieldIcons.Add(Tutorial_ShowYieldIcons)

function Tutorial_SlowNextTurnEnable(...)
    PrintEventWithArguments("LuaEvents.Tutorial_SlowNextTurnEnable", nil, ...)
end

LuaEvents.Tutorial_SlowNextTurnEnable.Add(Tutorial_SlowNextTurnEnable)

function Tutorial_SwitchToWorldView(...)
    PrintEventWithArguments("LuaEvents.Tutorial_SwitchToWorldView", nil, ...)
end

LuaEvents.Tutorial_SwitchToWorldView.Add(Tutorial_SwitchToWorldView)

function Tutorial_TechTreeScrollToNode(...)
    PrintEventWithArguments("LuaEvents.Tutorial_TechTreeScrollToNode", nil, ...)
end

LuaEvents.Tutorial_TechTreeScrollToNode.Add(Tutorial_TechTreeScrollToNode)

function Tutorial_ToggleInGameOptionsMenu(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ToggleInGameOptionsMenu", nil, ...)
end

LuaEvents.Tutorial_ToggleInGameOptionsMenu.Add(Tutorial_ToggleInGameOptionsMenu)

function Tutorial_TutorialEndHideBulkUI(...)
    PrintEventWithArguments("LuaEvents.Tutorial_TutorialEndHideBulkUI", nil, ...)
end

LuaEvents.Tutorial_TutorialEndHideBulkUI.Add(Tutorial_TutorialEndHideBulkUI)

function UIDebugModeEntered(...)
    PrintEventWithArguments("LuaEvents.UIDebugModeEntered", nil, ...)
end

LuaEvents.UIDebugModeEntered.Add(UIDebugModeEntered)

function UIDebugModeExited(...)
    PrintEventWithArguments("LuaEvents.UIDebugModeExited", nil, ...)
end

LuaEvents.UIDebugModeExited.Add(UIDebugModeExited)

function UnitFlagManager_PointerEntered(...)
    PrintEventWithArguments("LuaEvents.UnitFlagManager_PointerEntered", nil, ...)
end

LuaEvents.UnitFlagManager_PointerEntered.Add(UnitFlagManager_PointerEntered)

function UnitFlagManager_PointerExited(...)
    PrintEventWithArguments("LuaEvents.UnitFlagManager_PointerExited", nil, ...)
end

LuaEvents.UnitFlagManager_PointerExited.Add(UnitFlagManager_PointerExited)

function UnitPanel_CancelMission(...)
    PrintEventWithArguments("LuaEvents.UnitPanel_CancelMission", nil, ...)
end

LuaEvents.UnitPanel_CancelMission.Add(UnitPanel_CancelMission)

function UnitPanel_CivRoyaleScenarioShowUnitFlagCombatPreview(...)
    PrintEventWithArguments("LuaEvents.UnitPanel_CivRoyaleScenarioShowUnitFlagCombatPreview", nil, ...)
end

LuaEvents.UnitPanel_CivRoyaleScenarioShowUnitFlagCombatPreview.Add(UnitPanel_CivRoyaleScenarioShowUnitFlagCombatPreview)

function UnitPanel_HideUnitPromotion(...)
    PrintEventWithArguments("LuaEvents.UnitPanel_HideUnitPromotion", nil, ...)
end

LuaEvents.UnitPanel_HideUnitPromotion.Add(UnitPanel_HideUnitPromotion)

function UnitPanel_PromoteUnit(...)
    PrintEventWithArguments("LuaEvents.UnitPanel_PromoteUnit", nil, ...)
end

LuaEvents.UnitPanel_PromoteUnit.Add(UnitPanel_PromoteUnit)

function UpdateFiraxisLiveState(...)
    PrintEventWithArguments("LuaEvents.UpdateFiraxisLiveState", nil, ...)
end

LuaEvents.UpdateFiraxisLiveState.Add(UpdateFiraxisLiveState)

function WonderBuiltPopup_Closed(...)
    PrintEventWithArguments("LuaEvents.WonderBuiltPopup_Closed", nil, ...)
end

LuaEvents.WonderBuiltPopup_Closed.Add(WonderBuiltPopup_Closed)

function WonderBuiltPopup_Shown(...)
    PrintEventWithArguments("LuaEvents.WonderBuiltPopup_Shown", nil, ...)
end

LuaEvents.WonderBuiltPopup_Shown.Add(WonderBuiltPopup_Shown)

function WorldBuilderLaunchBar_OpenInGameMenu(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderLaunchBar_OpenInGameMenu", nil, ...)
end

LuaEvents.WorldBuilderLaunchBar_OpenInGameMenu.Add(WorldBuilderLaunchBar_OpenInGameMenu)

function WorldBuilderLaunchBar_OpenMapEditor(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderLaunchBar_OpenMapEditor", nil, ...)
end

LuaEvents.WorldBuilderLaunchBar_OpenMapEditor.Add(WorldBuilderLaunchBar_OpenMapEditor)

function WorldBuilderLaunchBar_OpenPlayerEditor(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderLaunchBar_OpenPlayerEditor", nil, ...)
end

LuaEvents.WorldBuilderLaunchBar_OpenPlayerEditor.Add(WorldBuilderLaunchBar_OpenPlayerEditor)

function WorldBuilderMapTools_SetTabHeader(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderMapTools_SetTabHeader", nil, ...)
end

LuaEvents.WorldBuilderMapTools_SetTabHeader.Add(WorldBuilderMapTools_SetTabHeader)

function WorldBuilderModeChangeRequest(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderModeChangeRequest", nil, ...)
end

LuaEvents.WorldBuilderModeChangeRequest.Add(WorldBuilderModeChangeRequest)

function WorldBuilderRiverHighlight(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderRiverHighlight", nil, ...)
end

LuaEvents.WorldBuilderRiverHighlight.Add(WorldBuilderRiverHighlight)

function WorldBuilderToolsPalette_ChangeTool(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderToolsPalette_ChangeTool", nil, ...)
end

LuaEvents.WorldBuilderToolsPalette_ChangeTool.Add(WorldBuilderToolsPalette_ChangeTool)

function WorldBuilderToolsPalette_SetTabHeader(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderToolsPalette_SetTabHeader", nil, ...)
end

LuaEvents.WorldBuilderToolsPalette_SetTabHeader.Add(WorldBuilderToolsPalette_SetTabHeader)

function WorldBuilder_ContinentTypeEdited(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_ContinentTypeEdited", nil, ...)
end

LuaEvents.WorldBuilder_ContinentTypeEdited.Add(WorldBuilder_ContinentTypeEdited)

function WorldBuilder_ExitFSMap(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_ExitFSMap", nil, ...)
end

LuaEvents.WorldBuilder_ExitFSMap.Add(WorldBuilder_ExitFSMap)

function WorldBuilder_ModeChanged(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_ModeChanged", nil, ...)
end

LuaEvents.WorldBuilder_ModeChanged.Add(WorldBuilder_ModeChanged)

function WorldBuilder_PaintOpCompleted(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PaintOpCompleted", nil, ...)
end

LuaEvents.WorldBuilder_PaintOpCompleted.Add(WorldBuilder_PaintOpCompleted)

function WorldBuilder_PlayerAdded(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PlayerAdded", nil, ...)
end

LuaEvents.WorldBuilder_PlayerAdded.Add(WorldBuilder_PlayerAdded)

function WorldBuilder_PlayerCivicEdited(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PlayerCivicEdited", nil, ...)
end

LuaEvents.WorldBuilder_PlayerCivicEdited.Add(WorldBuilder_PlayerCivicEdited)

function WorldBuilder_PlayerEdited(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PlayerEdited", nil, ...)
end

LuaEvents.WorldBuilder_PlayerEdited.Add(WorldBuilder_PlayerEdited)

function WorldBuilder_PlayerRemoved(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PlayerRemoved", nil, ...)
end

LuaEvents.WorldBuilder_PlayerRemoved.Add(WorldBuilder_PlayerRemoved)

function WorldBuilder_PlayerTechEdited(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PlayerTechEdited", nil, ...)
end

LuaEvents.WorldBuilder_PlayerTechEdited.Add(WorldBuilder_PlayerTechEdited)

function WorldBuilder_SetPlacementStatus(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_SetPlacementStatus", nil, ...)
end

LuaEvents.WorldBuilder_SetPlacementStatus.Add(WorldBuilder_SetPlacementStatus)

function WorldBuilder_ShowMapEditor(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_ShowMapEditor", nil, ...)
end

LuaEvents.WorldBuilder_ShowMapEditor.Add(WorldBuilder_ShowMapEditor)

function WorldBuilder_ShowPlayerEditor(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_ShowPlayerEditor", nil, ...)
end

LuaEvents.WorldBuilder_ShowPlayerEditor.Add(WorldBuilder_ShowPlayerEditor)

function WorldBuilder_StartPositionChanged(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_StartPositionChanged", nil, ...)
end

LuaEvents.WorldBuilder_StartPositionChanged.Add(WorldBuilder_StartPositionChanged)

function WorldCongressBetweenTurns_ResumeCongress(...)
    PrintEventWithArguments("LuaEvents.WorldCongressBetweenTurns_ResumeCongress", nil, ...)
end

LuaEvents.WorldCongressBetweenTurns_ResumeCongress.Add(WorldCongressBetweenTurns_ResumeCongress)

function WorldCongressIntro_ShowWorldCongress(...)
    PrintEventWithArguments("LuaEvents.WorldCongressIntro_ShowWorldCongress", nil, ...)
end

LuaEvents.WorldCongressIntro_ShowWorldCongress.Add(WorldCongressIntro_ShowWorldCongress)

function WorldCongressPopup_DismissSpecialSessionNotification(...)
    PrintEventWithArguments("LuaEvents.WorldCongressPopup_DismissSpecialSessionNotification", nil, ...)
end

LuaEvents.WorldCongressPopup_DismissSpecialSessionNotification.Add(WorldCongressPopup_DismissSpecialSessionNotification)

function WorldCongressPopup_HideWorldCongressBetweenTurns(...)
    PrintEventWithArguments("LuaEvents.WorldCongressPopup_HideWorldCongressBetweenTurns", nil, ...)
end

LuaEvents.WorldCongressPopup_HideWorldCongressBetweenTurns.Add(WorldCongressPopup_HideWorldCongressBetweenTurns)

function WorldCongressPopup_OnSpecialSessionNotificationAdded(...)
    PrintEventWithArguments("LuaEvents.WorldCongressPopup_OnSpecialSessionNotificationAdded", nil, ...)
end

LuaEvents.WorldCongressPopup_OnSpecialSessionNotificationAdded.Add(WorldCongressPopup_OnSpecialSessionNotificationAdded)

function WorldCongressPopup_OnSpecialSessionNotificationDismissed(...)
    PrintEventWithArguments("LuaEvents.WorldCongressPopup_OnSpecialSessionNotificationDismissed", nil, ...)
end

LuaEvents.WorldCongressPopup_OnSpecialSessionNotificationDismissed.Add(WorldCongressPopup_OnSpecialSessionNotificationDismissed)

function WorldCongressPopup_ShowWorldCongressBetweenTurns(...)
    PrintEventWithArguments("LuaEvents.WorldCongressPopup_ShowWorldCongressBetweenTurns", nil, ...)
end

LuaEvents.WorldCongressPopup_ShowWorldCongressBetweenTurns.Add(WorldCongressPopup_ShowWorldCongressBetweenTurns)

function WorldCongress_OpenDiplomacyActionView(...)
    PrintEventWithArguments("LuaEvents.WorldCongress_OpenDiplomacyActionView", nil, ...)
end

LuaEvents.WorldCongress_OpenDiplomacyActionView.Add(WorldCongress_OpenDiplomacyActionView)

function WorldCongress_OpenDiplomacyActionViewLite(...)
    PrintEventWithArguments("LuaEvents.WorldCongress_OpenDiplomacyActionViewLite", nil, ...)
end

LuaEvents.WorldCongress_OpenDiplomacyActionViewLite.Add(WorldCongress_OpenDiplomacyActionViewLite)

function WorldCongress_ShowEmergency(...)
    PrintEventWithArguments("LuaEvents.WorldCongress_ShowEmergency", nil, ...)
end

LuaEvents.WorldCongress_ShowEmergency.Add(WorldCongress_ShowEmergency)

function WorldCrisisTracker_EmergencyClicked(...)
    PrintEventWithArguments("LuaEvents.WorldCrisisTracker_EmergencyClicked", nil, ...)
end

LuaEvents.WorldCrisisTracker_EmergencyClicked.Add(WorldCrisisTracker_EmergencyClicked)

function WorldInput_ConfirmWarDialog(...)
    PrintEventWithArguments("LuaEvents.WorldInput_ConfirmWarDialog", nil, ...)
end

LuaEvents.WorldInput_ConfirmWarDialog.Add(WorldInput_ConfirmWarDialog)

function WorldInput_DragMapBegin(...)
    PrintEventWithArguments("LuaEvents.WorldInput_DragMapBegin", nil, ...)
end

LuaEvents.WorldInput_DragMapBegin.Add(WorldInput_DragMapBegin)

function WorldInput_DragMapEnd(...)
    PrintEventWithArguments("LuaEvents.WorldInput_DragMapEnd", nil, ...)
end

LuaEvents.WorldInput_DragMapEnd.Add(WorldInput_DragMapEnd)

function WorldInput_MakeTradeRouteDestination(...)
    PrintEventWithArguments("LuaEvents.WorldInput_MakeTradeRouteDestination", nil, ...)
end

LuaEvents.WorldInput_MakeTradeRouteDestination.Add(WorldInput_MakeTradeRouteDestination)

function WorldInput_TouchPlotTooltipHide(...)
    PrintEventWithArguments("LuaEvents.WorldInput_TouchPlotTooltipHide", nil, ...)
end

LuaEvents.WorldInput_TouchPlotTooltipHide.Add(WorldInput_TouchPlotTooltipHide)

function WorldInput_TouchPlotTooltipShow(...)
    PrintEventWithArguments("LuaEvents.WorldInput_TouchPlotTooltipShow", nil, ...)
end

LuaEvents.WorldInput_TouchPlotTooltipShow.Add(WorldInput_TouchPlotTooltipShow)

function WorldInput_WBMouseOverPlot(...)
    PrintEventWithArguments("LuaEvents.WorldInput_WBMouseOverPlot", nil, ...)
end

LuaEvents.WorldInput_WBMouseOverPlot.Add(WorldInput_WBMouseOverPlot)

function WorldInput_WBSelectPlot(...)
    PrintEventWithArguments("LuaEvents.WorldInput_WBSelectPlot", nil, ...)
end

LuaEvents.WorldInput_WBSelectPlot.Add(WorldInput_WBSelectPlot)

function WorldRankings_Close(...)
    PrintEventWithArguments("LuaEvents.WorldRankings_Close", nil, ...)
end

LuaEvents.WorldRankings_Close.Add(WorldRankings_Close)

function WorldRankings_CloseCityStates(...)
    PrintEventWithArguments("LuaEvents.WorldRankings_CloseCityStates", nil, ...)
end

LuaEvents.WorldRankings_CloseCityStates.Add(WorldRankings_CloseCityStates)

function WorldTracker_ChatContainerSizeChanged(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_ChatContainerSizeChanged", nil, ...)
end

LuaEvents.WorldTracker_ChatContainerSizeChanged.Add(WorldTracker_ChatContainerSizeChanged)

function WorldTracker_OnChatShown(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_OnChatShown", nil, ...)
end

LuaEvents.WorldTracker_OnChatShown.Add(WorldTracker_OnChatShown)

function WorldTracker_OnSetMinimapCollapsed(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_OnSetMinimapCollapsed", nil, ...)
end

LuaEvents.WorldTracker_OnSetMinimapCollapsed.Add(WorldTracker_OnSetMinimapCollapsed)

function WorldTracker_OpenChooseCivic(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_OpenChooseCivic", nil, ...)
end

LuaEvents.WorldTracker_OpenChooseCivic.Add(WorldTracker_OpenChooseCivic)

function WorldTracker_OpenChooseResearch(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_OpenChooseResearch", nil, ...)
end

LuaEvents.WorldTracker_OpenChooseResearch.Add(WorldTracker_OpenChooseResearch)

function WorldTracker_SetEmergencies(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_SetEmergencies", nil, ...)
end

LuaEvents.WorldTracker_SetEmergencies.Add(WorldTracker_SetEmergencies)

function WorldTracker_ToggleCivicPanel(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_ToggleCivicPanel", nil, ...)
end

LuaEvents.WorldTracker_ToggleCivicPanel.Add(WorldTracker_ToggleCivicPanel)

function WorldTracker_ToggleResearchPanel(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_ToggleResearchPanel", nil, ...)
end

LuaEvents.WorldTracker_ToggleResearchPanel.Add(WorldTracker_ToggleResearchPanel)

print("=== Event Testing (Gameplay) Loaded ===")
