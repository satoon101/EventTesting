print("=== Event Testing (UI) Loading ===")

local function PrintEventWithArguments(event, ...)
    local totalArgs = select("#", ...) -- This captures the real count, even with nils

    local arg_string = ""
    if totalArgs == 0 then
        arg_string = "None given"
    else
        for i = 1, totalArgs do
            -- Use tostring() so nil values print as "nil" instead of breaking the string
            if i > 1 then
                arg_string = arg_string .. ", "
            end
            local arg_name = "Arg" .. tostring(i)
            arg_string = arg_string .. arg_name .. ": " .. tostring(select(i, ...))
        end
    end
    local print_str = "[" .. os.date("%H:%M:%S") .. "] " .. event
    print_str = print_str .. ": Turn: " .. Game.GetCurrentGameTurn()
    print_str = print_str .. ", Arguments: " .. arg_string
    print(print_str)
end

function ARXOrientationChanged(...)
    PrintEventWithArguments("Events.ARXOrientationChanged", ...)
end

Events.ARXOrientationChanged.Add(ARXOrientationChanged)

function ARXTap(...)
    PrintEventWithArguments("Events.ARXTap", ...)
end

Events.ARXTap.Add(ARXTap)

function AllianceEnded(...)
    PrintEventWithArguments("Events.AllianceEnded", ...)
end

Events.AllianceEnded.Add(AllianceEnded)

function AnarchyBegins(...)
    PrintEventWithArguments("Events.AnarchyBegins", ...)
end

Events.AnarchyBegins.Add(AnarchyBegins)

function AnarchyEnds(...)
    PrintEventWithArguments("Events.AnarchyEnds", ...)
end

Events.AnarchyEnds.Add(AnarchyEnds)

function BarbarianClanConversionEnabled(...)
    PrintEventWithArguments("Events.BarbarianClanConversionEnabled", ...)
end

Events.BarbarianClanConversionEnabled.Add(BarbarianClanConversionEnabled)

function BeforeMultiplayerInviteProcessing(...)
    PrintEventWithArguments("Events.BeforeMultiplayerInviteProcessing", ...)
end

Events.BeforeMultiplayerInviteProcessing.Add(BeforeMultiplayerInviteProcessing)

function BenchmarkEnd(...)
    PrintEventWithArguments("Events.BenchmarkEnd", ...)
end

Events.BenchmarkEnd.Add(BenchmarkEnd)

function BenchmarkStart(...)
    PrintEventWithArguments("Events.BenchmarkStart", ...)
end

Events.BenchmarkStart.Add(BenchmarkStart)

function BenchmarkToggleLookAt(...)
    PrintEventWithArguments("Events.BenchmarkToggleLookAt", ...)
end

Events.BenchmarkToggleLookAt.Add(BenchmarkToggleLookAt)

function CameraAnimationNotFound(...)
    PrintEventWithArguments("Events.CameraAnimationNotFound", ...)
end

Events.CameraAnimationNotFound.Add(CameraAnimationNotFound)

function CityLiberated(...)
    PrintEventWithArguments("Events.CityLiberated", ...)
end

Events.CityLiberated.Add(CityLiberated)

function CityOccupationChanged(...)
    PrintEventWithArguments("Events.CityOccupationChanged", ...)
end

Events.CityOccupationChanged.Add(CityOccupationChanged)

function CloudGameKilled(...)
    PrintEventWithArguments("Events.CloudGameKilled", ...)
end

Events.CloudGameKilled.Add(CloudGameKilled)

function CloudGameQuit(...)
    PrintEventWithArguments("Events.CloudGameQuit", ...)
end

Events.CloudGameQuit.Add(CloudGameQuit)

function CloudTurnCheckComplete(...)
    PrintEventWithArguments("Events.CloudTurnCheckComplete", ...)
end

Events.CloudTurnCheckComplete.Add(CloudTurnCheckComplete)

function CloudUnseenCompleteCheckComplete(...)
    PrintEventWithArguments("Events.CloudUnseenCompleteCheckComplete", ...)
end

Events.CloudUnseenCompleteCheckComplete.Add(CloudUnseenCompleteCheckComplete)

function CorporationAdded(...)
    PrintEventWithArguments("Events.CorporationAdded", ...)
end

Events.CorporationAdded.Add(CorporationAdded)

function CorporationNameChanged(...)
    PrintEventWithArguments("Events.CorporationNameChanged", ...)
end

Events.CorporationNameChanged.Add(CorporationNameChanged)

function CrossPlayDisplayMessage(...)
    PrintEventWithArguments("Events.CrossPlayDisplayMessage", ...)
end

Events.CrossPlayDisplayMessage.Add(CrossPlayDisplayMessage)

function CrossPlayLoginStateUpdated(...)
    PrintEventWithArguments("Events.CrossPlayLoginStateUpdated", ...)
end

Events.CrossPlayLoginStateUpdated.Add(CrossPlayLoginStateUpdated)

function CrossPlayServersConnected(...)
    PrintEventWithArguments("Events.CrossPlayServersConnected", ...)
end

Events.CrossPlayServersConnected.Add(CrossPlayServersConnected)

function CrossPlayServersDisconnected(...)
    PrintEventWithArguments("Events.CrossPlayServersDisconnected", ...)
end

Events.CrossPlayServersDisconnected.Add(CrossPlayServersDisconnected)

function DiplomacyIncomingDeal(...)
    PrintEventWithArguments("Events.DiplomacyIncomingDeal", ...)
end

Events.DiplomacyIncomingDeal.Add(DiplomacyIncomingDeal)

function DiplomacyRefusePeace(...)
    PrintEventWithArguments("Events.DiplomacyRefusePeace", ...)
end

Events.DiplomacyRefusePeace.Add(DiplomacyRefusePeace)

function EOSInviteReceived(...)
    PrintEventWithArguments("Events.EOSInviteReceived", ...)
end

Events.EOSInviteReceived.Add(EOSInviteReceived)

function EmergencyCompleted(...)
    PrintEventWithArguments("Events.EmergencyCompleted", ...)
end

Events.EmergencyCompleted.Add(EmergencyCompleted)

function EmergencyRejected(...)
    PrintEventWithArguments("Events.EmergencyRejected", ...)
end

Events.EmergencyRejected.Add(EmergencyRejected)

function EventPopupRequest(...)
    PrintEventWithArguments("Events.EventPopupRequest", ...)
end

Events.EventPopupRequest.Add(EventPopupRequest)

function EventPopupResponse(...)
    PrintEventWithArguments("Events.EventPopupResponse", ...)
end

Events.EventPopupResponse.Add(EventPopupResponse)

function FiraxisLiveActivate(...)
    PrintEventWithArguments("Events.FiraxisLiveActivate", ...)
end

Events.FiraxisLiveActivate.Add(FiraxisLiveActivate)

function FrontEndPopup(...)
    PrintEventWithArguments("Events.FrontEndPopup", ...)
end

Events.FrontEndPopup.Add(FrontEndPopup)

function GameConfigChanged(...)
    PrintEventWithArguments("Events.GameConfigChanged", ...)
end

Events.GameConfigChanged.Add(GameConfigChanged)

function GameCoreEventPublishComplete(...)
    PrintEventWithArguments("Events.GameCoreEventPublishComplete", ...)
end

-- Spammy
--Events.GameCoreEventPublishComplete.Add(GameCoreEventPublishComplete)

function GamePauseStateChanged(...)
    PrintEventWithArguments("Events.GamePauseStateChanged", ...)
end

Events.GamePauseStateChanged.Add(GamePauseStateChanged)

function GamepadActiveChanged(...)
    PrintEventWithArguments("Events.GamepadActiveChanged", ...)
end

Events.GamepadActiveChanged.Add(GamepadActiveChanged)

function GreatWorkMoved(...)
    PrintEventWithArguments("Events.GreatWorkMoved", ...)
end

Events.GreatWorkMoved.Add(GreatWorkMoved)

function HideLeaderScreen(...)
    PrintEventWithArguments("Events.HideLeaderScreen", ...)
end

Events.HideLeaderScreen.Add(HideLeaderScreen)

function HostPlayTogetherGame(...)
    PrintEventWithArguments("Events.HostPlayTogetherGame", ...)
end

Events.HostPlayTogetherGame.Add(HostPlayTogetherGame)

function InputGestureRecorded(...)
    PrintEventWithArguments("Events.InputGestureRecorded", ...)
end

Events.InputGestureRecorded.Add(InputGestureRecorded)

function KickVoteComplete(...)
    PrintEventWithArguments("Events.KickVoteComplete", ...)
end

Events.KickVoteComplete.Add(KickVoteComplete)

function KickVoteStarted(...)
    PrintEventWithArguments("Events.KickVoteStarted", ...)
end

Events.KickVoteStarted.Add(KickVoteStarted)

function LeaderPopup(...)
    PrintEventWithArguments("Events.LeaderPopup", ...)
end

--Events.LeaderPopup.Add(LeaderPopup)

function LeaderScreenFinishedLoading(...)
    PrintEventWithArguments("Events.LeaderScreenFinishedLoading", ...)
end

Events.LeaderScreenFinishedLoading.Add(LeaderScreenFinishedLoading)

function LeaveGameComplete(...)
    PrintEventWithArguments("Events.LeaveGameComplete", ...)
end

Events.LeaveGameComplete.Add(LeaveGameComplete)

function LoadScreenClose(...)
    PrintEventWithArguments("Events.LoadScreenClose", ...)
end

Events.LoadScreenClose.Add(LoadScreenClose)

function LoadScreenContentReady(...)
    PrintEventWithArguments("Events.LoadScreenContentReady", ...)
end

Events.LoadScreenContentReady.Add(LoadScreenContentReady)

function LocalPlayerChanged(...)
    PrintEventWithArguments("Events.LocalPlayerChanged", ...)
end

Events.LocalPlayerChanged.Add(LocalPlayerChanged)

function LocalPlayerTurnUnready(...)
    PrintEventWithArguments("Events.LocalPlayerTurnUnready", ...)
end

Events.LocalPlayerTurnUnready.Add(LocalPlayerTurnUnready)

function MapMaxMajorPlayersChanged(...)
    PrintEventWithArguments("Events.MapMaxMajorPlayersChanged", ...)
end

Events.MapMaxMajorPlayersChanged.Add(MapMaxMajorPlayersChanged)

function MapMinMajorPlayersChanged(...)
    PrintEventWithArguments("Events.MapMinMajorPlayersChanged", ...)
end

Events.MapMinMajorPlayersChanged.Add(MapMinMajorPlayersChanged)

function MarketingPushDataUpdated(...)
    PrintEventWithArguments("Events.MarketingPushDataUpdated", ...)
end

Events.MarketingPushDataUpdated.Add(MarketingPushDataUpdated)

function MatchEndTurnComplete(...)
    PrintEventWithArguments("Events.MatchEndTurnComplete", ...)
end

Events.MatchEndTurnComplete.Add(MatchEndTurnComplete)

function ModStatusUpdated(...)
    PrintEventWithArguments("Events.ModStatusUpdated", ...)
end

Events.ModStatusUpdated.Add(ModStatusUpdated)

function MultiplayerChat(...)
    PrintEventWithArguments("Events.MultiplayerChat", ...)
end

Events.MultiplayerChat.Add(MultiplayerChat)

function MultiplayerConnectionFailed(...)
    PrintEventWithArguments("Events.MultiplayerConnectionFailed", ...)
end

--Events.MultiplayerConnectionFailed.Add(MultiplayerConnectionFailed)

function MultiplayerGameAbandoned(...)
    PrintEventWithArguments("Events.MultiplayerGameAbandoned", ...)
end

Events.MultiplayerGameAbandoned.Add(MultiplayerGameAbandoned)

function MultiplayerGameLastPlayer(...)
    PrintEventWithArguments("Events.MultiplayerGameLastPlayer", ...)
end

Events.MultiplayerGameLastPlayer.Add(MultiplayerGameLastPlayer)

function MultiplayerGameLaunchFailed(...)
    PrintEventWithArguments("Events.MultiplayerGameLaunchFailed", ...)
end

Events.MultiplayerGameLaunchFailed.Add(MultiplayerGameLaunchFailed)

function MultiplayerGameLaunched(...)
    PrintEventWithArguments("Events.MultiplayerGameLaunched", ...)
end

Events.MultiplayerGameLaunched.Add(MultiplayerGameLaunched)

function MultiplayerGameListClear(...)
    PrintEventWithArguments("Events.MultiplayerGameListClear", ...)
end

Events.MultiplayerGameListClear.Add(MultiplayerGameListClear)

function MultiplayerGameListComplete(...)
    PrintEventWithArguments("Events.MultiplayerGameListComplete", ...)
end

Events.MultiplayerGameListComplete.Add(MultiplayerGameListComplete)

function MultiplayerGameListUpdated(...)
    PrintEventWithArguments("Events.MultiplayerGameListUpdated", ...)
end

Events.MultiplayerGameListUpdated.Add(MultiplayerGameListUpdated)

function MultiplayerHostMigrated(...)
    PrintEventWithArguments("Events.MultiplayerHostMigrated", ...)
end

Events.MultiplayerHostMigrated.Add(MultiplayerHostMigrated)

function MultiplayerJoinGameComplete(...)
    PrintEventWithArguments("Events.MultiplayerJoinGameComplete", ...)
end

Events.MultiplayerJoinGameComplete.Add(MultiplayerJoinGameComplete)

function MultiplayerJoinRoomAttempt(...)
    PrintEventWithArguments("Events.MultiplayerJoinRoomAttempt", ...)
end

Events.MultiplayerJoinRoomAttempt.Add(MultiplayerJoinRoomAttempt)

function MultiplayerJoinRoomComplete(...)
    PrintEventWithArguments("Events.MultiplayerJoinRoomComplete", ...)
end

Events.MultiplayerJoinRoomComplete.Add(MultiplayerJoinRoomComplete)

function MultiplayerJoinRoomFailed(...)
    PrintEventWithArguments("Events.MultiplayerJoinRoomFailed", ...)
end

Events.MultiplayerJoinRoomFailed.Add(MultiplayerJoinRoomFailed)

function MultiplayerMatchHostMigrated(...)
    PrintEventWithArguments("Events.MultiplayerMatchHostMigrated", ...)
end

Events.MultiplayerMatchHostMigrated.Add(MultiplayerMatchHostMigrated)

function MultiplayerMatchmakingFailed(...)
    PrintEventWithArguments("Events.MultiplayerMatchmakingFailed", ...)
end

Events.MultiplayerMatchmakingFailed.Add(MultiplayerMatchmakingFailed)

function MultiplayerNetRegistered(...)
    PrintEventWithArguments("Events.MultiplayerNetRegistered", ...)
end

--Events.MultiplayerNetRegistered.Add(MultiplayerNetRegistered)

function MultiplayerPingTimesChanged(...)
    PrintEventWithArguments("Events.MultiplayerPingTimesChanged", ...)
end

Events.MultiplayerPingTimesChanged.Add(MultiplayerPingTimesChanged)

function MultiplayerPostPlayerDisconnected(...)
    PrintEventWithArguments("Events.MultiplayerPostPlayerDisconnected", ...)
end

Events.MultiplayerPostPlayerDisconnected.Add(MultiplayerPostPlayerDisconnected)

function MultiplayerPrePlayerDisconnected(...)
    PrintEventWithArguments("Events.MultiplayerPrePlayerDisconnected", ...)
end

Events.MultiplayerPrePlayerDisconnected.Add(MultiplayerPrePlayerDisconnected)

function MultiplayerSnapshotRequested(...)
    PrintEventWithArguments("Events.MultiplayerSnapshotRequested", ...)
end

Events.MultiplayerSnapshotRequested.Add(MultiplayerSnapshotRequested)

function My2KActivate(...)
    PrintEventWithArguments("Events.My2KActivate", ...)
end

Events.My2KActivate.Add(My2KActivate)

function My2KLinkAccountResult(...)
    PrintEventWithArguments("Events.My2KLinkAccountResult", ...)
end

Events.My2KLinkAccountResult.Add(My2KLinkAccountResult)

function NationalParkAdded(...)
    PrintEventWithArguments("Events.NationalParkAdded", ...)
end

Events.NationalParkAdded.Add(NationalParkAdded)

function NationalParkRemoved(...)
    PrintEventWithArguments("Events.NationalParkRemoved", ...)
end

Events.NationalParkRemoved.Add(NationalParkRemoved)

function OptionChangeRequiresAppRestart(...)
    PrintEventWithArguments("Events.OptionChangeRequiresAppRestart", ...)
end

Events.OptionChangeRequiresAppRestart.Add(OptionChangeRequiresAppRestart)

function OptionChangeRequiresGameRestart(...)
    PrintEventWithArguments("Events.OptionChangeRequiresGameRestart", ...)
end

Events.OptionChangeRequiresGameRestart.Add(OptionChangeRequiresGameRestart)

function OptionChangeRequiresResolutionAck(...)
    PrintEventWithArguments("Events.OptionChangeRequiresResolutionAck", ...)
end

Events.OptionChangeRequiresResolutionAck.Add(OptionChangeRequiresResolutionAck)

function OverlaySystemInitialized(...)
    PrintEventWithArguments("Events.OverlaySystemInitialized", ...)
end

Events.OverlaySystemInitialized.Add(OverlaySystemInitialized)

function PhaseEnd(...)
    PrintEventWithArguments("Events.PhaseEnd", ...)
end

Events.PhaseEnd.Add(PhaseEnd)

function PlayerDestroyed(...)
    PrintEventWithArguments("Events.PlayerDestroyed", ...)
end

Events.PlayerDestroyed.Add(PlayerDestroyed)

function PlayerRestored(...)
    PrintEventWithArguments("Events.PlayerRestored", ...)
end

Events.PlayerRestored.Add(PlayerRestored)

-- TODO: why is this event commented out?
function PlayerVersionMismatchEvent(...)
    PrintEventWithArguments("Events.PlayerVersionMismatchEvent", ...)
end

--Events.PlayerVersionMismatchEvent.Add(PlayerVersionMismatchEvent)

function PlotPropertyChanged(...)
    PrintEventWithArguments("Events.PlotPropertyChanged", ...)
end

Events.PlotPropertyChanged.Add(PlotPropertyChanged)

function PostTourismBomb(...)
    PrintEventWithArguments("Events.PostTourismBomb", ...)
end

Events.PostTourismBomb.Add(PostTourismBomb)

function ResearchYieldChanged(...)
    PrintEventWithArguments("Events.ResearchYieldChanged", ...)
end

Events.ResearchYieldChanged.Add(ResearchYieldChanged)

function SpyAdded(...)
    PrintEventWithArguments("Events.SpyAdded", ...)
end

Events.SpyAdded.Add(SpyAdded)

function SpyMissionCompleted(...)
    PrintEventWithArguments("Events.SpyMissionCompleted", ...)
end

Events.SpyMissionCompleted.Add(SpyMissionCompleted)

function SpyMissionUpdated(...)
    PrintEventWithArguments("Events.SpyMissionUpdated", ...)
end

Events.SpyMissionUpdated.Add(SpyMissionUpdated)

function SpyRemoved(...)
    PrintEventWithArguments("Events.SpyRemoved", ...)
end

Events.SpyRemoved.Add(SpyRemoved)

function SteamFriendsPresenceUpdated(...)
    PrintEventWithArguments("Events.SteamFriendsPresenceUpdated", ...)
end

Events.SteamFriendsPresenceUpdated.Add(SteamFriendsPresenceUpdated)

function SteamFriendsStatusUpdated(...)
    PrintEventWithArguments("Events.SteamFriendsStatusUpdated", ...)
end

Events.SteamFriendsStatusUpdated.Add(SteamFriendsStatusUpdated)

function SteamServersConnected(...)
    PrintEventWithArguments("Events.SteamServersConnected", ...)
end

Events.SteamServersConnected.Add(SteamServersConnected)

function SteamServersDisconnected(...)
    PrintEventWithArguments("Events.SteamServersDisconnected", ...)
end

Events.SteamServersDisconnected.Add(SteamServersDisconnected)

function SystemUpdateUI(...)
    PrintEventWithArguments("Events.SystemUpdateUI", ...)
end

Events.SystemUpdateUI.Add(SystemUpdateUI)

function TakeUserToDLCScreen(...)
    PrintEventWithArguments("Events.TakeUserToDLCScreen", ...)
end

Events.TakeUserToDLCScreen.Add(TakeUserToDLCScreen)

function TeamVictory(...)
    PrintEventWithArguments("Events.TeamVictory", ...)
end

Events.TeamVictory.Add(TeamVictory)

function TerrainTypeChanged(...)
    PrintEventWithArguments("Events.TerrainTypeChanged", ...)
end

Events.TerrainTypeChanged.Add(TerrainTypeChanged)

function UnitArtifactChanged(...)
    PrintEventWithArguments("Events.UnitArtifactChanged", ...)
end

Events.UnitArtifactChanged.Add(UnitArtifactChanged)

function UpdateGraphicsOptions(...)
    PrintEventWithArguments("Events.UpdateGraphicsOptions", ...)
end

Events.UpdateGraphicsOptions.Add(UpdateGraphicsOptions)

function UploadCloudEndTurnComplete(...)
    PrintEventWithArguments("Events.UploadCloudEndTurnComplete", ...)
end

Events.UploadCloudEndTurnComplete.Add(UploadCloudEndTurnComplete)

function UploadCloudEndTurnStart(...)
    PrintEventWithArguments("Events.UploadCloudEndTurnStart", ...)
end

Events.UploadCloudEndTurnStart.Add(UploadCloudEndTurnStart)

function UploadCloudPlayerConfigComplete(...)
    PrintEventWithArguments("Events.UploadCloudPlayerConfigComplete", ...)
end

Events.UploadCloudPlayerConfigComplete.Add(UploadCloudPlayerConfigComplete)

function UserConfirmedClose(...)
    PrintEventWithArguments("Events.UserConfirmedClose", ...)
end

Events.UserConfirmedClose.Add(UserConfirmedClose)

function UserOptionChanged(...)
    PrintEventWithArguments("Events.UserOptionChanged", ...)
end

Events.UserOptionChanged.Add(UserOptionChanged)

function UserOptionsActivated(...)
    PrintEventWithArguments("Events.UserOptionsActivated", ...)
end

Events.UserOptionsActivated.Add(UserOptionsActivated)

function UserRequestClose(...)
    PrintEventWithArguments("Events.UserRequestClose", ...)
end

Events.UserRequestClose.Add(UserRequestClose)

function UserSetupWarning(...)
    PrintEventWithArguments("Events.UserSetupWarning", ...)
end

Events.UserSetupWarning.Add(UserSetupWarning)

function VisualStateRestored(...)
    PrintEventWithArguments("Events.VisualStateRestored", ...)
end

Events.VisualStateRestored.Add(VisualStateRestored)

function WMDCountChanged(...)
    PrintEventWithArguments("Events.WMDCountChanged", ...)
end

Events.WMDCountChanged.Add(WMDCountChanged)

function WMDDetonated(...)
    PrintEventWithArguments("Events.WMDDetonated", ...)
end

Events.WMDDetonated.Add(WMDDetonated)

function WorldBuilderSignal(...)
    PrintEventWithArguments("Events.WorldBuilderSignal", ...)
end

Events.WorldBuilderSignal.Add(WorldBuilderSignal)

function WorldCongressFinished(...)
    PrintEventWithArguments("Events.WorldCongressFinished", ...)
end

Events.WorldCongressFinished.Add(WorldCongressFinished)

function WorldCongressRibbonUpdate(...)
    PrintEventWithArguments("Events.WorldCongressRibbonUpdate", ...)
end

Events.WorldCongressRibbonUpdate.Add(WorldCongressRibbonUpdate)

function WorldCongressSpecialSessionBeingCalled(...)
    PrintEventWithArguments("Events.WorldCongressSpecialSessionBeingCalled", ...)
end

Events.WorldCongressSpecialSessionBeingCalled.Add(WorldCongressSpecialSessionBeingCalled)

function WorldCongressStage2(...)
    PrintEventWithArguments("Events.WorldCongressStage2", ...)
end

Events.WorldCongressStage2.Add(WorldCongressStage2)

function WorldRenderViewChanged(...)
    PrintEventWithArguments("Events.WorldRenderViewChanged", ...)
end

Events.WorldRenderViewChanged.Add(WorldRenderViewChanged)

function ActionPanel_EndObserverMode(...)
    PrintEventWithArguments("LuaEvents.ActionPanel_EndObserverMode", ...)
end

LuaEvents.ActionPanel_EndObserverMode.Add(ActionPanel_EndObserverMode)

function ActionPanel_ObserverModeTurnBegin(...)
    PrintEventWithArguments("LuaEvents.ActionPanel_ObserverModeTurnBegin", ...)
end

LuaEvents.ActionPanel_ObserverModeTurnBegin.Add(ActionPanel_ObserverModeTurnBegin)

function ActionPanel_OpenChooseCivic(...)
    PrintEventWithArguments("LuaEvents.ActionPanel_OpenChooseCivic", ...)
end

LuaEvents.ActionPanel_OpenChooseCivic.Add(ActionPanel_OpenChooseCivic)

function ActionPanel_OpenChooseResearch(...)
    PrintEventWithArguments("LuaEvents.ActionPanel_OpenChooseResearch", ...)
end

LuaEvents.ActionPanel_OpenChooseResearch.Add(ActionPanel_OpenChooseResearch)

function AdvisorPopup_ClearActive(...)
    PrintEventWithArguments("LuaEvents.AdvisorPopup_ClearActive", ...)
end

LuaEvents.AdvisorPopup_ClearActive.Add(AdvisorPopup_ClearActive)

function AdvisorPopup_ShowDetails(...)
    PrintEventWithArguments("LuaEvents.AdvisorPopup_ShowDetails", ...)
end

LuaEvents.AdvisorPopup_ShowDetails.Add(AdvisorPopup_ShowDetails)

function Advisor_GovernmentOpenPolicies(...)
    PrintEventWithArguments("LuaEvents.Advisor_GovernmentOpenPolicies", ...)
end

LuaEvents.Advisor_GovernmentOpenPolicies.Add(Advisor_GovernmentOpenPolicies)

function Advisor_ToggleTimeline(...)
    PrintEventWithArguments("LuaEvents.Advisor_ToggleTimeline", ...)
end

LuaEvents.Advisor_ToggleTimeline.Add(Advisor_ToggleTimeline)

function AutoPlayEnd(...)
    PrintEventWithArguments("LuaEvents.AutoPlayEnd", ...)
end

LuaEvents.AutoPlayEnd.Add(AutoPlayEnd)

function AutoPlayStart(...)
    PrintEventWithArguments("LuaEvents.AutoPlayStart", ...)
end

LuaEvents.AutoPlayStart.Add(AutoPlayStart)

function AutoProfilerBenchmarkFinished(...)
    PrintEventWithArguments("LuaEvents.AutoProfilerBenchmarkFinished", ...)
end

LuaEvents.AutoProfilerBenchmarkFinished.Add(AutoProfilerBenchmarkFinished)

function AutomationAppUpdateComplete(...)
    PrintEventWithArguments("LuaEvents.AutomationAppUpdateComplete", ...)
end

LuaEvents.AutomationAppUpdateComplete.Add(AutomationAppUpdateComplete)

function AutomationComplete(...)
    PrintEventWithArguments("LuaEvents.AutomationComplete", ...)
end

LuaEvents.AutomationComplete.Add(AutomationComplete)

function AutomationGameEnded(...)
    PrintEventWithArguments("LuaEvents.AutomationGameEnded", ...)
end

LuaEvents.AutomationGameEnded.Add(AutomationGameEnded)

function AutomationGameStarted(...)
    PrintEventWithArguments("LuaEvents.AutomationGameStarted", ...)
end

LuaEvents.AutomationGameStarted.Add(AutomationGameStarted)

function AutomationMainMenuStarted(...)
    PrintEventWithArguments("LuaEvents.AutomationMainMenuStarted", ...)
end

LuaEvents.AutomationMainMenuStarted.Add(AutomationMainMenuStarted)

function AutomationPostGameInitialization(...)
    PrintEventWithArguments("LuaEvents.AutomationPostGameInitialization", ...)
end

LuaEvents.AutomationPostGameInitialization.Add(AutomationPostGameInitialization)

function AutomationRunTest(...)
    PrintEventWithArguments("LuaEvents.AutomationRunTest", ...)
end

LuaEvents.AutomationRunTest.Add(AutomationRunTest)

function AutomationStart(...)
    PrintEventWithArguments("LuaEvents.AutomationStart", ...)
end

LuaEvents.AutomationStart.Add(AutomationStart)

function AutomationStopTest(...)
    PrintEventWithArguments("LuaEvents.AutomationStopTest", ...)
end

LuaEvents.AutomationStopTest.Add(AutomationStopTest)

function AutomationTestComplete(...)
    PrintEventWithArguments("LuaEvents.AutomationTestComplete", ...)
end

LuaEvents.AutomationTestComplete.Add(AutomationTestComplete)

function Automation_AddToNarrationQueue(...)
    PrintEventWithArguments("LuaEvents.Automation_AddToNarrationQueue", ...)
end

LuaEvents.Automation_AddToNarrationQueue.Add(Automation_AddToNarrationQueue)

function ChallengePackageUpdated(...)
    PrintEventWithArguments("LuaEvents.ChallengePackageUpdated", ...)
end

LuaEvents.ChallengePackageUpdated.Add(ChallengePackageUpdated)

function ChangeMPLobbyMode(...)
    PrintEventWithArguments("LuaEvents.ChangeMPLobbyMode", ...)
end

LuaEvents.ChangeMPLobbyMode.Add(ChangeMPLobbyMode)

function ChatPanel_OnChatReceived(...)
    PrintEventWithArguments("LuaEvents.ChatPanel_OnChatReceived", ...)
end

LuaEvents.ChatPanel_OnChatReceived.Add(ChatPanel_OnChatReceived)

function ChatPanel_PlayerTargetChanged(...)
    PrintEventWithArguments("LuaEvents.ChatPanel_PlayerTargetChanged", ...)
end

LuaEvents.ChatPanel_PlayerTargetChanged.Add(ChatPanel_PlayerTargetChanged)

function CityBannerManager_CityPanelOverview(...)
    PrintEventWithArguments("LuaEvents.CityBannerManager_CityPanelOverview", ...)
end

LuaEvents.CityBannerManager_CityPanelOverview.Add(CityBannerManager_CityPanelOverview)

function CityBannerManager_ProductionToggle(...)
    PrintEventWithArguments("LuaEvents.CityBannerManager_ProductionToggle", ...)
end

LuaEvents.CityBannerManager_ProductionToggle.Add(CityBannerManager_ProductionToggle)

function CityBannerManager_ShowEnemyCityOverview(...)
    PrintEventWithArguments("LuaEvents.CityBannerManager_ShowEnemyCityOverview", ...)
end

LuaEvents.CityBannerManager_ShowEnemyCityOverview.Add(CityBannerManager_ShowEnemyCityOverview)

function CityPanelCulture_ToggleLoyalty(...)
    PrintEventWithArguments("LuaEvents.CityPanelCulture_ToggleLoyalty", ...)
end

LuaEvents.CityPanelCulture_ToggleLoyalty.Add(CityPanelCulture_ToggleLoyalty)

function CityPanelOverview_CloseButton(...)
    PrintEventWithArguments("LuaEvents.CityPanelOverview_CloseButton", ...)
end

LuaEvents.CityPanelOverview_CloseButton.Add(CityPanelOverview_CloseButton)

function CityPanelTabRefresh(...)
    PrintEventWithArguments("LuaEvents.CityPanelTabRefresh", ...)
end

LuaEvents.CityPanelTabRefresh.Add(CityPanelTabRefresh)

function CityPanel_ChooseProduction(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ChooseProduction", ...)
end

LuaEvents.CityPanel_ChooseProduction.Add(CityPanel_ChooseProduction)

function CityPanel_ChoosePurchase(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ChoosePurchase", ...)
end

LuaEvents.CityPanel_ChoosePurchase.Add(CityPanel_ChoosePurchase)

function CityPanel_ProductionClose(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ProductionClose", ...)
end

LuaEvents.CityPanel_ProductionClose.Add(CityPanel_ProductionClose)

function CityPanel_ProductionOpen(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ProductionOpen", ...)
end

LuaEvents.CityPanel_ProductionOpen.Add(CityPanel_ProductionOpen)

function CityPanel_ProductionOpenForQueue(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ProductionOpenForQueue", ...)
end

LuaEvents.CityPanel_ProductionOpenForQueue.Add(CityPanel_ProductionOpenForQueue)

function CityPanel_PurchaseFaithOpen(...)
    PrintEventWithArguments("LuaEvents.CityPanel_PurchaseFaithOpen", ...)
end

LuaEvents.CityPanel_PurchaseFaithOpen.Add(CityPanel_PurchaseFaithOpen)

function CityPanel_PurchaseGoldOpen(...)
    PrintEventWithArguments("LuaEvents.CityPanel_PurchaseGoldOpen", ...)
end

LuaEvents.CityPanel_PurchaseGoldOpen.Add(CityPanel_PurchaseGoldOpen)

function CityPanel_PurchasePlot(...)
    PrintEventWithArguments("LuaEvents.CityPanel_PurchasePlot", ...)
end

LuaEvents.CityPanel_PurchasePlot.Add(CityPanel_PurchasePlot)

function CityPanel_ToggleManageCitizens(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleManageCitizens", ...)
end

LuaEvents.CityPanel_ToggleManageCitizens.Add(CityPanel_ToggleManageCitizens)

function CityPanel_ToggleOverviewBuildings(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleOverviewBuildings", ...)
end

LuaEvents.CityPanel_ToggleOverviewBuildings.Add(CityPanel_ToggleOverviewBuildings)

function CityPanel_ToggleOverviewCitizens(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleOverviewCitizens", ...)
end

LuaEvents.CityPanel_ToggleOverviewCitizens.Add(CityPanel_ToggleOverviewCitizens)

function CityPanel_ToggleOverviewLoyalty(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleOverviewLoyalty", ...)
end

LuaEvents.CityPanel_ToggleOverviewLoyalty.Add(CityPanel_ToggleOverviewLoyalty)

function CityPanel_ToggleOverviewPower(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleOverviewPower", ...)
end

LuaEvents.CityPanel_ToggleOverviewPower.Add(CityPanel_ToggleOverviewPower)

function CityPanel_ToggleOverviewReligion(...)
    PrintEventWithArguments("LuaEvents.CityPanel_ToggleOverviewReligion", ...)
end

LuaEvents.CityPanel_ToggleOverviewReligion.Add(CityPanel_ToggleOverviewReligion)

function CityStatePicker_Initialize(...)
    PrintEventWithArguments("LuaEvents.CityStatePicker_Initialize", ...)
end

LuaEvents.CityStatePicker_Initialize.Add(CityStatePicker_Initialize)

function CityStatePicker_SetParameterValue(...)
    PrintEventWithArguments("LuaEvents.CityStatePicker_SetParameterValue", ...)
end

LuaEvents.CityStatePicker_SetParameterValue.Add(CityStatePicker_SetParameterValue)

function CityStatePicker_SetParameterValues(...)
    PrintEventWithArguments("LuaEvents.CityStatePicker_SetParameterValues", ...)
end

LuaEvents.CityStatePicker_SetParameterValues.Add(CityStatePicker_SetParameterValues)

function CityStates_ConfirmWarDialog(...)
    PrintEventWithArguments("LuaEvents.CityStates_ConfirmWarDialog", ...)
end

LuaEvents.CityStates_ConfirmWarDialog.Add(CityStates_ConfirmWarDialog)

function CivRoyaleIntro_StartMatchMaking(...)
    PrintEventWithArguments("LuaEvents.CivRoyaleIntro_StartMatchMaking", ...)
end

LuaEvents.CivRoyaleIntro_StartMatchMaking.Add(CivRoyaleIntro_StartMatchMaking)

function CivicBoostUnlockedPopup_RefreshCivicBoostList(...)
    PrintEventWithArguments("LuaEvents.CivicBoostUnlockedPopup_RefreshCivicBoostList", ...)
end

LuaEvents.CivicBoostUnlockedPopup_RefreshCivicBoostList.Add(CivicBoostUnlockedPopup_RefreshCivicBoostList)

function CivicChooser_ForceHideWorldTracker(...)
    PrintEventWithArguments("LuaEvents.CivicChooser_ForceHideWorldTracker", ...)
end

LuaEvents.CivicChooser_ForceHideWorldTracker.Add(CivicChooser_ForceHideWorldTracker)

function CivicChooser_RestoreWorldTracker(...)
    PrintEventWithArguments("LuaEvents.CivicChooser_RestoreWorldTracker", ...)
end

LuaEvents.CivicChooser_RestoreWorldTracker.Add(CivicChooser_RestoreWorldTracker)

function CivicsChooser_RaiseCivicsTree(...)
    PrintEventWithArguments("LuaEvents.CivicsChooser_RaiseCivicsTree", ...)
end

LuaEvents.CivicsChooser_RaiseCivicsTree.Add(CivicsChooser_RaiseCivicsTree)

function CivicsTree_OpenCivicsTree(...)
    PrintEventWithArguments("LuaEvents.CivicsTree_OpenCivicsTree", ...)
end

LuaEvents.CivicsTree_OpenCivicsTree.Add(CivicsTree_OpenCivicsTree)

function ClimateScreen_Closed(...)
    PrintEventWithArguments("LuaEvents.ClimateScreen_Closed", ...)
end

LuaEvents.ClimateScreen_Closed.Add(ClimateScreen_Closed)

function ClimateScreen_Opened(...)
    PrintEventWithArguments("LuaEvents.ClimateScreen_Opened", ...)
end

LuaEvents.ClimateScreen_Opened.Add(ClimateScreen_Opened)

function CloseAnyQueuedMy2KPopup(...)
    PrintEventWithArguments("LuaEvents.CloseAnyQueuedMy2KPopup", ...)
end

LuaEvents.CloseAnyQueuedMy2KPopup.Add(CloseAnyQueuedMy2KPopup)

function CongressButton_ResumeCongress(...)
    PrintEventWithArguments("LuaEvents.CongressButton_ResumeCongress", ...)
end

LuaEvents.CongressButton_ResumeCongress.Add(CongressButton_ResumeCongress)

function CongressButton_ShowCongressResults(...)
    PrintEventWithArguments("LuaEvents.CongressButton_ShowCongressResults", ...)
end

LuaEvents.CongressButton_ShowCongressResults.Add(CongressButton_ShowCongressResults)

function DiploPopup_HideDeal(...)
    PrintEventWithArguments("LuaEvents.DiploPopup_HideDeal", ...)
end

LuaEvents.DiploPopup_HideDeal.Add(DiploPopup_HideDeal)

function DiploPopup_ShowMakeDemand(...)
    PrintEventWithArguments("LuaEvents.DiploPopup_ShowMakeDemand", ...)
end

LuaEvents.DiploPopup_ShowMakeDemand.Add(DiploPopup_ShowMakeDemand)

function DiploPopup_TalkToLeader(...)
    PrintEventWithArguments("LuaEvents.DiploPopup_TalkToLeader", ...)
end

LuaEvents.DiploPopup_TalkToLeader.Add(DiploPopup_TalkToLeader)

function DiploScene_SceneClosed(...)
    PrintEventWithArguments("LuaEvents.DiploScene_SceneClosed", ...)
end

LuaEvents.DiploScene_SceneClosed.Add(DiploScene_SceneClosed)

function DiploScene_SetDealAnimation(...)
    PrintEventWithArguments("LuaEvents.DiploScene_SetDealAnimation", ...)
end

LuaEvents.DiploScene_SetDealAnimation.Add(DiploScene_SetDealAnimation)

function DiplomacyActionView_ConfirmWarDialog(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_ConfirmWarDialog", ...)
end

LuaEvents.DiplomacyActionView_ConfirmWarDialog.Add(DiplomacyActionView_ConfirmWarDialog)

function DiplomacyActionView_HideCongress(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_HideCongress", ...)
end

LuaEvents.DiplomacyActionView_HideCongress.Add(DiplomacyActionView_HideCongress)

function DiplomacyActionView_HideIngameUI(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_HideIngameUI", ...)
end

LuaEvents.DiplomacyActionView_HideIngameUI.Add(DiplomacyActionView_HideIngameUI)

function DiplomacyActionView_OpenLite(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_OpenLite", ...)
end

LuaEvents.DiplomacyActionView_OpenLite.Add(DiplomacyActionView_OpenLite)

function DiplomacyActionView_ResumeCongress(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_ResumeCongress", ...)
end

LuaEvents.DiplomacyActionView_ResumeCongress.Add(DiplomacyActionView_ResumeCongress)

function DiplomacyActionView_ShowCongressResults(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_ShowCongressResults", ...)
end

LuaEvents.DiplomacyActionView_ShowCongressResults.Add(DiplomacyActionView_ShowCongressResults)

function DiplomacyActionView_ShowIngameUI(...)
    PrintEventWithArguments("LuaEvents.DiplomacyActionView_ShowIngameUI", ...)
end

LuaEvents.DiplomacyActionView_ShowIngameUI.Add(DiplomacyActionView_ShowIngameUI)

function EditHotseatPlayer_UpdatePlayer(...)
    PrintEventWithArguments("LuaEvents.EditHotseatPlayer_UpdatePlayer", ...)
end

LuaEvents.EditHotseatPlayer_UpdatePlayer.Add(EditHotseatPlayer_UpdatePlayer)

function EndGameMenu_Closed(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_Closed", ...)
end

LuaEvents.EndGameMenu_Closed.Add(EndGameMenu_Closed)

function EndGameMenu_OneMoreTurn(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_OneMoreTurn", ...)
end

LuaEvents.EndGameMenu_OneMoreTurn.Add(EndGameMenu_OneMoreTurn)

function EndGameMenu_OpenHistoricMoments(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_OpenHistoricMoments", ...)
end

LuaEvents.EndGameMenu_OpenHistoricMoments.Add(EndGameMenu_OpenHistoricMoments)

function EndGameMenu_Shown(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_Shown", ...)
end

LuaEvents.EndGameMenu_Shown.Add(EndGameMenu_Shown)

function EndGameMenu_StartObserverMode(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_StartObserverMode", ...)
end

LuaEvents.EndGameMenu_StartObserverMode.Add(EndGameMenu_StartObserverMode)

function EndGameMenu_ViewingPlayerDefeat(...)
    PrintEventWithArguments("LuaEvents.EndGameMenu_ViewingPlayerDefeat", ...)
end

LuaEvents.EndGameMenu_ViewingPlayerDefeat.Add(EndGameMenu_ViewingPlayerDefeat)

function EnterCrossPlayLobby(...)
    PrintEventWithArguments("LuaEvents.EnterCrossPlayLobby", ...)
end

LuaEvents.EnterCrossPlayLobby.Add(EnterCrossPlayLobby)

function EraProgressPanel_Close(...)
    PrintEventWithArguments("LuaEvents.EraProgressPanel_Close", ...)
end

LuaEvents.EraProgressPanel_Close.Add(EraProgressPanel_Close)

function EraProgressPanel_Open(...)
    PrintEventWithArguments("LuaEvents.EraProgressPanel_Open", ...)
end

LuaEvents.EraProgressPanel_Open.Add(EraProgressPanel_Open)

function EraReviewPopup_Show(...)
    PrintEventWithArguments("LuaEvents.EraReviewPopup_Show", ...)
end

LuaEvents.EraReviewPopup_Show.Add(EraReviewPopup_Show)

function EspionageChooser_ShowMissionBriefing(...)
    PrintEventWithArguments("LuaEvents.EspionageChooser_ShowMissionBriefing", ...)
end

LuaEvents.EspionageChooser_ShowMissionBriefing.Add(EspionageChooser_ShowMissionBriefing)

function EspionagePopup_MissionBriefingClosed(...)
    PrintEventWithArguments("LuaEvents.EspionagePopup_MissionBriefingClosed", ...)
end

LuaEvents.EspionagePopup_MissionBriefingClosed.Add(EspionagePopup_MissionBriefingClosed)

function EventPopupRequest(...)
    PrintEventWithArguments("LuaEvents.EventPopupRequest", ...)
end

LuaEvents.EventPopupRequest.Add(EventPopupRequest)

function FrontEndPopup_CloseConfirmationWithoutAction(...)
    PrintEventWithArguments("LuaEvents.FrontEndPopup_CloseConfirmationWithoutAction", ...)
end

LuaEvents.FrontEndPopup_CloseConfirmationWithoutAction.Add(FrontEndPopup_CloseConfirmationWithoutAction)

function FullscreenMap_Closed(...)
    PrintEventWithArguments("LuaEvents.FullscreenMap_Closed", ...)
end

LuaEvents.FullscreenMap_Closed.Add(FullscreenMap_Closed)

function FullscreenMap_Shown(...)
    PrintEventWithArguments("LuaEvents.FullscreenMap_Shown", ...)
end

LuaEvents.FullscreenMap_Shown.Add(FullscreenMap_Shown)

function GameDebug_GetValues(...)
    PrintEventWithArguments("LuaEvents.GameDebug_GetValues", ...)
end

LuaEvents.GameDebug_GetValues.Add(GameDebug_GetValues)

function GlobalReportsList_OpenResources(...)
    PrintEventWithArguments("LuaEvents.GlobalReportsList_OpenResources", ...)
end

LuaEvents.GlobalReportsList_OpenResources.Add(GlobalReportsList_OpenResources)

function GovernmentScreen_PolicyTabOpen(...)
    PrintEventWithArguments("LuaEvents.GovernmentScreen_PolicyTabOpen", ...)
end

LuaEvents.GovernmentScreen_PolicyTabOpen.Add(GovernmentScreen_PolicyTabOpen)

function Government_CloseGovernment(...)
    PrintEventWithArguments("LuaEvents.Government_CloseGovernment", ...)
end

LuaEvents.Government_CloseGovernment.Add(Government_CloseGovernment)

function Government_OpenGovernment(...)
    PrintEventWithArguments("LuaEvents.Government_OpenGovernment", ...)
end

LuaEvents.Government_OpenGovernment.Add(Government_OpenGovernment)

function GovernorAssignmentChooser_Close(...)
    PrintEventWithArguments("LuaEvents.GovernorAssignmentChooser_Close", ...)
end

LuaEvents.GovernorAssignmentChooser_Close.Add(GovernorAssignmentChooser_Close)

function GovernorPanel_AssignDetails(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_AssignDetails", ...)
end

LuaEvents.GovernorPanel_AssignDetails.Add(GovernorPanel_AssignDetails)

function GovernorPanel_CancelAssignment(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_CancelAssignment", ...)
end

LuaEvents.GovernorPanel_CancelAssignment.Add(GovernorPanel_CancelAssignment)

function GovernorPanel_Closed(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_Closed", ...)
end

LuaEvents.GovernorPanel_Closed.Add(GovernorPanel_Closed)

function GovernorPanel_ClosedDetails(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_ClosedDetails", ...)
end

LuaEvents.GovernorPanel_ClosedDetails.Add(GovernorPanel_ClosedDetails)

function GovernorPanel_Open(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_Open", ...)
end

LuaEvents.GovernorPanel_Open.Add(GovernorPanel_Open)

function GovernorPanel_Opened(...)
    PrintEventWithArguments("LuaEvents.GovernorPanel_Opened", ...)
end

LuaEvents.GovernorPanel_Opened.Add(GovernorPanel_Opened)

function GreatPeopleHeroPanel_Close(...)
    PrintEventWithArguments("LuaEvents.GreatPeopleHeroPanel_Close", ...)
end

LuaEvents.GreatPeopleHeroPanel_Close.Add(GreatPeopleHeroPanel_Close)

function GreatPeopleHeroPanel_Show(...)
    PrintEventWithArguments("LuaEvents.GreatPeopleHeroPanel_Show", ...)
end

LuaEvents.GreatPeopleHeroPanel_Show.Add(GreatPeopleHeroPanel_Show)

function GreatPeopleHeroPanel_SizeChanged(...)
    PrintEventWithArguments("LuaEvents.GreatPeopleHeroPanel_SizeChanged", ...)
end

LuaEvents.GreatPeopleHeroPanel_SizeChanged.Add(GreatPeopleHeroPanel_SizeChanged)

function GreatPeoplePopup_ClearHeroes(...)
    PrintEventWithArguments("LuaEvents.GreatPeoplePopup_ClearHeroes", ...)
end

LuaEvents.GreatPeoplePopup_ClearHeroes.Add(GreatPeoplePopup_ClearHeroes)

function GreatPeoplePopup_RefreshHeroes(...)
    PrintEventWithArguments("LuaEvents.GreatPeoplePopup_RefreshHeroes", ...)
end

LuaEvents.GreatPeoplePopup_RefreshHeroes.Add(GreatPeoplePopup_RefreshHeroes)

function GreatPeople_CloseGreatPeople(...)
    PrintEventWithArguments("LuaEvents.GreatPeople_CloseGreatPeople", ...)
end

LuaEvents.GreatPeople_CloseGreatPeople.Add(GreatPeople_CloseGreatPeople)

function GreatPeople_OpenGreatPeople(...)
    PrintEventWithArguments("LuaEvents.GreatPeople_OpenGreatPeople", ...)
end

LuaEvents.GreatPeople_OpenGreatPeople.Add(GreatPeople_OpenGreatPeople)

function GreatWorkCreated_OpenGreatWorksOverview(...)
    PrintEventWithArguments("LuaEvents.GreatWorkCreated_OpenGreatWorksOverview", ...)
end

LuaEvents.GreatWorkCreated_OpenGreatWorksOverview.Add(GreatWorkCreated_OpenGreatWorksOverview)

function GreatWorksOverview_ViewGreatWork(...)
    PrintEventWithArguments("LuaEvents.GreatWorksOverview_ViewGreatWork", ...)
end

LuaEvents.GreatWorksOverview_ViewGreatWork.Add(GreatWorksOverview_ViewGreatWork)

function GreatWorks_OpenGreatWorks(...)
    PrintEventWithArguments("LuaEvents.GreatWorks_OpenGreatWorks", ...)
end

LuaEvents.GreatWorks_OpenGreatWorks.Add(GreatWorks_OpenGreatWorks)

function HeroesPopup_ShowNewHero(...)
    PrintEventWithArguments("LuaEvents.HeroesPopup_ShowNewHero", ...)
end

LuaEvents.HeroesPopup_ShowNewHero.Add(HeroesPopup_ShowNewHero)

function HistoricMoments_Closed(...)
    PrintEventWithArguments("LuaEvents.HistoricMoments_Closed", ...)
end

LuaEvents.HistoricMoments_Closed.Add(HistoricMoments_Closed)

function HistoricMoments_Opened(...)
    PrintEventWithArguments("LuaEvents.HistoricMoments_Opened", ...)
end

LuaEvents.HistoricMoments_Opened.Add(HistoricMoments_Opened)

function HostGame_SetLoadGameServerType(...)
    PrintEventWithArguments("LuaEvents.HostGame_SetLoadGameServerType", ...)
end

LuaEvents.HostGame_SetLoadGameServerType.Add(HostGame_SetLoadGameServerType)

function HostGame_ShowStagingRoom(...)
    PrintEventWithArguments("LuaEvents.HostGame_ShowStagingRoom", ...)
end

LuaEvents.HostGame_ShowStagingRoom.Add(HostGame_ShowStagingRoom)

function InGameTopOptionsMenu_Close(...)
    PrintEventWithArguments("LuaEvents.InGameTopOptionsMenu_Close", ...)
end

LuaEvents.InGameTopOptionsMenu_Close.Add(InGameTopOptionsMenu_Close)

function InGameTopOptionsMenu_ShowExpansionIntro(...)
    PrintEventWithArguments("LuaEvents.InGameTopOptionsMenu_ShowExpansionIntro", ...)
end

LuaEvents.InGameTopOptionsMenu_ShowExpansionIntro.Add(InGameTopOptionsMenu_ShowExpansionIntro)

function InGame_OpenInGameOptionsMenu(...)
    PrintEventWithArguments("LuaEvents.InGame_OpenInGameOptionsMenu", ...)
end

LuaEvents.InGame_OpenInGameOptionsMenu.Add(InGame_OpenInGameOptionsMenu)

function JoiningRoom_ShowStagingRoom(...)
    PrintEventWithArguments("LuaEvents.JoiningRoom_ShowStagingRoom", ...)
end

LuaEvents.JoiningRoom_ShowStagingRoom.Add(JoiningRoom_ShowStagingRoom)

function JoiningRoom_Showing(...)
    PrintEventWithArguments("LuaEvents.JoiningRoom_Showing", ...)
end

LuaEvents.JoiningRoom_Showing.Add(JoiningRoom_Showing)

function LaunchBar_CheckPopupsOpen(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_CheckPopupsOpen", ...)
end

LuaEvents.LaunchBar_CheckPopupsOpen.Add(LaunchBar_CheckPopupsOpen)

function LaunchBar_CloseGovernmentPanel(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_CloseGovernmentPanel", ...)
end

LuaEvents.LaunchBar_CloseGovernmentPanel.Add(LaunchBar_CloseGovernmentPanel)

function LaunchBar_ClosePantheonChooser(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_ClosePantheonChooser", ...)
end

LuaEvents.LaunchBar_ClosePantheonChooser.Add(LaunchBar_ClosePantheonChooser)

function LaunchBar_GovernmentOpenGovernments(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_GovernmentOpenGovernments", ...)
end

LuaEvents.LaunchBar_GovernmentOpenGovernments.Add(LaunchBar_GovernmentOpenGovernments)

function LaunchBar_GovernmentOpenMyGovernment(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_GovernmentOpenMyGovernment", ...)
end

LuaEvents.LaunchBar_GovernmentOpenMyGovernment.Add(LaunchBar_GovernmentOpenMyGovernment)

function LaunchBar_OpenGreatPeoplePopup(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_OpenGreatPeoplePopup", ...)
end

LuaEvents.LaunchBar_OpenGreatPeoplePopup.Add(LaunchBar_OpenGreatPeoplePopup)

function LaunchBar_OpenGreatWorksOverview(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_OpenGreatWorksOverview", ...)
end

LuaEvents.LaunchBar_OpenGreatWorksOverview.Add(LaunchBar_OpenGreatWorksOverview)

function LaunchBar_OpenPantheonChooser(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_OpenPantheonChooser", ...)
end

LuaEvents.LaunchBar_OpenPantheonChooser.Add(LaunchBar_OpenPantheonChooser)

function LaunchBar_OpenReligionPanel(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_OpenReligionPanel", ...)
end

LuaEvents.LaunchBar_OpenReligionPanel.Add(LaunchBar_OpenReligionPanel)

function LaunchBar_RaiseCivicsTree(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_RaiseCivicsTree", ...)
end

LuaEvents.LaunchBar_RaiseCivicsTree.Add(LaunchBar_RaiseCivicsTree)

function LaunchBar_RaiseTechTree(...)
    PrintEventWithArguments("LuaEvents.LaunchBar_RaiseTechTree", ...)
end

LuaEvents.LaunchBar_RaiseTechTree.Add(LaunchBar_RaiseTechTree)

function Launchbar_ToggleClimateScreen(...)
    PrintEventWithArguments("LuaEvents.Launchbar_ToggleClimateScreen", ...)
end

LuaEvents.Launchbar_ToggleClimateScreen.Add(Launchbar_ToggleClimateScreen)

function LeaderPicker_Initialize(...)
    PrintEventWithArguments("LuaEvents.LeaderPicker_Initialize", ...)
end

LuaEvents.LeaderPicker_Initialize.Add(LeaderPicker_Initialize)

function LeaderPicker_SetParameterValues(...)
    PrintEventWithArguments("LuaEvents.LeaderPicker_SetParameterValues", ...)
end

LuaEvents.LeaderPicker_SetParameterValues.Add(LeaderPicker_SetParameterValues)

function Lobby_RaiseHostGame(...)
    PrintEventWithArguments("LuaEvents.Lobby_RaiseHostGame", ...)
end

LuaEvents.Lobby_RaiseHostGame.Add(Lobby_RaiseHostGame)

function Lower_State_Transition(...)
    PrintEventWithArguments("LuaEvents.Lower_State_Transition", ...)
end

LuaEvents.Lower_State_Transition.Add(Lower_State_Transition)

function MainMenu_LaunchError(...)
    PrintEventWithArguments("LuaEvents.MainMenu_LaunchError", ...)
end

LuaEvents.MainMenu_LaunchError.Add(MainMenu_LaunchError)

function MainMenu_RaiseHostGame(...)
    PrintEventWithArguments("LuaEvents.MainMenu_RaiseHostGame", ...)
end

LuaEvents.MainMenu_RaiseHostGame.Add(MainMenu_RaiseHostGame)

function MainMenu_SetLoadGameServerType(...)
    PrintEventWithArguments("LuaEvents.MainMenu_SetLoadGameServerType", ...)
end

LuaEvents.MainMenu_SetLoadGameServerType.Add(MainMenu_SetLoadGameServerType)

function MainMenu_ShowAdditionalContent(...)
    PrintEventWithArguments("LuaEvents.MainMenu_ShowAdditionalContent", ...)
end

LuaEvents.MainMenu_ShowAdditionalContent.Add(MainMenu_ShowAdditionalContent)

function MainMenu_ShowCivRoyaleIntro(...)
    PrintEventWithArguments("LuaEvents.MainMenu_ShowCivRoyaleIntro", ...)
end

LuaEvents.MainMenu_ShowCivRoyaleIntro.Add(MainMenu_ShowCivRoyaleIntro)

function MainMenu_ShowPiratesIntro(...)
    PrintEventWithArguments("LuaEvents.MainMenu_ShowPiratesIntro", ...)
end

LuaEvents.MainMenu_ShowPiratesIntro.Add(MainMenu_ShowPiratesIntro)

function MainMenu_UserRequestClose(...)
    PrintEventWithArguments("LuaEvents.MainMenu_UserRequestClose", ...)
end

LuaEvents.MainMenu_UserRequestClose.Add(MainMenu_UserRequestClose)

function MapPinPopup_RequestChatPlayerTarget(...)
    PrintEventWithArguments("LuaEvents.MapPinPopup_RequestChatPlayerTarget", ...)
end

LuaEvents.MapPinPopup_RequestChatPlayerTarget.Add(MapPinPopup_RequestChatPlayerTarget)

function MapPinPopup_SendPinToChat(...)
    PrintEventWithArguments("LuaEvents.MapPinPopup_SendPinToChat", ...)
end

LuaEvents.MapPinPopup_SendPinToChat.Add(MapPinPopup_SendPinToChat)

function MapSearch_PanelClosed(...)
    PrintEventWithArguments("LuaEvents.MapSearch_PanelClosed", ...)
end

LuaEvents.MapSearch_PanelClosed.Add(MapSearch_PanelClosed)

function MapSearch_PanelOpened(...)
    PrintEventWithArguments("LuaEvents.MapSearch_PanelOpened", ...)
end

LuaEvents.MapSearch_PanelOpened.Add(MapSearch_PanelOpened)

function MapSelect_ClearMapData(...)
    PrintEventWithArguments("LuaEvents.MapSelect_ClearMapData", ...)
end

LuaEvents.MapSelect_ClearMapData.Add(MapSelect_ClearMapData)

function MapSelect_PopulatedMaps(...)
    PrintEventWithArguments("LuaEvents.MapSelect_PopulatedMaps", ...)
end

LuaEvents.MapSelect_PopulatedMaps.Add(MapSelect_PopulatedMaps)

function MapSelect_SetMapByValue(...)
    PrintEventWithArguments("LuaEvents.MapSelect_SetMapByValue", ...)
end

LuaEvents.MapSelect_SetMapByValue.Add(MapSelect_SetMapByValue)

function MinimapPanel_AddContinentColorPair(...)
    PrintEventWithArguments("LuaEvents.MinimapPanel_AddContinentColorPair", ...)
end

LuaEvents.MinimapPanel_AddContinentColorPair.Add(MinimapPanel_AddContinentColorPair)

function MinimapPanel_CloseAllLenses(...)
    PrintEventWithArguments("LuaEvents.MinimapPanel_CloseAllLenses", ...)
end

LuaEvents.MinimapPanel_CloseAllLenses.Add(MinimapPanel_CloseAllLenses)

function MinimapPanel_RefreshMinimapOptions(...)
    PrintEventWithArguments("LuaEvents.MinimapPanel_RefreshMinimapOptions", ...)
end

LuaEvents.MinimapPanel_RefreshMinimapOptions.Add(MinimapPanel_RefreshMinimapOptions)

function MinimapPanel_ToggleGrid(...)
    PrintEventWithArguments("LuaEvents.MinimapPanel_ToggleGrid", ...)
end

LuaEvents.MinimapPanel_ToggleGrid.Add(MinimapPanel_ToggleGrid)

function ModsIAP(...)
    PrintEventWithArguments("LuaEvents.ModsIAP", ...)
end

LuaEvents.ModsIAP.Add(ModsIAP)

function ModsIAPAutoUpdate(...)
    PrintEventWithArguments("LuaEvents.ModsIAPAutoUpdate", ...)
end

LuaEvents.ModsIAPAutoUpdate.Add(ModsIAPAutoUpdate)

function Mods_UpdateHostGameSettings(...)
    PrintEventWithArguments("LuaEvents.Mods_UpdateHostGameSettings", ...)
end

LuaEvents.Mods_UpdateHostGameSettings.Add(Mods_UpdateHostGameSettings)

function MultiSelectWindow_Initialize(...)
    PrintEventWithArguments("LuaEvents.MultiSelectWindow_Initialize", ...)
end

LuaEvents.MultiSelectWindow_Initialize.Add(MultiSelectWindow_Initialize)

function MultiSelectWindow_SetParameterValues(...)
    PrintEventWithArguments("LuaEvents.MultiSelectWindow_SetParameterValues", ...)
end

LuaEvents.MultiSelectWindow_SetParameterValues.Add(MultiSelectWindow_SetParameterValues)

function MultiplayerPopup(...)
    PrintEventWithArguments("LuaEvents.MultiplayerPopup", ...)
end

LuaEvents.MultiplayerPopup.Add(MultiplayerPopup)

function Multiplayer_ExitShell(...)
    PrintEventWithArguments("LuaEvents.Multiplayer_ExitShell", ...)
end

LuaEvents.Multiplayer_ExitShell.Add(Multiplayer_ExitShell)

function MyScreen_Closed(...)
    PrintEventWithArguments("LuaEvents.MyScreen_Closed", ...)
end

LuaEvents.MyScreen_Closed.Add(MyScreen_Closed)

function MyScreen_Opened(...)
    PrintEventWithArguments("LuaEvents.MyScreen_Opened", ...)
end

LuaEvents.MyScreen_Opened.Add(MyScreen_Opened)

function NaturalDisasterPopup_Closed(...)
    PrintEventWithArguments("LuaEvents.NaturalDisasterPopup_Closed", ...)
end

LuaEvents.NaturalDisasterPopup_Closed.Add(NaturalDisasterPopup_Closed)

function NaturalDisasterPopup_Shown(...)
    PrintEventWithArguments("LuaEvents.NaturalDisasterPopup_Shown", ...)
end

LuaEvents.NaturalDisasterPopup_Shown.Add(NaturalDisasterPopup_Shown)

function NaturalWonderPopup_Closed(...)
    PrintEventWithArguments("LuaEvents.NaturalWonderPopup_Closed", ...)
end

LuaEvents.NaturalWonderPopup_Closed.Add(NaturalWonderPopup_Closed)

function NaturalWonderPopup_Shown(...)
    PrintEventWithArguments("LuaEvents.NaturalWonderPopup_Shown", ...)
end

LuaEvents.NaturalWonderPopup_Shown.Add(NaturalWonderPopup_Shown)

function NewGameInitialized(...)
    PrintEventWithArguments("LuaEvents.NewGameInitialized", ...)
end

LuaEvents.NewGameInitialized.Add(NewGameInitialized)

function NotificationPanel_EmergencyClicked(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_EmergencyClicked", ...)
end

LuaEvents.NotificationPanel_EmergencyClicked.Add(NotificationPanel_EmergencyClicked)

function NotificationPanel_GovernmentOpenGovernments(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_GovernmentOpenGovernments", ...)
end

LuaEvents.NotificationPanel_GovernmentOpenGovernments.Add(NotificationPanel_GovernmentOpenGovernments)

function NotificationPanel_GovernmentOpenPolicies(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_GovernmentOpenPolicies", ...)
end

LuaEvents.NotificationPanel_GovernmentOpenPolicies.Add(NotificationPanel_GovernmentOpenPolicies)

function NotificationPanel_GrievanceTalkToLeader(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_GrievanceTalkToLeader", ...)
end

LuaEvents.NotificationPanel_GrievanceTalkToLeader.Add(NotificationPanel_GrievanceTalkToLeader)

function NotificationPanel_HeroDiscovered(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_HeroDiscovered", ...)
end

LuaEvents.NotificationPanel_HeroDiscovered.Add(NotificationPanel_HeroDiscovered)

function NotificationPanel_HeroExpired(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_HeroExpired", ...)
end

LuaEvents.NotificationPanel_HeroExpired.Add(NotificationPanel_HeroExpired)

function NotificationPanel_OpenArtifactPanel(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenArtifactPanel", ...)
end

LuaEvents.NotificationPanel_OpenArtifactPanel.Add(NotificationPanel_OpenArtifactPanel)

function NotificationPanel_OpenCityStatesSendEnvoys(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenCityStatesSendEnvoys", ...)
end

LuaEvents.NotificationPanel_OpenCityStatesSendEnvoys.Add(NotificationPanel_OpenCityStatesSendEnvoys)

function NotificationPanel_OpenDisloyalCityChooser(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenDisloyalCityChooser", ...)
end

LuaEvents.NotificationPanel_OpenDisloyalCityChooser.Add(NotificationPanel_OpenDisloyalCityChooser)

function NotificationPanel_OpenEspionageEscape(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenEspionageEscape", ...)
end

LuaEvents.NotificationPanel_OpenEspionageEscape.Add(NotificationPanel_OpenEspionageEscape)

function NotificationPanel_OpenGreatPeoplePopup(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenGreatPeoplePopup", ...)
end

LuaEvents.NotificationPanel_OpenGreatPeoplePopup.Add(NotificationPanel_OpenGreatPeoplePopup)

function NotificationPanel_OpenPantheonChooser(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenPantheonChooser", ...)
end

LuaEvents.NotificationPanel_OpenPantheonChooser.Add(NotificationPanel_OpenPantheonChooser)

function NotificationPanel_OpenRazeCityChooser(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenRazeCityChooser", ...)
end

LuaEvents.NotificationPanel_OpenRazeCityChooser.Add(NotificationPanel_OpenRazeCityChooser)

function NotificationPanel_OpenReligionPanel(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenReligionPanel", ...)
end

LuaEvents.NotificationPanel_OpenReligionPanel.Add(NotificationPanel_OpenReligionPanel)

function NotificationPanel_OpenWorldCongressProposeEmergencies(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenWorldCongressProposeEmergencies", ...)
end

LuaEvents.NotificationPanel_OpenWorldCongressProposeEmergencies.Add(NotificationPanel_OpenWorldCongressProposeEmergencies)

function NotificationPanel_OpenWorldCongressResults(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_OpenWorldCongressResults", ...)
end

LuaEvents.NotificationPanel_OpenWorldCongressResults.Add(NotificationPanel_OpenWorldCongressResults)

function NotificationPanel_ResumeCongress(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_ResumeCongress", ...)
end

LuaEvents.NotificationPanel_ResumeCongress.Add(NotificationPanel_ResumeCongress)

function NotificationPanel_ShowContinentLens(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_ShowContinentLens", ...)
end

LuaEvents.NotificationPanel_ShowContinentLens.Add(NotificationPanel_ShowContinentLens)

function NotificationPanel_UserNotificationActivate(...)
    PrintEventWithArguments("LuaEvents.NotificationPanel_UserNotificationActivate", ...)
end

LuaEvents.NotificationPanel_UserNotificationActivate.Add(NotificationPanel_UserNotificationActivate)

function OnPlagueLensOn(...)
    PrintEventWithArguments("LuaEvents.OnPlagueLensOn", ...)
end

LuaEvents.OnPlagueLensOn.Add(OnPlagueLensOn)

function OnViewLoyaltyLens(...)
    PrintEventWithArguments("LuaEvents.OnViewLoyaltyLens", ...)
end

LuaEvents.OnViewLoyaltyLens.Add(OnViewLoyaltyLens)

function OnViewPlagueLens(...)
    PrintEventWithArguments("LuaEvents.OnViewPlagueLens", ...)
end

LuaEvents.OnViewPlagueLens.Add(OnViewPlagueLens)

function OnViewPowerLens(...)
    PrintEventWithArguments("LuaEvents.OnViewPowerLens", ...)
end

LuaEvents.OnViewPowerLens.Add(OnViewPowerLens)

function OnViewReligionLens(...)
    PrintEventWithArguments("LuaEvents.OnViewReligionLens", ...)
end

LuaEvents.OnViewReligionLens.Add(OnViewReligionLens)

function PBCNotificationPopup_ShowUnseenComplete(...)
    PrintEventWithArguments("LuaEvents.PBCNotificationPopup_ShowUnseenComplete", ...)
end

LuaEvents.PBCNotificationPopup_ShowUnseenComplete.Add(PBCNotificationPopup_ShowUnseenComplete)

function PBCNotificationPopup_ShowYourTurn(...)
    PrintEventWithArguments("LuaEvents.PBCNotificationPopup_ShowYourTurn", ...)
end

LuaEvents.PBCNotificationPopup_ShowYourTurn.Add(PBCNotificationPopup_ShowYourTurn)

function PBCNotifyRemind_ShowOptions(...)
    PrintEventWithArguments("LuaEvents.PBCNotifyRemind_ShowOptions", ...)
end

LuaEvents.PBCNotifyRemind_ShowOptions.Add(PBCNotifyRemind_ShowOptions)

function PantheonChooser_CloseReligion(...)
    PrintEventWithArguments("LuaEvents.PantheonChooser_CloseReligion", ...)
end

LuaEvents.PantheonChooser_CloseReligion.Add(PantheonChooser_CloseReligion)

function PantheonChooser_OpenReligion(...)
    PrintEventWithArguments("LuaEvents.PantheonChooser_OpenReligion", ...)
end

LuaEvents.PantheonChooser_OpenReligion.Add(PantheonChooser_OpenReligion)

function PantheonChooser_OpenReligionPanel(...)
    PrintEventWithArguments("LuaEvents.PantheonChooser_OpenReligionPanel", ...)
end

LuaEvents.PantheonChooser_OpenReligionPanel.Add(PantheonChooser_OpenReligionPanel)

function PartialScreenHooks_CloseAllExcept(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseAllExcept", ...)
end

LuaEvents.PartialScreenHooks_CloseAllExcept.Add(PartialScreenHooks_CloseAllExcept)

function PartialScreenHooks_CloseCityStates(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseCityStates", ...)
end

LuaEvents.PartialScreenHooks_CloseCityStates.Add(PartialScreenHooks_CloseCityStates)

function PartialScreenHooks_CloseEraProgressPanel(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseEraProgressPanel", ...)
end

LuaEvents.PartialScreenHooks_CloseEraProgressPanel.Add(PartialScreenHooks_CloseEraProgressPanel)

function PartialScreenHooks_CloseEspionage(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseEspionage", ...)
end

LuaEvents.PartialScreenHooks_CloseEspionage.Add(PartialScreenHooks_CloseEspionage)

function PartialScreenHooks_CloseReportsList(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseReportsList", ...)
end

LuaEvents.PartialScreenHooks_CloseReportsList.Add(PartialScreenHooks_CloseReportsList)

function PartialScreenHooks_CloseTradeOverview(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseTradeOverview", ...)
end

LuaEvents.PartialScreenHooks_CloseTradeOverview.Add(PartialScreenHooks_CloseTradeOverview)

function PartialScreenHooks_CloseWorldRankings(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_CloseWorldRankings", ...)
end

LuaEvents.PartialScreenHooks_CloseWorldRankings.Add(PartialScreenHooks_CloseWorldRankings)

function PartialScreenHooks_Expansion1_ToggleEraProgress(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_Expansion1_ToggleEraProgress", ...)
end

LuaEvents.PartialScreenHooks_Expansion1_ToggleEraProgress.Add(PartialScreenHooks_Expansion1_ToggleEraProgress)

function PartialScreenHooks_Expansion2_MyScreen(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_Expansion2_MyScreen", ...)
end

LuaEvents.PartialScreenHooks_Expansion2_MyScreen.Add(PartialScreenHooks_Expansion2_MyScreen)

function PartialScreenHooks_OpenCityStates(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenCityStates", ...)
end

LuaEvents.PartialScreenHooks_OpenCityStates.Add(PartialScreenHooks_OpenCityStates)

function PartialScreenHooks_OpenEraProgressPanel(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenEraProgressPanel", ...)
end

LuaEvents.PartialScreenHooks_OpenEraProgressPanel.Add(PartialScreenHooks_OpenEraProgressPanel)

function PartialScreenHooks_OpenEspionage(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenEspionage", ...)
end

LuaEvents.PartialScreenHooks_OpenEspionage.Add(PartialScreenHooks_OpenEspionage)

function PartialScreenHooks_OpenReportsList(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenReportsList", ...)
end

LuaEvents.PartialScreenHooks_OpenReportsList.Add(PartialScreenHooks_OpenReportsList)

function PartialScreenHooks_OpenTradeOverview(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenTradeOverview", ...)
end

LuaEvents.PartialScreenHooks_OpenTradeOverview.Add(PartialScreenHooks_OpenTradeOverview)

function PartialScreenHooks_OpenWorldRankings(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenWorldRankings", ...)
end

LuaEvents.PartialScreenHooks_OpenWorldRankings.Add(PartialScreenHooks_OpenWorldRankings)

function PartialScreenHooks_OpenWorldRankingsCulture(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_OpenWorldRankingsCulture", ...)
end

LuaEvents.PartialScreenHooks_OpenWorldRankingsCulture.Add(PartialScreenHooks_OpenWorldRankingsCulture)

function PartialScreenHooks_Realize(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_Realize", ...)
end

LuaEvents.PartialScreenHooks_Realize.Add(PartialScreenHooks_Realize)

function PartialScreenHooks_ToggleWorldRankings(...)
    PrintEventWithArguments("LuaEvents.PartialScreenHooks_ToggleWorldRankings", ...)
end

LuaEvents.PartialScreenHooks_ToggleWorldRankings.Add(PartialScreenHooks_ToggleWorldRankings)

function PausePanel_OpenInGameOptionsMenu(...)
    PrintEventWithArguments("LuaEvents.PausePanel_OpenInGameOptionsMenu", ...)
end

LuaEvents.PausePanel_OpenInGameOptionsMenu.Add(PausePanel_OpenInGameOptionsMenu)

function PiratesIntro_StartMatchMaking(...)
    PrintEventWithArguments("LuaEvents.PiratesIntro_StartMatchMaking", ...)
end

LuaEvents.PiratesIntro_StartMatchMaking.Add(PiratesIntro_StartMatchMaking)

function PlayTutorial(...)
    PrintEventWithArguments("LuaEvents.PlayTutorial", ...)
end

LuaEvents.PlayTutorial.Add(PlayTutorial)

function PlayerChange_Close(...)
    PrintEventWithArguments("LuaEvents.PlayerChange_Close", ...)
end

LuaEvents.PlayerChange_Close.Add(PlayerChange_Close)

function PlayerChange_OpenInGameOptionsMenu(...)
    PrintEventWithArguments("LuaEvents.PlayerChange_OpenInGameOptionsMenu", ...)
end

LuaEvents.PlayerChange_OpenInGameOptionsMenu.Add(PlayerChange_OpenInGameOptionsMenu)

function PlayerChange_Show(...)
    PrintEventWithArguments("LuaEvents.PlayerChange_Show", ...)
end

LuaEvents.PlayerChange_Show.Add(PlayerChange_Show)

function PlotInfo_HideYieldIcons(...)
    PrintEventWithArguments("LuaEvents.PlotInfo_HideYieldIcons", ...)
end

LuaEvents.PlotInfo_HideYieldIcons.Add(PlotInfo_HideYieldIcons)

function PlotInfo_ShowYieldIcons(...)
    PrintEventWithArguments("LuaEvents.PlotInfo_ShowYieldIcons", ...)
end

LuaEvents.PlotInfo_ShowYieldIcons.Add(PlotInfo_ShowYieldIcons)

function PrideMoments_ToggleTimeline(...)
    PrintEventWithArguments("LuaEvents.PrideMoments_ToggleTimeline", ...)
end

LuaEvents.PrideMoments_ToggleTimeline.Add(PrideMoments_ToggleTimeline)

function ProductionPanel_CancelManagerSelection(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_CancelManagerSelection", ...)
end

LuaEvents.ProductionPanel_CancelManagerSelection.Add(ProductionPanel_CancelManagerSelection)

function ProductionPanel_ProductionClicked(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_ProductionClicked", ...)
end

LuaEvents.ProductionPanel_ProductionClicked.Add(ProductionPanel_ProductionClicked)

function ProductionPanel_ToggleManager(...)
    PrintEventWithArguments("LuaEvents.ProductionPanel_ToggleManager", ...)
end

LuaEvents.ProductionPanel_ToggleManager.Add(ProductionPanel_ToggleManager)

function ProjectBuiltPopup_Closed(...)
    PrintEventWithArguments("LuaEvents.ProjectBuiltPopup_Closed", ...)
end

LuaEvents.ProjectBuiltPopup_Closed.Add(ProjectBuiltPopup_Closed)

function ProjectBuiltPopup_Shown(...)
    PrintEventWithArguments("LuaEvents.ProjectBuiltPopup_Shown", ...)
end

LuaEvents.ProjectBuiltPopup_Shown.Add(ProjectBuiltPopup_Shown)

function Raise_State_Transition(...)
    PrintEventWithArguments("LuaEvents.Raise_State_Transition", ...)
end

LuaEvents.Raise_State_Transition.Add(Raise_State_Transition)

function RefreshTechBoostList(...)
    PrintEventWithArguments("LuaEvents.RefreshTechBoostList", ...)
end

LuaEvents.RefreshTechBoostList.Add(RefreshTechBoostList)

function RelicScreen_RelicScreenOpened(...)
    PrintEventWithArguments("LuaEvents.RelicScreen_RelicScreenOpened", ...)
end

LuaEvents.RelicScreen_RelicScreenOpened.Add(RelicScreen_RelicScreenOpened)

function Religion_CloseReligion(...)
    PrintEventWithArguments("LuaEvents.Religion_CloseReligion", ...)
end

LuaEvents.Religion_CloseReligion.Add(Religion_CloseReligion)

function Religion_OpenReligion(...)
    PrintEventWithArguments("LuaEvents.Religion_OpenReligion", ...)
end

LuaEvents.Religion_OpenReligion.Add(Religion_OpenReligion)

function ReportsList_OpenCityStatus(...)
    PrintEventWithArguments("LuaEvents.ReportsList_OpenCityStatus", ...)
end

LuaEvents.ReportsList_OpenCityStatus.Add(ReportsList_OpenCityStatus)

function ReportsList_OpenGossip(...)
    PrintEventWithArguments("LuaEvents.ReportsList_OpenGossip", ...)
end

LuaEvents.ReportsList_OpenGossip.Add(ReportsList_OpenGossip)

function ReportsList_OpenResources(...)
    PrintEventWithArguments("LuaEvents.ReportsList_OpenResources", ...)
end

LuaEvents.ReportsList_OpenResources.Add(ReportsList_OpenResources)

function ReportsList_OpenYields(...)
    PrintEventWithArguments("LuaEvents.ReportsList_OpenYields", ...)
end

LuaEvents.ReportsList_OpenYields.Add(ReportsList_OpenYields)

function ResearchChooser_ForceHideWorldTracker(...)
    PrintEventWithArguments("LuaEvents.ResearchChooser_ForceHideWorldTracker", ...)
end

LuaEvents.ResearchChooser_ForceHideWorldTracker.Add(ResearchChooser_ForceHideWorldTracker)

function ResearchChooser_RaiseTechTree(...)
    PrintEventWithArguments("LuaEvents.ResearchChooser_RaiseTechTree", ...)
end

LuaEvents.ResearchChooser_RaiseTechTree.Add(ResearchChooser_RaiseTechTree)

function ResearchChooser_RestoreWorldTracker(...)
    PrintEventWithArguments("LuaEvents.ResearchChooser_RestoreWorldTracker", ...)
end

LuaEvents.ResearchChooser_RestoreWorldTracker.Add(ResearchChooser_RestoreWorldTracker)

function ResetMenus(...)
    PrintEventWithArguments("LuaEvents.ResetMenus", ...)
end

LuaEvents.ResetMenus.Add(ResetMenus)

function RockBandMoviePopup_Closed(...)
    PrintEventWithArguments("LuaEvents.RockBandMoviePopup_Closed", ...)
end

LuaEvents.RockBandMoviePopup_Closed.Add(RockBandMoviePopup_Closed)

function RockBandMoviePopup_OpenRockBandPopup(...)
    PrintEventWithArguments("LuaEvents.RockBandMoviePopup_OpenRockBandPopup", ...)
end

LuaEvents.RockBandMoviePopup_OpenRockBandPopup.Add(RockBandMoviePopup_OpenRockBandPopup)

function RockBandMoviePopup_Shown(...)
    PrintEventWithArguments("LuaEvents.RockBandMoviePopup_Shown", ...)
end

LuaEvents.RockBandMoviePopup_Shown.Add(RockBandMoviePopup_Shown)

function SetCityCiv(...)
    PrintEventWithArguments("LuaEvents.SetCityCiv", ...)
end

LuaEvents.SetCityCiv.Add(SetCityCiv)

function SetKickPlayer(...)
    PrintEventWithArguments("LuaEvents.SetKickPlayer", ...)
end

LuaEvents.SetKickPlayer.Add(SetKickPlayer)

function ShowEndGame(...)
    PrintEventWithArguments("LuaEvents.ShowEndGame", ...)
end

LuaEvents.ShowEndGame.Add(ShowEndGame)

function ShowEnemyCityDetails(...)
    PrintEventWithArguments("LuaEvents.ShowEnemyCityDetails", ...)
end

LuaEvents.ShowEnemyCityDetails.Add(ShowEnemyCityDetails)

function StagingRoom_EnsureHostGame(...)
    PrintEventWithArguments("LuaEvents.StagingRoom_EnsureHostGame", ...)
end

LuaEvents.StagingRoom_EnsureHostGame.Add(StagingRoom_EnsureHostGame)

function StagingRoom_SetPlayerID(...)
    PrintEventWithArguments("LuaEvents.StagingRoom_SetPlayerID", ...)
end

LuaEvents.StagingRoom_SetPlayerID.Add(StagingRoom_SetPlayerID)

function StartCrossPlay(...)
    PrintEventWithArguments("LuaEvents.StartCrossPlay", ...)
end

LuaEvents.StartCrossPlay.Add(StartCrossPlay)

function StartKickVote(...)
    PrintEventWithArguments("LuaEvents.StartKickVote", ...)
end

LuaEvents.StartKickVote.Add(StartKickVote)

function StateTransition_SignalRaised(...)
    PrintEventWithArguments("LuaEvents.StateTransition_SignalRaised", ...)
end

LuaEvents.StateTransition_SignalRaised.Add(StateTransition_SignalRaised)

function StrategicView_MapPlacement_ClearDistrictPlacementShadowHexes(...)
    PrintEventWithArguments("LuaEvents.StrategicView_MapPlacement_ClearDistrictPlacementShadowHexes", ...)
end

LuaEvents.StrategicView_MapPlacement_ClearDistrictPlacementShadowHexes.Add(StrategicView_MapPlacement_ClearDistrictPlacementShadowHexes)

function SwitchLayoutPopup_OpenSwitchLayoutPopup(...)
    PrintEventWithArguments("LuaEvents.SwitchLayoutPopup_OpenSwitchLayoutPopup", ...)
end

LuaEvents.SwitchLayoutPopup_OpenSwitchLayoutPopup.Add(SwitchLayoutPopup_OpenSwitchLayoutPopup)

function TechCivicCompletedPopup_GovernmentOpenGovernments(...)
    PrintEventWithArguments("LuaEvents.TechCivicCompletedPopup_GovernmentOpenGovernments", ...)
end

LuaEvents.TechCivicCompletedPopup_GovernmentOpenGovernments.Add(TechCivicCompletedPopup_GovernmentOpenGovernments)

function TechCivicCompletedPopup_GovernmentOpenPolicies(...)
    PrintEventWithArguments("LuaEvents.TechCivicCompletedPopup_GovernmentOpenPolicies", ...)
end

LuaEvents.TechCivicCompletedPopup_GovernmentOpenPolicies.Add(TechCivicCompletedPopup_GovernmentOpenPolicies)

function TechTree_OpenTechTree(...)
    PrintEventWithArguments("LuaEvents.TechTree_OpenTechTree", ...)
end

LuaEvents.TechTree_OpenTechTree.Add(TechTree_OpenTechTree)

function ToggleCivilopedia(...)
    PrintEventWithArguments("LuaEvents.ToggleCivilopedia", ...)
end

LuaEvents.ToggleCivilopedia.Add(ToggleCivilopedia)

function TopPanel_CloseReportsScreen(...)
    PrintEventWithArguments("LuaEvents.TopPanel_CloseReportsScreen", ...)
end

LuaEvents.TopPanel_CloseReportsScreen.Add(TopPanel_CloseReportsScreen)

function TopPanel_OpenDiplomacyActionView(...)
    PrintEventWithArguments("LuaEvents.TopPanel_OpenDiplomacyActionView", ...)
end

LuaEvents.TopPanel_OpenDiplomacyActionView.Add(TopPanel_OpenDiplomacyActionView)

function TopPanel_OpenReportsScreen(...)
    PrintEventWithArguments("LuaEvents.TopPanel_OpenReportsScreen", ...)
end

LuaEvents.TopPanel_OpenReportsScreen.Add(TopPanel_OpenReportsScreen)

function TradeOverview_SelectRouteFromOverview(...)
    PrintEventWithArguments("LuaEvents.TradeOverview_SelectRouteFromOverview", ...)
end

LuaEvents.TradeOverview_SelectRouteFromOverview.Add(TradeOverview_SelectRouteFromOverview)

function TradeRouteChooser_Close(...)
    PrintEventWithArguments("LuaEvents.TradeRouteChooser_Close", ...)
end

LuaEvents.TradeRouteChooser_Close.Add(TradeRouteChooser_Close)

function TradeRouteChooser_Open(...)
    PrintEventWithArguments("LuaEvents.TradeRouteChooser_Open", ...)
end

LuaEvents.TradeRouteChooser_Open.Add(TradeRouteChooser_Open)

function TradeRouteChooser_ReOpen(...)
    PrintEventWithArguments("LuaEvents.TradeRouteChooser_ReOpen", ...)
end

LuaEvents.TradeRouteChooser_ReOpen.Add(TradeRouteChooser_ReOpen)

function TradeRouteChooser_RouteConsidered(...)
    PrintEventWithArguments("LuaEvents.TradeRouteChooser_RouteConsidered", ...)
end

LuaEvents.TradeRouteChooser_RouteConsidered.Add(TradeRouteChooser_RouteConsidered)

function TunerEnterDebugMode(...)
    PrintEventWithArguments("LuaEvents.TunerEnterDebugMode", ...)
end

LuaEvents.TunerEnterDebugMode.Add(TunerEnterDebugMode)

function TunerExitDebugMode(...)
    PrintEventWithArguments("LuaEvents.TunerExitDebugMode", ...)
end

LuaEvents.TunerExitDebugMode.Add(TunerExitDebugMode)

function TunerMapLButtonUp(...)
    PrintEventWithArguments("LuaEvents.TunerMapLButtonUp", ...)
end

LuaEvents.TunerMapLButtonUp.Add(TunerMapLButtonUp)

function TunerMapRButtonDown(...)
    PrintEventWithArguments("LuaEvents.TunerMapRButtonDown", ...)
end

LuaEvents.TunerMapRButtonDown.Add(TunerMapRButtonDown)

function TurnBlockerChooseProduction(...)
    PrintEventWithArguments("LuaEvents.TurnBlockerChooseProduction", ...)
end

LuaEvents.TurnBlockerChooseProduction.Add(TurnBlockerChooseProduction)

function TutorialGoals_Hiding(...)
    PrintEventWithArguments("LuaEvents.TutorialGoals_Hiding", ...)
end

LuaEvents.TutorialGoals_Hiding.Add(TutorialGoals_Hiding)

function TutorialGoals_Showing(...)
    PrintEventWithArguments("LuaEvents.TutorialGoals_Showing", ...)
end

LuaEvents.TutorialGoals_Showing.Add(TutorialGoals_Showing)

function TutorialUIRoot_AdvisorLower(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_AdvisorLower", ...)
end

LuaEvents.TutorialUIRoot_AdvisorLower.Add(TutorialUIRoot_AdvisorLower)

function TutorialUIRoot_AdvisorRaise(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_AdvisorRaise", ...)
end

LuaEvents.TutorialUIRoot_AdvisorRaise.Add(TutorialUIRoot_AdvisorRaise)

function TutorialUIRoot_CloseGoals(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_CloseGoals", ...)
end

LuaEvents.TutorialUIRoot_CloseGoals.Add(TutorialUIRoot_CloseGoals)

function TutorialUIRoot_DisableActionForAll(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_DisableActionForAll", ...)
end

LuaEvents.TutorialUIRoot_DisableActionForAll.Add(TutorialUIRoot_DisableActionForAll)

function TutorialUIRoot_DisableActions(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_DisableActions", ...)
end

LuaEvents.TutorialUIRoot_DisableActions.Add(TutorialUIRoot_DisableActions)

function TutorialUIRoot_DisableSettleHintLens(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_DisableSettleHintLens", ...)
end

LuaEvents.TutorialUIRoot_DisableSettleHintLens.Add(TutorialUIRoot_DisableSettleHintLens)

function TutorialUIRoot_DisableTechAndCivicPopups(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_DisableTechAndCivicPopups", ...)
end

LuaEvents.TutorialUIRoot_DisableTechAndCivicPopups.Add(TutorialUIRoot_DisableTechAndCivicPopups)

function TutorialUIRoot_EnableActionForAll(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_EnableActionForAll", ...)
end

LuaEvents.TutorialUIRoot_EnableActionForAll.Add(TutorialUIRoot_EnableActionForAll)

function TutorialUIRoot_EnableActions(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_EnableActions", ...)
end

LuaEvents.TutorialUIRoot_EnableActions.Add(TutorialUIRoot_EnableActions)

function TutorialUIRoot_EnableTechAndCivicPopups(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_EnableTechAndCivicPopups", ...)
end

LuaEvents.TutorialUIRoot_EnableTechAndCivicPopups.Add(TutorialUIRoot_EnableTechAndCivicPopups)

function TutorialUIRoot_FilterKeysActive(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_FilterKeysActive", ...)
end

LuaEvents.TutorialUIRoot_FilterKeysActive.Add(TutorialUIRoot_FilterKeysActive)

function TutorialUIRoot_FilterKeysDisabled(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_FilterKeysDisabled", ...)
end

LuaEvents.TutorialUIRoot_FilterKeysDisabled.Add(TutorialUIRoot_FilterKeysDisabled)

function TutorialUIRoot_GoalAdd(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_GoalAdd", ...)
end

LuaEvents.TutorialUIRoot_GoalAdd.Add(TutorialUIRoot_GoalAdd)

function TutorialUIRoot_GoalAutoRemove(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_GoalAutoRemove", ...)
end

LuaEvents.TutorialUIRoot_GoalAutoRemove.Add(TutorialUIRoot_GoalAutoRemove)

function TutorialUIRoot_GoalMarkComplete(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_GoalMarkComplete", ...)
end

LuaEvents.TutorialUIRoot_GoalMarkComplete.Add(TutorialUIRoot_GoalMarkComplete)

function TutorialUIRoot_GoalRemove(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_GoalRemove", ...)
end

LuaEvents.TutorialUIRoot_GoalRemove.Add(TutorialUIRoot_GoalRemove)

function TutorialUIRoot_GoalsLoadFromDisk(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_GoalsLoadFromDisk", ...)
end

LuaEvents.TutorialUIRoot_GoalsLoadFromDisk.Add(TutorialUIRoot_GoalsLoadFromDisk)

function TutorialUIRoot_HideWorldPointer(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_HideWorldPointer", ...)
end

LuaEvents.TutorialUIRoot_HideWorldPointer.Add(TutorialUIRoot_HideWorldPointer)

function TutorialUIRoot_OpenGoals(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_OpenGoals", ...)
end

LuaEvents.TutorialUIRoot_OpenGoals.Add(TutorialUIRoot_OpenGoals)

function TutorialUIRoot_ShowWorldPointer(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_ShowWorldPointer", ...)
end

LuaEvents.TutorialUIRoot_ShowWorldPointer.Add(TutorialUIRoot_ShowWorldPointer)

function TutorialUIRoot_SimpleInGameMenu(...)
    PrintEventWithArguments("LuaEvents.TutorialUIRoot_SimpleInGameMenu", ...)
end

LuaEvents.TutorialUIRoot_SimpleInGameMenu.Add(TutorialUIRoot_SimpleInGameMenu)

function Tutorial_AddUnitHexRestriction(...)
    PrintEventWithArguments("LuaEvents.Tutorial_AddUnitHexRestriction", ...)
end

LuaEvents.Tutorial_AddUnitHexRestriction.Add(Tutorial_AddUnitHexRestriction)

function Tutorial_AddUnitMoveRestriction(...)
    PrintEventWithArguments("LuaEvents.Tutorial_AddUnitMoveRestriction", ...)
end

LuaEvents.Tutorial_AddUnitMoveRestriction.Add(Tutorial_AddUnitMoveRestriction)

function Tutorial_CityPanelOpen(...)
    PrintEventWithArguments("LuaEvents.Tutorial_CityPanelOpen", ...)
end

LuaEvents.Tutorial_CityPanelOpen.Add(Tutorial_CityPanelOpen)

function Tutorial_ClearAllHexMoveRestrictions(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ClearAllHexMoveRestrictions", ...)
end

LuaEvents.Tutorial_ClearAllHexMoveRestrictions.Add(Tutorial_ClearAllHexMoveRestrictions)

function Tutorial_CloseAllLaunchBarScreens(...)
    PrintEventWithArguments("LuaEvents.Tutorial_CloseAllLaunchBarScreens", ...)
end

LuaEvents.Tutorial_CloseAllLaunchBarScreens.Add(Tutorial_CloseAllLaunchBarScreens)

function Tutorial_CloseAllPartialScreens(...)
    PrintEventWithArguments("LuaEvents.Tutorial_CloseAllPartialScreens", ...)
end

LuaEvents.Tutorial_CloseAllPartialScreens.Add(Tutorial_CloseAllPartialScreens)

function Tutorial_ConstrainMovement(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ConstrainMovement", ...)
end

LuaEvents.Tutorial_ConstrainMovement.Add(Tutorial_ConstrainMovement)

function Tutorial_ContextDisableItems(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ContextDisableItems", ...)
end

LuaEvents.Tutorial_ContextDisableItems.Add(Tutorial_ContextDisableItems)

function Tutorial_DisableMapCancel(...)
    PrintEventWithArguments("LuaEvents.Tutorial_DisableMapCancel", ...)
end

LuaEvents.Tutorial_DisableMapCancel.Add(Tutorial_DisableMapCancel)

function Tutorial_DisableMapDrag(...)
    PrintEventWithArguments("LuaEvents.Tutorial_DisableMapDrag", ...)
end

LuaEvents.Tutorial_DisableMapDrag.Add(Tutorial_DisableMapDrag)

function Tutorial_DisableMapSelect(...)
    PrintEventWithArguments("LuaEvents.Tutorial_DisableMapSelect", ...)
end

LuaEvents.Tutorial_DisableMapSelect.Add(Tutorial_DisableMapSelect)

function Tutorial_EndTutorialRestrictions(...)
    PrintEventWithArguments("LuaEvents.Tutorial_EndTutorialRestrictions", ...)
end

LuaEvents.Tutorial_EndTutorialRestrictions.Add(Tutorial_EndTutorialRestrictions)

function Tutorial_ForceHideWorldTracker(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ForceHideWorldTracker", ...)
end

LuaEvents.Tutorial_ForceHideWorldTracker.Add(Tutorial_ForceHideWorldTracker)

function Tutorial_HideYieldIcons(...)
    PrintEventWithArguments("LuaEvents.Tutorial_HideYieldIcons", ...)
end

LuaEvents.Tutorial_HideYieldIcons.Add(Tutorial_HideYieldIcons)

function Tutorial_PlotToolTipsOff(...)
    PrintEventWithArguments("LuaEvents.Tutorial_PlotToolTipsOff", ...)
end

LuaEvents.Tutorial_PlotToolTipsOff.Add(Tutorial_PlotToolTipsOff)

function Tutorial_PlotToolTipsOn(...)
    PrintEventWithArguments("LuaEvents.Tutorial_PlotToolTipsOn", ...)
end

LuaEvents.Tutorial_PlotToolTipsOn.Add(Tutorial_PlotToolTipsOn)

function Tutorial_ProductionOpen(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ProductionOpen", ...)
end

LuaEvents.Tutorial_ProductionOpen.Add(Tutorial_ProductionOpen)

function Tutorial_RemoveUnitHexRestriction(...)
    PrintEventWithArguments("LuaEvents.Tutorial_RemoveUnitHexRestriction", ...)
end

LuaEvents.Tutorial_RemoveUnitHexRestriction.Add(Tutorial_RemoveUnitHexRestriction)

function Tutorial_RemoveUnitMoveRestrictions(...)
    PrintEventWithArguments("LuaEvents.Tutorial_RemoveUnitMoveRestrictions", ...)
end

LuaEvents.Tutorial_RemoveUnitMoveRestrictions.Add(Tutorial_RemoveUnitMoveRestrictions)

function Tutorial_ResearchOpen(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ResearchOpen", ...)
end

LuaEvents.Tutorial_ResearchOpen.Add(Tutorial_ResearchOpen)

function Tutorial_RestoreWorldTracker(...)
    PrintEventWithArguments("LuaEvents.Tutorial_RestoreWorldTracker", ...)
end

LuaEvents.Tutorial_RestoreWorldTracker.Add(Tutorial_RestoreWorldTracker)

function Tutorial_ShowYieldIcons(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ShowYieldIcons", ...)
end

LuaEvents.Tutorial_ShowYieldIcons.Add(Tutorial_ShowYieldIcons)

function Tutorial_SlowNextTurnEnable(...)
    PrintEventWithArguments("LuaEvents.Tutorial_SlowNextTurnEnable", ...)
end

LuaEvents.Tutorial_SlowNextTurnEnable.Add(Tutorial_SlowNextTurnEnable)

function Tutorial_SwitchToWorldView(...)
    PrintEventWithArguments("LuaEvents.Tutorial_SwitchToWorldView", ...)
end

LuaEvents.Tutorial_SwitchToWorldView.Add(Tutorial_SwitchToWorldView)

function Tutorial_TechTreeScrollToNode(...)
    PrintEventWithArguments("LuaEvents.Tutorial_TechTreeScrollToNode", ...)
end

LuaEvents.Tutorial_TechTreeScrollToNode.Add(Tutorial_TechTreeScrollToNode)

function Tutorial_ToggleInGameOptionsMenu(...)
    PrintEventWithArguments("LuaEvents.Tutorial_ToggleInGameOptionsMenu", ...)
end

LuaEvents.Tutorial_ToggleInGameOptionsMenu.Add(Tutorial_ToggleInGameOptionsMenu)

function Tutorial_TutorialEndHideBulkUI(...)
    PrintEventWithArguments("LuaEvents.Tutorial_TutorialEndHideBulkUI", ...)
end

LuaEvents.Tutorial_TutorialEndHideBulkUI.Add(Tutorial_TutorialEndHideBulkUI)

function UIDebugModeEntered(...)
    PrintEventWithArguments("LuaEvents.UIDebugModeEntered", ...)
end

LuaEvents.UIDebugModeEntered.Add(UIDebugModeEntered)

function UIDebugModeExited(...)
    PrintEventWithArguments("LuaEvents.UIDebugModeExited", ...)
end

LuaEvents.UIDebugModeExited.Add(UIDebugModeExited)

function UnitPanel_CancelMission(...)
    PrintEventWithArguments("LuaEvents.UnitPanel_CancelMission", ...)
end

LuaEvents.UnitPanel_CancelMission.Add(UnitPanel_CancelMission)

function UnitPanel_CivRoyaleScenarioShowUnitFlagCombatPreview(...)
    PrintEventWithArguments("LuaEvents.UnitPanel_CivRoyaleScenarioShowUnitFlagCombatPreview", ...)
end

LuaEvents.UnitPanel_CivRoyaleScenarioShowUnitFlagCombatPreview.Add(UnitPanel_CivRoyaleScenarioShowUnitFlagCombatPreview)

function UnitPanel_PromoteUnit(...)
    PrintEventWithArguments("LuaEvents.UnitPanel_PromoteUnit", ...)
end

LuaEvents.UnitPanel_PromoteUnit.Add(UnitPanel_PromoteUnit)

function UpdateFiraxisLiveState(...)
    PrintEventWithArguments("LuaEvents.UpdateFiraxisLiveState", ...)
end

LuaEvents.UpdateFiraxisLiveState.Add(UpdateFiraxisLiveState)

function WonderBuiltPopup_Closed(...)
    PrintEventWithArguments("LuaEvents.WonderBuiltPopup_Closed", ...)
end

LuaEvents.WonderBuiltPopup_Closed.Add(WonderBuiltPopup_Closed)

function WonderBuiltPopup_Shown(...)
    PrintEventWithArguments("LuaEvents.WonderBuiltPopup_Shown", ...)
end

LuaEvents.WonderBuiltPopup_Shown.Add(WonderBuiltPopup_Shown)

function WorldBuilderLaunchBar_OpenInGameMenu(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderLaunchBar_OpenInGameMenu", ...)
end

LuaEvents.WorldBuilderLaunchBar_OpenInGameMenu.Add(WorldBuilderLaunchBar_OpenInGameMenu)

function WorldBuilderLaunchBar_OpenMapEditor(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderLaunchBar_OpenMapEditor", ...)
end

LuaEvents.WorldBuilderLaunchBar_OpenMapEditor.Add(WorldBuilderLaunchBar_OpenMapEditor)

function WorldBuilderLaunchBar_OpenPlayerEditor(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderLaunchBar_OpenPlayerEditor", ...)
end

LuaEvents.WorldBuilderLaunchBar_OpenPlayerEditor.Add(WorldBuilderLaunchBar_OpenPlayerEditor)

function WorldBuilderMapTools_SetTabHeader(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderMapTools_SetTabHeader", ...)
end

LuaEvents.WorldBuilderMapTools_SetTabHeader.Add(WorldBuilderMapTools_SetTabHeader)

function WorldBuilderModeChangeRequest(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderModeChangeRequest", ...)
end

LuaEvents.WorldBuilderModeChangeRequest.Add(WorldBuilderModeChangeRequest)

function WorldBuilderRiverHighlight(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderRiverHighlight", ...)
end

LuaEvents.WorldBuilderRiverHighlight.Add(WorldBuilderRiverHighlight)

function WorldBuilderToolsPalette_ChangeTool(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderToolsPalette_ChangeTool", ...)
end

LuaEvents.WorldBuilderToolsPalette_ChangeTool.Add(WorldBuilderToolsPalette_ChangeTool)

function WorldBuilderToolsPalette_SetTabHeader(...)
    PrintEventWithArguments("LuaEvents.WorldBuilderToolsPalette_SetTabHeader", ...)
end

LuaEvents.WorldBuilderToolsPalette_SetTabHeader.Add(WorldBuilderToolsPalette_SetTabHeader)

function WorldBuilder_ContinentTypeEdited(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_ContinentTypeEdited", ...)
end

LuaEvents.WorldBuilder_ContinentTypeEdited.Add(WorldBuilder_ContinentTypeEdited)

function WorldBuilder_ExitFSMap(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_ExitFSMap", ...)
end

LuaEvents.WorldBuilder_ExitFSMap.Add(WorldBuilder_ExitFSMap)

function WorldBuilder_ModeChanged(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_ModeChanged", ...)
end

LuaEvents.WorldBuilder_ModeChanged.Add(WorldBuilder_ModeChanged)

function WorldBuilder_PaintOpCompleted(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PaintOpCompleted", ...)
end

LuaEvents.WorldBuilder_PaintOpCompleted.Add(WorldBuilder_PaintOpCompleted)

function WorldBuilder_PlayerAdded(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PlayerAdded", ...)
end

LuaEvents.WorldBuilder_PlayerAdded.Add(WorldBuilder_PlayerAdded)

function WorldBuilder_PlayerCivicEdited(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PlayerCivicEdited", ...)
end

LuaEvents.WorldBuilder_PlayerCivicEdited.Add(WorldBuilder_PlayerCivicEdited)

function WorldBuilder_PlayerEdited(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PlayerEdited", ...)
end

LuaEvents.WorldBuilder_PlayerEdited.Add(WorldBuilder_PlayerEdited)

function WorldBuilder_PlayerRemoved(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PlayerRemoved", ...)
end

LuaEvents.WorldBuilder_PlayerRemoved.Add(WorldBuilder_PlayerRemoved)

function WorldBuilder_PlayerTechEdited(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_PlayerTechEdited", ...)
end

LuaEvents.WorldBuilder_PlayerTechEdited.Add(WorldBuilder_PlayerTechEdited)

function WorldBuilder_SetPlacementStatus(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_SetPlacementStatus", ...)
end

LuaEvents.WorldBuilder_SetPlacementStatus.Add(WorldBuilder_SetPlacementStatus)

function WorldBuilder_ShowMapEditor(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_ShowMapEditor", ...)
end

LuaEvents.WorldBuilder_ShowMapEditor.Add(WorldBuilder_ShowMapEditor)

function WorldBuilder_ShowPlayerEditor(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_ShowPlayerEditor", ...)
end

LuaEvents.WorldBuilder_ShowPlayerEditor.Add(WorldBuilder_ShowPlayerEditor)

function WorldBuilder_StartPositionChanged(...)
    PrintEventWithArguments("LuaEvents.WorldBuilder_StartPositionChanged", ...)
end

LuaEvents.WorldBuilder_StartPositionChanged.Add(WorldBuilder_StartPositionChanged)

function WorldCongressBetweenTurns_ResumeCongress(...)
    PrintEventWithArguments("LuaEvents.WorldCongressBetweenTurns_ResumeCongress", ...)
end

LuaEvents.WorldCongressBetweenTurns_ResumeCongress.Add(WorldCongressBetweenTurns_ResumeCongress)

function WorldCongressIntro_ShowWorldCongress(...)
    PrintEventWithArguments("LuaEvents.WorldCongressIntro_ShowWorldCongress", ...)
end

LuaEvents.WorldCongressIntro_ShowWorldCongress.Add(WorldCongressIntro_ShowWorldCongress)

function WorldCongressPopup_DismissSpecialSessionNotification(...)
    PrintEventWithArguments("LuaEvents.WorldCongressPopup_DismissSpecialSessionNotification", ...)
end

LuaEvents.WorldCongressPopup_DismissSpecialSessionNotification.Add(WorldCongressPopup_DismissSpecialSessionNotification)

function WorldCongressPopup_HideWorldCongressBetweenTurns(...)
    PrintEventWithArguments("LuaEvents.WorldCongressPopup_HideWorldCongressBetweenTurns", ...)
end

LuaEvents.WorldCongressPopup_HideWorldCongressBetweenTurns.Add(WorldCongressPopup_HideWorldCongressBetweenTurns)

function WorldCongressPopup_OnSpecialSessionNotificationAdded(...)
    PrintEventWithArguments("LuaEvents.WorldCongressPopup_OnSpecialSessionNotificationAdded", ...)
end

LuaEvents.WorldCongressPopup_OnSpecialSessionNotificationAdded.Add(WorldCongressPopup_OnSpecialSessionNotificationAdded)

function WorldCongressPopup_OnSpecialSessionNotificationDismissed(...)
    PrintEventWithArguments("LuaEvents.WorldCongressPopup_OnSpecialSessionNotificationDismissed", ...)
end

LuaEvents.WorldCongressPopup_OnSpecialSessionNotificationDismissed.Add(WorldCongressPopup_OnSpecialSessionNotificationDismissed)

function WorldCongress_OpenDiplomacyActionView(...)
    PrintEventWithArguments("LuaEvents.WorldCongress_OpenDiplomacyActionView", ...)
end

LuaEvents.WorldCongress_OpenDiplomacyActionView.Add(WorldCongress_OpenDiplomacyActionView)

function WorldCongress_OpenDiplomacyActionViewLite(...)
    PrintEventWithArguments("LuaEvents.WorldCongress_OpenDiplomacyActionViewLite", ...)
end

LuaEvents.WorldCongress_OpenDiplomacyActionViewLite.Add(WorldCongress_OpenDiplomacyActionViewLite)

function WorldCongress_ShowEmergency(...)
    PrintEventWithArguments("LuaEvents.WorldCongress_ShowEmergency", ...)
end

LuaEvents.WorldCongress_ShowEmergency.Add(WorldCongress_ShowEmergency)

function WorldCrisisTracker_EmergencyClicked(...)
    PrintEventWithArguments("LuaEvents.WorldCrisisTracker_EmergencyClicked", ...)
end

LuaEvents.WorldCrisisTracker_EmergencyClicked.Add(WorldCrisisTracker_EmergencyClicked)

function WorldInput_ConfirmWarDialog(...)
    PrintEventWithArguments("LuaEvents.WorldInput_ConfirmWarDialog", ...)
end

LuaEvents.WorldInput_ConfirmWarDialog.Add(WorldInput_ConfirmWarDialog)

function WorldInput_TouchPlotTooltipHide(...)
    PrintEventWithArguments("LuaEvents.WorldInput_TouchPlotTooltipHide", ...)
end

LuaEvents.WorldInput_TouchPlotTooltipHide.Add(WorldInput_TouchPlotTooltipHide)

function WorldInput_TouchPlotTooltipShow(...)
    PrintEventWithArguments("LuaEvents.WorldInput_TouchPlotTooltipShow", ...)
end

LuaEvents.WorldInput_TouchPlotTooltipShow.Add(WorldInput_TouchPlotTooltipShow)

function WorldInput_WBMouseOverPlot(...)
    PrintEventWithArguments("LuaEvents.WorldInput_WBMouseOverPlot", ...)
end

LuaEvents.WorldInput_WBMouseOverPlot.Add(WorldInput_WBMouseOverPlot)

function WorldInput_WBSelectPlot(...)
    PrintEventWithArguments("LuaEvents.WorldInput_WBSelectPlot", ...)
end

LuaEvents.WorldInput_WBSelectPlot.Add(WorldInput_WBSelectPlot)

function WorldRankings_Close(...)
    PrintEventWithArguments("LuaEvents.WorldRankings_Close", ...)
end

LuaEvents.WorldRankings_Close.Add(WorldRankings_Close)

function WorldRankings_CloseCityStates(...)
    PrintEventWithArguments("LuaEvents.WorldRankings_CloseCityStates", ...)
end

LuaEvents.WorldRankings_CloseCityStates.Add(WorldRankings_CloseCityStates)

function WorldTracker_OnChatShown(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_OnChatShown", ...)
end

LuaEvents.WorldTracker_OnChatShown.Add(WorldTracker_OnChatShown)

function WorldTracker_OnSetMinimapCollapsed(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_OnSetMinimapCollapsed", ...)
end

LuaEvents.WorldTracker_OnSetMinimapCollapsed.Add(WorldTracker_OnSetMinimapCollapsed)

function WorldTracker_OpenChooseCivic(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_OpenChooseCivic", ...)
end

LuaEvents.WorldTracker_OpenChooseCivic.Add(WorldTracker_OpenChooseCivic)

function WorldTracker_OpenChooseResearch(...)
    PrintEventWithArguments("LuaEvents.WorldTracker_OpenChooseResearch", ...)
end

LuaEvents.WorldTracker_OpenChooseResearch.Add(WorldTracker_OpenChooseResearch)

print("=== Event Testing (UI) Loaded ===")
