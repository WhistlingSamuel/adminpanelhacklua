--==============================================================
-- CONNECTEYES AUTO FOOTBALL PLAYER V50
-- COMPLETE LOCAL SCRIPT
--
-- V50 IMPROVEMENTS:
--   1. DETECTS AIRBORNE BALLS EARLIER AND PREDICTS THE PLAYER / BALL MEETING POINT.
--   2. JUMP DECISION USES RELATIVE TRAJECTORY, NOT A STRICT CLOSING-DOT GATE.
--   3. USES A LONGER AERIAL LOOKAHEAD AND A WIDER REALISTIC JUMP REACH WINDOW.
--   4. SHOT SELECTION SAMPLES MORE GOAL ANGLES AND SCORES CLEARANCE / POST MARGINS.
--   5. SHOT LANES ACCOUNT FOR OPPONENT MOVEMENT AND BALL RADIUS.
--   6. RETAINS TEAMMATE PASS RECEPTION, WALL ROUTING AND GOALKEEPER LOGIC.
--
-- MOVEMENT:
--   WalkSpeed 23.
--   Normal Humanoid movement.
--   Normal Humanoid jumping.
--   No character CFrame teleporting.
--   No Humanoid:MoveTo().
--   No ball CFrame / velocity / impulse manipulation.
--
--==============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

--==============================================================
-- CLEANUP
--==============================================================

for version = 29, 50 do
    for _, suffix in ipairs({
        "Think",
        "Move",
        "Status",
        "Input",
        "Character",
    }) do
        local key = "ConnectEyesFootballV" .. version .. suffix
        local connection = _G[key]

        if connection then
            pcall(function()
                connection:Disconnect()
            end)

            _G[key] = nil
        end
    end

    pcall(function()
        RunService:UnbindFromRenderStep(
            "ConnectEyesFootballV" .. version .. "Movement"
        )
    end)

    local gui = PlayerGui:FindFirstChild(
        "ConnectEyesFootballV" .. version
    )

    if gui then
        gui:Destroy()
    end

    local markers = Workspace:FindFirstChild(
        "ConnectEyesFootballV" .. version .. "Markers"
    )

    if markers then
        markers:Destroy()
    end
end

--==============================================================
-- CONFIGURATION
--==============================================================

local CONFIG = {
    VERSION = 50,

    GUI_NAME = "ConnectEyesFootballV50",
    MARKER_NAME = "ConnectEyesFootballV50Markers",

    FIELD_NAME = "FootballField",
    PITCH_NAME = "Pitch",
    BALL_NAME = "SoccerBall",
    WALLS_NAME = "Walls",

    FIELD_CENTER = Vector3.new(-214.65, 6.3, 96.2),
    FIELD_HALF_X = 98,
    FIELD_HALF_Z = 69,

    GOAL_A_FALLBACK = Vector3.new(-318.6, 6.3, 95.5),
    GOAL_B_FALLBACK = Vector3.new(-110.7, 6.3, 96.9),

    WALK_SPEED = 23,
    APPROACH_SPEED = 17,
    KEEPER_TRACK_SPEED = 18,
    FINAL_APPROACH_DISTANCE = 4.5,

    THINK_INTERVAL = 0.025,
    PLAYER_SCAN_INTERVAL = 0.14,
    WALL_SCAN_INTERVAL = 0.45,
    GOAL_SCAN_INTERVAL = 1,

    -- Ball prediction
    PREDICTION_STEP = 0.025,
    PREDICTION_TIME = 2.2,
    ROLLING_DRAG = 0.985,

    -- Reachability
    PLAYER_SPEED_FACTOR = 0.91,
    REACH_START_DELAY = 0.07,
    REACH_ALLOWANCE = 0.16,

    INTERCEPT_MAX_TIME = 1.35,
    INTERCEPT_STEP = 0.03,

    -- Teammate-pass reception
    PASS_MIN_SPEED = 4,
    PASS_MAX_TIME = 1.5,
    PASS_STEP = 0.035,
    PASS_TEAMMATE_RADIUS = 38,
    PASS_INTERCEPT_RADIUS = 5.5,

    -- Field approach
    BEHIND_BALL_DISTANCE = 3.5,
    BEHIND_BALL_REACHED = 2.7,

    DEFENSIVE_CLEARANCE_DEPTH = 43,
    DEFENSIVE_SIDE_STEP = 4.5,
    DEFENSIVE_DRIVE_DISTANCE = 7,

    ATTACK_DRIVE_DISTANCE = 6.5,
    ATTACK_SIDE_STEP = 3.8,

    -- Goalkeeper claim area
    -- Measured from the detected field-facing edge of the goal.
    KEEPER_GUARD_DEPTH = 3.8,
    KEEPER_MIN_DEPTH = 2.8,
    KEEPER_MAX_LATERAL = 10,

    KEEPER_CLAIM_DEPTH = 34,
    KEEPER_CLAIM_LATERAL = 19,
    KEEPER_CLAIM_DISTANCE = 38,

    KEEPER_BEHIND_DISTANCE = 3.3,
    KEEPER_BEHIND_REACHED = 2.8,
    KEEPER_CLEAR_DISTANCE = 7,

    KEEPER_CLAIM_SPEED_FACTOR = 0.95,

    -- Goalkeeper shot prediction
    KEEPER_PREDICTION_TIME = 2.5,
    KEEPER_CROSSING_MARGIN = 0.38,

    KEEPER_SAVE_DEPTH = 2.8,
    KEEPER_SAVE_REACH_MARGIN = 0.42,
    KEEPER_REACH_MARGIN = 0.24,

    KEEPER_CLOSE_CHALLENGE_DISTANCE = 17,
    KEEPER_CLOSE_CHALLENGE_DEPTH = 36,

    KEEPER_FACE_RESPONSIVENESS = 65,
    KEEPER_FACE_MAX_TORQUE = 1000000,

    KEEPER_TRACK_DISTANCE = 65,
    KEEPER_RELEASE_DISTANCE = 76,

    -- Goal shooting
    GOAL_CANDIDATES = 31,
    GOAL_MOUTH_HALF_WIDTH = 8.5,
    GOAL_POST_CLEARANCE = 1.9,
    GOAL_SHOT_HEIGHT = 1.1,

    SHOT_LINE_HEIGHT = 1.4,
    SHOT_LINE_THICKNESS = 0.12,
    SHOT_LINE_MAX_DISTANCE = 150,

    OPPONENT_LANE_DISTANCE = 4.2,

    -- Walls
    WALL_CLEARANCE = 2,
    WALL_CORNER_MARGIN = 3,
    WALL_HEIGHT = 2.5,

    -- Jump
    JUMP_ENABLED = true,
    JUMP_COOLDOWN = 0.38,
    JUMP_LOOKAHEAD = 1.45,
    JUMP_STEP = 0.025,

    JUMP_HORIZONTAL_DISTANCE = 6.2,
    JUMP_MIN_HEIGHT = 0.85,
    JUMP_MAX_HEIGHT = 9.2,

    KEEPER_JUMP_DISTANCE = 6.2,

    -- GUI
    GUI_WIDTH = 225,
    GUI_HEIGHT = 286,
}

--==============================================================
-- STATE
--==============================================================

local State = {
    Active = false,

    Mode = "AUTO",
    Role = "FIELD",
    AttackGoal = "B",

    Character = nil,
    Humanoid = nil,
    Root = nil,
    Ball = nil,

    Controls = nil,

    Teammates = {},
    Opponents = {},
    Walls = {},

    GoalInfo = {
        A = nil,
        B = nil,
    },

    GoalDetected = {
        A = false,
        B = false,
    },

    Shot = {
        Clear = false,
        Target = nil,
        Direction = nil,
        Blocker = nil,
        Score = math.huge,
    },

    Target = nil,
    TargetReason = "NONE",
    Phase = "STOPPED",

    OurReachTime = math.huge,
    TeammateReachTime = math.huge,
    OpponentReachTime = math.huge,

    NearestOpponent = nil,
    NearestOpponentDistance = math.huge,

    KeeperTarget = nil,
    KeeperAction = "GUARDING",
    KeeperCanClaim = false,

    GoalThreat = nil,

    LastThink = 0,
    LastPlayerScan = 0,
    LastWallScan = 0,
    LastGoalScan = 0,
    LastJump = 0,
    LastJumpBallPosition = nil,
    LastJumpBallVelocity = nil,

    PassIntercept = nil,
    PasserName = nil,
    PassInterceptTime = nil,
    JumpReason = "WAITING FOR TRAJECTORY",

    FaceAttachment = nil,
    FaceAlign = nil,

    GUI = nil,
    StatusLabel = nil,

    MarkerFolder = nil,
    ShotLine = nil,
    PredictionLine = nil,

    GoalMarkers = {},

    Connections = {},
}

--==============================================================
-- GENERAL HELPERS
--==============================================================

local function Horizontal(v)
    return Vector3.new(v.X, 0, v.Z)
end

local function Unit(v)
    if v.Magnitude < 0.001 then
        return Vector3.zero
    end

    return v.Unit
end

local function Distance(a, b)
    return Horizontal(a - b).Magnitude
end

local function Lerp(a, b, alpha)
    return a + (b - a) * math.clamp(alpha, 0, 1)
end

local function AddConnection(connection)
    table.insert(State.Connections, connection)
    return connection
end

local function DisconnectAll()
    for _, connection in ipairs(State.Connections) do
        pcall(function()
            connection:Disconnect()
        end)
    end

    table.clear(State.Connections)
end

local function GetField()
    return Workspace:FindFirstChild(CONFIG.FIELD_NAME)
end

local function GetPitch()
    local field = GetField()
    return field and field:FindFirstChild(CONFIG.PITCH_NAME)
end

local function GetWallsGroup()
    local field = GetField()
    return field and field:FindFirstChild(CONFIG.WALLS_NAME)
end

local function GetBall()
    local field = GetField()

    if not field then
        return nil
    end

    local ball = field:FindFirstChild(CONFIG.BALL_NAME, true)

    if ball and ball:IsA("BasePart") then
        return ball
    end

    return nil
end

--==============================================================
-- GOAL DETECTION
--==============================================================

local function FindGoalObject(goalName)
    local pitch = GetPitch()
    local field = GetField()

    local roots = {}

    if pitch then
        table.insert(roots, pitch)
    end

    if field and field ~= pitch then
        table.insert(roots, field)
    end

    for _, root in ipairs(roots) do
        local found = root:FindFirstChild(goalName, true)

        if found then
            return found
        end
    end

    return nil
end

local function GetObjectBounds(object)
    if not object then
        return nil
    end

    if object:IsA("BasePart") then
        return object.Position, object.Size
    end

    local parts = {}

    for _, item in ipairs(object:GetDescendants()) do
        if item:IsA("BasePart") then
            table.insert(parts, item)
        end
    end

    if #parts == 0 then
        return nil
    end

    local minimum = Vector3.new(
        math.huge,
        math.huge,
        math.huge
    )

    local maximum = Vector3.new(
        -math.huge,
        -math.huge,
        -math.huge
    )

    for _, part in ipairs(parts) do
        local half = part.Size * 0.5

        for x = -1, 1, 2 do
            for y = -1, 1, 2 do
                for z = -1, 1, 2 do
                    local corner = part.CFrame:PointToWorldSpace(
                        Vector3.new(
                            half.X * x,
                            half.Y * y,
                            half.Z * z
                        )
                    )

                    minimum = Vector3.new(
                        math.min(minimum.X, corner.X),
                        math.min(minimum.Y, corner.Y),
                        math.min(minimum.Z, corner.Z)
                    )

                    maximum = Vector3.new(
                        math.max(maximum.X, corner.X),
                        math.max(maximum.Y, corner.Y),
                        math.max(maximum.Z, corner.Z)
                    )
                end
            end
        end
    end

    return (minimum + maximum) * 0.5, maximum - minimum
end

local function ScanGoals(force)
    local now = os.clock()

    if not force
        and now - State.LastGoalScan < CONFIG.GOAL_SCAN_INTERVAL
    then
        return
    end

    State.LastGoalScan = now

    local objectA = FindGoalObject("GoalA")
    local objectB = FindGoalObject("GoalB")

    local centreA, sizeA = GetObjectBounds(objectA)
    local centreB, sizeB = GetObjectBounds(objectB)

    State.GoalDetected.A = centreA ~= nil
    State.GoalDetected.B = centreB ~= nil

    State.GoalInfo.A = centreA and {
        Centre = Vector3.new(
            centreA.X,
            CONFIG.FIELD_CENTER.Y,
            centreA.Z
        ),
        Size = sizeA,
        Object = objectA,
    } or nil

    State.GoalInfo.B = centreB and {
        Centre = Vector3.new(
            centreB.X,
            CONFIG.FIELD_CENTER.Y,
            centreB.Z
        ),
        Size = sizeB,
        Object = objectB,
    } or nil
end

local function GetGoalCentre(name)
    local info = State.GoalInfo[name]

    if info then
        return info.Centre
    end

    if name == "A" then
        return CONFIG.GOAL_A_FALLBACK
    end

    return CONFIG.GOAL_B_FALLBACK
end

local function GetAttackGoal()
    return GetGoalCentre(State.AttackGoal)
end

local function GetOwnGoal()
    return GetGoalCentre(
        State.AttackGoal == "A" and "B" or "A"
    )
end

local function GetAttackDirection()
    return Unit(Horizontal(
        GetAttackGoal() - GetOwnGoal()
    ))
end

local function GetGoalSide()
    local direction = GetAttackDirection()

    return Vector3.new(
        -direction.Z,
        0,
        direction.X
    )
end

local function GetGoalHalfWidth(goalName)
    local info = State.GoalInfo[goalName]
    if not info or not info.Size then
        return CONFIG.GOAL_MOUTH_HALF_WIDTH
    end

    -- Project detected GoalA / GoalB assembly bounds onto the lateral axis.
    local side = GetGoalSide()
    local projectedWidth =
        math.abs(side.X) * info.Size.X
        + math.abs(side.Z) * info.Size.Z

    return math.clamp(projectedWidth * 0.5, 5, 20)
end

local function GetGoalFrontCentre(goalName)
    local centre = GetGoalCentre(goalName)
    local info = State.GoalInfo[goalName]
    if not info or not info.Size then
        return centre
    end

    -- GoalInfo.Centre is the assembly centre, not its field-facing edge.
    local direction = GetAttackDirection()
    local halfDepth =
        (math.abs(direction.X) * info.Size.X
        + math.abs(direction.Z) * info.Size.Z) * 0.5

    return centre + direction * halfDepth
end

--==============================================================
-- FIELD BOUNDS
--==============================================================

local function ClampToPitch(position)
    local centre = CONFIG.FIELD_CENTER

    local nearField =
        math.abs(position.X - centre.X)
            <= CONFIG.FIELD_HALF_X + 25
        and math.abs(position.Z - centre.Z)
            <= CONFIG.FIELD_HALF_Z + 25

    if not nearField then
        return position
    end

    return Vector3.new(
        math.clamp(
            position.X,
            centre.X - CONFIG.FIELD_HALF_X + 1,
            centre.X + CONFIG.FIELD_HALF_X - 1
        ),
        position.Y,
        math.clamp(
            position.Z,
            centre.Z - CONFIG.FIELD_HALF_Z + 1,
            centre.Z + CONFIG.FIELD_HALF_Z - 1
        )
    )
end

--==============================================================
-- WALL SCANNING
--==============================================================

local function ScanWalls(force)
    local now = os.clock()

    if not force
        and now - State.LastWallScan < CONFIG.WALL_SCAN_INTERVAL
    then
        return
    end

    State.LastWallScan = now
    State.Walls = {}

    local group = GetWallsGroup()

    if not group then
        return
    end

    if group:IsA("BasePart") then
        table.insert(State.Walls, group)
    end

    for _, item in ipairs(group:GetDescendants()) do
        if item:IsA("BasePart") then
            table.insert(State.Walls, item)
        end
    end
end

local function SegmentIntersectsWall(a, b, wall, margin)
    if not wall or not wall.Parent then
        return false
    end

    local localA = wall.CFrame:PointToObjectSpace(a)
    local localB = wall.CFrame:PointToObjectSpace(b)

    local direction = localB - localA
    local half = wall.Size * 0.5

    local extra = margin or 0

    half = half + Vector3.new(
        extra,
        CONFIG.WALL_HEIGHT,
        extra
    )

    local tMin = 0
    local tMax = 1

    local axes = {
        {localA.X, direction.X, half.X},
        {localA.Y, direction.Y, half.Y},
        {localA.Z, direction.Z, half.Z},
    }

    for _, axis in ipairs(axes) do
        local origin = axis[1]
        local delta = axis[2]
        local extent = axis[3]

        if math.abs(delta) < 0.0001 then
            if origin < -extent or origin > extent then
                return false
            end
        else
            local t1 = (-extent - origin) / delta
            local t2 = (extent - origin) / delta

            if t1 > t2 then
                t1, t2 = t2, t1
            end

            tMin = math.max(tMin, t1)
            tMax = math.min(tMax, t2)

            if tMin > tMax then
                return false
            end
        end
    end

    return tMax >= 0 and tMin <= 1
end

local function FindBlockingWall(a, b, margin)
    local nearest = nil
    local nearestDistance = math.huge

    for _, wall in ipairs(State.Walls) do
        if wall and wall.Parent then
            if SegmentIntersectsWall(
                a,
                b,
                wall,
                margin or 0.5
            ) then
                local distance = Distance(a, wall.Position)

                if distance < nearestDistance then
                    nearestDistance = distance
                    nearest = wall
                end
            end
        end
    end

    return nearest
end

local function GetWallCorners(wall)
    local half = wall.Size * 0.5
    local margin = CONFIG.WALL_CORNER_MARGIN

    local corners = {
        Vector3.new(-half.X - margin, 0, -half.Z - margin),
        Vector3.new(half.X + margin, 0, -half.Z - margin),
        Vector3.new(-half.X - margin, 0, half.Z + margin),
        Vector3.new(half.X + margin, 0, half.Z + margin),
    }

    local result = {}

    for _, corner in ipairs(corners) do
        local world = wall.CFrame:PointToWorldSpace(corner)

        table.insert(result, ClampToPitch(Vector3.new(
            world.X,
            CONFIG.FIELD_CENTER.Y,
            world.Z
        )))
    end

    return result
end

local function GetWallRoute(target)
    local root = State.Root

    if not root then
        return target
    end

    local start = root.Position

    local wall = FindBlockingWall(
        start,
        target,
        CONFIG.WALL_CLEARANCE
    )

    if not wall then
        return target
    end

    local direction = Unit(Horizontal(target - start))

    local best = nil
    local bestScore = math.huge

    for _, corner in ipairs(GetWallCorners(wall)) do
        local firstBlocked = FindBlockingWall(
            start,
            corner,
            CONFIG.WALL_CLEARANCE
        )

        if not firstBlocked then
            local progress = Horizontal(corner - start):Dot(direction)

            if progress > 0 then
                local secondBlocked = FindBlockingWall(
                    corner,
                    target,
                    CONFIG.WALL_CLEARANCE
                )

                local score =
                    Distance(start, corner)
                    + Distance(corner, target)

                if secondBlocked then
                    score = score + 40
                end

                if score < bestScore then
                    bestScore = score
                    best = corner
                end
            end
        end
    end

    return best or target
end

--==============================================================
-- TEAM DETECTION
--==============================================================

local function GetTorso(character)
    if not character then
        return nil
    end

    return character:FindFirstChild("UpperTorso")
        or character:FindFirstChild("Torso")
end

local function GetBodyColour(character)
    local torso = GetTorso(character)

    if torso and torso:IsA("BasePart") then
        return torso.Color
    end

    return nil
end

local function SameColour(a, b)
    if not a or not b then
        return false
    end

    local difference =
        math.abs(a.R - b.R)
        + math.abs(a.G - b.G)
        + math.abs(a.B - b.B)

    return difference <= 0.075
end

local function ScanPlayers(force)
    local now = os.clock()

    if not force
        and now - State.LastPlayerScan < CONFIG.PLAYER_SCAN_INTERVAL
    then
        return
    end

    State.LastPlayerScan = now

    State.Teammates = {}
    State.Opponents = {}

    local teamColour = GetBodyColour(State.Character)

    if not teamColour then
        return
    end

    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= Player then
            local character = other.Character

            local humanoid = character
                and character:FindFirstChildOfClass("Humanoid")

            local root = character
                and character:FindFirstChild("HumanoidRootPart")

            local colour = GetBodyColour(character)

            if humanoid
                and humanoid.Health > 0
                and root
                and colour
            then
                local entry = {
                    Player = other,
                    Character = character,
                    Root = root,
                    Humanoid = humanoid,
                }

                if SameColour(teamColour, colour) then
                    table.insert(State.Teammates, entry)
                else
                    table.insert(State.Opponents, entry)
                end
            end
        end
    end
end

--==============================================================
-- BALL PREDICTION
--==============================================================

local function PredictBallAt(timeAhead)
    local ball = State.Ball

    if not ball then
        return nil
    end

    local position = ball.Position
    local velocity = ball.AssemblyLinearVelocity

    local horizontalVelocity = Horizontal(velocity)
    local horizontalPosition = Horizontal(position)

    local steps = math.max(
        1,
        math.ceil(timeAhead / CONFIG.PREDICTION_STEP)
    )

    local dt = timeAhead / steps

    for _ = 1, steps do
        horizontalPosition =
            horizontalPosition + horizontalVelocity * dt

        horizontalVelocity =
            horizontalVelocity * math.pow(
                CONFIG.ROLLING_DRAG,
                dt * 60
            )
    end

    local verticalPosition =
        position.Y
        + velocity.Y * timeAhead
        - 0.5 * Workspace.Gravity * timeAhead * timeAhead

    return Vector3.new(
        horizontalPosition.X,
        verticalPosition,
        horizontalPosition.Z
    )
end

--==============================================================
-- REACHABILITY
--==============================================================

local function GetEstimatedReachTime(root, position, speed)
    if not root or not root.Parent then
        return math.huge
    end

    local effectiveSpeed = math.max(
        8,
        speed * CONFIG.PLAYER_SPEED_FACTOR
    )

    local distance = Distance(root.Position, position)

    return CONFIG.REACH_START_DELAY
        + distance / effectiveSpeed
end

local function GetEntryReachTime(entry, position)
    if not entry
        or not entry.Root
        or not entry.Root.Parent
    then
        return math.huge
    end

    local speed = CONFIG.WALK_SPEED

    if entry.Humanoid and entry.Humanoid.Parent then
        speed = math.max(8, entry.Humanoid.WalkSpeed)
    end

    return GetEstimatedReachTime(
        entry.Root,
        position,
        speed
    )
end

local function GetReachTimes(position)
    local ourTime = math.huge
    local teammateTime = math.huge
    local opponentTime = math.huge

    if State.Root then
        ourTime = GetEstimatedReachTime(
            State.Root,
            position,
            CONFIG.WALK_SPEED
        )
    end

    for _, teammate in ipairs(State.Teammates) do
        teammateTime = math.min(
            teammateTime,
            GetEntryReachTime(teammate, position)
        )
    end

    for _, opponent in ipairs(State.Opponents) do
        opponentTime = math.min(
            opponentTime,
            GetEntryReachTime(opponent, position)
        )
    end

    return ourTime, teammateTime, opponentTime
end

local function GetBestIntercept()
    local root = State.Root

    if not root or not State.Ball then
        return nil
    end

    local bestPosition = State.Ball.Position
    local bestScore = math.huge

    local bestOur = math.huge
    local bestTeam = math.huge
    local bestOpponent = math.huge

    for t = 0,
        CONFIG.INTERCEPT_MAX_TIME,
        CONFIG.INTERCEPT_STEP
    do
        local predicted = PredictBallAt(t)

        if predicted then
            local ourTime, teamTime, opponentTime =
                GetReachTimes(predicted)

            local reachable =
                ourTime <= t + CONFIG.REACH_ALLOWANCE

            local score =
                math.abs(ourTime - t) * 9
                + t * 0.55
                + Distance(root.Position, predicted) * 0.025

            if reachable then
                score = score - 5
            else
                score = score + 10
            end

            if ourTime <= opponentTime + 0.2 then
                score = score - 1.5
            end

            if score < bestScore then
                bestScore = score
                bestPosition = predicted

                bestOur = ourTime
                bestTeam = teamTime
                bestOpponent = opponentTime
            end
        end
    end

    State.OurReachTime = bestOur
    State.TeammateReachTime = bestTeam
    State.OpponentReachTime = bestOpponent

    return bestPosition
end

--==============================================================
-- TEAMMATE PASS RECEPTION
--==============================================================

local function GetPassReceptionTarget()
    local root = State.Root
    local ball = State.Ball

    if not root or not ball then
        return nil
    end

    local velocity = Horizontal(ball.AssemblyLinearVelocity)
    local speed = velocity.Magnitude

    if speed < CONFIG.PASS_MIN_SPEED then
        return nil
    end

    local towardPlayer = Unit(Horizontal(root.Position - ball.Position))
    local passDirection = Unit(velocity)

    -- Only treat it as a likely teammate pass when a teammate is
    -- near the ball and the ball is travelling generally towards us.
    if passDirection:Dot(towardPlayer) < 0.20 then
        return nil
    end

    local passer = nil
    local passerDistance = math.huge

    for _, teammate in ipairs(State.Teammates) do
        if teammate.Root and teammate.Root.Parent then
            local distance = Distance(teammate.Root.Position, ball.Position)
            if distance < passerDistance then
                passerDistance = distance
                passer = teammate
            end
        end
    end

    if not passer or passerDistance > CONFIG.PASS_TEAMMATE_RADIUS then
        return nil
    end

    local currentPlayerVelocity = Horizontal(root.AssemblyLinearVelocity)
    local targetDirection = State.Target
        and Unit(Horizontal(State.Target - root.Position))
        or Vector3.zero

    local bestPosition = nil
    local bestScore = math.huge
    local bestTime = nil

    for t = 0.08, CONFIG.PASS_MAX_TIME, CONFIG.PASS_STEP do
        local predictedBall = PredictBallAt(t)

        if predictedBall then
            local predictedPlayer = root.Position
                + currentPlayerVelocity * (t * 0.45)
                + targetDirection * math.min(14 * t, 7)

            local horizontalGap = Distance(predictedPlayer, predictedBall)
            local verticalGap = predictedBall.Y - root.Position.Y
            local canReachInTime = GetEstimatedReachTime(
                root,
                predictedBall,
                CONFIG.WALK_SPEED
            ) <= t + 0.24

            if horizontalGap <= CONFIG.PASS_INTERCEPT_RADIUS
                and verticalGap >= -2.5
                and verticalGap <= 7.5
                and canReachInTime
            then
                local score = horizontalGap * 1.5
                    + math.abs(verticalGap - 1.8) * 0.22
                    + t * 0.65

                if score < bestScore then
                    bestScore = score
                    bestPosition = predictedBall
                    bestTime = t
                end
            end
        end
    end

    if bestPosition then
        State.PassIntercept = bestPosition
        State.PasserName = passer.Player and passer.Player.Name or "TEAMMATE"
        State.PassInterceptTime = bestTime
        return ClampToPitch(bestPosition)
    end

    State.PassIntercept = nil
    State.PasserName = nil
    State.PassInterceptTime = nil
    return nil
end

--==============================================================
-- GOAL RELATIVE POSITION
--==============================================================

local function GetBallDepth(position)
    return Horizontal(
        position - GetOwnGoal()
    ):Dot(GetAttackDirection())
end

local function IsDefensiveDanger(position)
    return GetBallDepth(position)
        <= CONFIG.DEFENSIVE_CLEARANCE_DEPTH
end

local function GetGoalCoordinates(position)
    local relative = Horizontal(
        position - GetOwnGoal()
    )

    return relative:Dot(GetAttackDirection()),
        relative:Dot(GetGoalSide())
end

--==============================================================
-- OPPONENT INFORMATION
--==============================================================

local function GetNearestOpponentToBall()
    local ball = State.Ball

    if not ball then
        return nil, math.huge
    end

    local nearest = nil
    local nearestDistance = math.huge

    for _, opponent in ipairs(State.Opponents) do
        if opponent.Root and opponent.Root.Parent then
            local distance = Distance(
                opponent.Root.Position,
                ball.Position
            )

            if distance < nearestDistance then
                nearestDistance = distance
                nearest = opponent
            end
        end
    end

    return nearest, nearestDistance
end

--==============================================================
-- SHOT ASSESSMENT
--==============================================================

local function DistancePointToSegment(point, a, b)
    local segment = b - a
    local lengthSquared = segment:Dot(segment)

    if lengthSquared < 0.001 then
        return (point - a).Magnitude
    end

    local t = math.clamp(
        (point - a):Dot(segment) / lengthSquared,
        0,
        1
    )

    return (point - (a + segment * t)).Magnitude
end

local function GetGoalCandidates()
    -- Sample the complete usable mouth. More samples make the chosen
    -- target less dependent on a coarse left / centre / right guess.
    local centre = GetGoalFrontCentre(State.AttackGoal)
        + GetAttackDirection() * 1.15
    local side = GetGoalSide()
    local ballRadius = 0

    if State.Ball then
        ballRadius = math.max(State.Ball.Size.X, State.Ball.Size.Z) * 0.5
    end

    local usableHalfWidth = math.max(
        2.2,
        GetGoalHalfWidth(State.AttackGoal)
            - ballRadius
            - CONFIG.GOAL_POST_CLEARANCE
    )

    local candidates = {}
    for index = 1, CONFIG.GOAL_CANDIDATES do
        local alpha = (index - 1) / (CONFIG.GOAL_CANDIDATES - 1)
        local offset = (alpha * 2 - 1) * usableHalfWidth

        table.insert(candidates,
            centre + side * offset
                + Vector3.new(0, CONFIG.GOAL_SHOT_HEIGHT, 0))
    end

    return candidates
end

local function EvaluateShot(target)
    local ball = State.Ball
    if not ball then
        return nil
    end

    local start = ball.Position + Vector3.new(0, CONFIG.SHOT_LINE_HEIGHT, 0)
    local finish = target + Vector3.new(0, CONFIG.SHOT_LINE_HEIGHT, 0)
    local segment = finish - start
    local segmentLengthSquared = segment:Dot(segment)

    local function pointClearance(point)
        if segmentLengthSquared < 0.001 then
            return (point - start).Magnitude
        end

        local alpha = math.clamp((point - start):Dot(segment) / segmentLengthSquared, 0, 1)
        return (point - (start + segment * alpha)).Magnitude
    end

    local nearestClearance = math.huge
    local blocker = nil
    local travelDistance = Distance(ball.Position, target)
    local estimatedFlightTime = math.clamp(travelDistance / 48, 0.12, 1.15)
    local ballRadius = math.max(ball.Size.X, ball.Size.Z) * 0.5

    for _, opponent in ipairs(State.Opponents) do
        if opponent.Root and opponent.Root.Parent then
            local opponentVelocity = Horizontal(opponent.Root.AssemblyLinearVelocity)
            local predictedOpponent = opponent.Root.Position
                + opponentVelocity * math.min(estimatedFlightTime * 0.55, 0.55)
            local point = predictedOpponent + Vector3.new(0, 2, 0)
            local clearance = pointClearance(point)

            if clearance < nearestClearance then
                nearestClearance = clearance
                blocker = opponent.Player and opponent.Player.Name or "OPPONENT"
            end
        end
    end

    local wall = FindBlockingWall(start, finish, ballRadius + 0.35)
    local requiredClearance = CONFIG.OPPONENT_LANE_DISTANCE + ballRadius * 0.35
    local clear = nearestClearance >= requiredClearance and wall == nil

    if wall then
        blocker = "WALL"
    end

    local shotDirection = Unit(Horizontal(target - ball.Position))
    local directDirection = GetAttackDirection()
    local goalSide = GetGoalSide()
    local targetOffset = math.abs(Horizontal(target - GetAttackGoal()):Dot(goalSide))
    local angleDot = math.clamp(shotDirection:Dot(directDirection), -1, 1)
    local angleCost = 1 - angleDot

    -- Reward a genuinely open lane. Penalise narrow lanes, posts and
    -- extreme side angles, while still allowing a side shot when it opens
    -- a substantially better route into the goal.
    local clearanceReward = nearestClearance == math.huge
        and 16
        or math.min(nearestClearance, 18)

    local score = travelDistance * 0.055
        + angleCost * 3.2
        + targetOffset * 0.035
        - clearanceReward * 0.62

    if not clear then
        score = score + 42
    end

    if wall then
        score = score + 35
    end

    return {
        Clear = clear,
        Target = target,
        Direction = shotDirection,
        Blocker = blocker,
        Score = score,
        Clearance = nearestClearance,
        AngleDot = angleDot,
    }
end

local function CalculateShot()
    if not State.Ball then
        State.Shot = {
            Clear = false,
            Target = nil,
            Direction = nil,
            Blocker = nil,
            Score = math.huge,
        }
        return
    end

    local best = nil
    local bestClear = nil
    local bestScore = math.huge
    local bestClearScore = math.huge

    for _, target in ipairs(GetGoalCandidates()) do
        local result = EvaluateShot(target)
        if result then
            if result.Score < bestScore then
                bestScore = result.Score
                best = result
            end

            if result.Clear and result.Score < bestClearScore then
                bestClearScore = result.Score
                bestClear = result
            end
        end
    end

    State.Shot = bestClear or best or {
        Clear = false,
        Target = nil,
        Direction = nil,
        Blocker = nil,
        Score = math.huge,
    }
end

--==============================================================
-- FOOTBALL APPROACH
--==============================================================

local function GetSideStepForWrongSide(
    rootPosition,
    ballPosition,
    approachDirection
)
    local side = Vector3.new(
        -approachDirection.Z,
        0,
        approachDirection.X
    )

    local lateral = Horizontal(
        rootPosition - ballPosition
    ):Dot(side)

    if math.abs(lateral) > 0.8 then
        return lateral > 0 and 1 or -1
    end

    return 1
end

local function GetFootballApproach(
    ballPosition,
    defensive,
    desiredDirection
)
    local root = State.Root

    if not root then
        return ballPosition
    end

    local approachDirection = Unit(
        Horizontal(
            desiredDirection or GetAttackDirection()
        )
    )

    if approachDirection.Magnitude < 0.1 then
        approachDirection = GetAttackDirection()
    end

    local side = Vector3.new(
        -approachDirection.Z,
        0,
        approachDirection.X
    )

    local behindDistance = defensive
        and CONFIG.BEHIND_BALL_DISTANCE
        or CONFIG.BEHIND_BALL_DISTANCE

    local behind = ballPosition
        - approachDirection * behindDistance

    local rootRelative = Horizontal(
        root.Position - ballPosition
    )

    local rootDepth = rootRelative:Dot(approachDirection)

    local behindDistanceFromPlayer = Distance(
        root.Position,
        behind
    )

    -- The player is on the wrong side of the chosen shot.
    -- Move around the ball instead of running through it.
    if rootDepth > 0.8 then
        local sideSign = GetSideStepForWrongSide(
            root.Position,
            ballPosition,
            approachDirection
        )

        local sideStep = defensive
            and CONFIG.DEFENSIVE_SIDE_STEP
            or CONFIG.ATTACK_SIDE_STEP

        local reposition =
            behind
            + side * sideSign * sideStep

        State.Phase = defensive
            and "REPOSITIONING TO CLEAR"
            or "LINING UP SHOT"

        State.TargetReason = "GET BEHIND BALL"

        return ClampToPitch(reposition)
    end

    -- Correct side: move beyond the ball in the intended
    -- direction. This gives the character a natural body path
    -- through the ball rather than stopping at contact.
    if behindDistanceFromPlayer
        <= CONFIG.BEHIND_BALL_REACHED
    then
        local driveDistance = defensive
            and CONFIG.DEFENSIVE_DRIVE_DISTANCE
            or CONFIG.ATTACK_DRIVE_DISTANCE

        State.Phase = defensive
            and "DEFENSIVE CLEARANCE"
            or "SHOOTING THROUGH BALL"

        State.TargetReason = defensive
            and "CLEAR AWAY FROM OWN GOAL"
            or "BODY SHOT / SELECTED ANGLE"

        return ClampToPitch(
            ballPosition
            + approachDirection * driveDistance
        )
    end

    State.Phase = defensive
        and "GETTING BEHIND BALL"
        or "SETTING UP SHOT"

    State.TargetReason = defensive
        and "DEFENSIVE POSITION"
        or "ANGLE APPROACH"

    return ClampToPitch(behind)
end

--==============================================================
-- FIELD PLAYER
--==============================================================

local function GetFieldTarget()
    local root = State.Root
    local ball = State.Ball

    if not root or not ball then
        return nil
    end

    -- Receiving a teammate's pass takes priority over shot setup.
    -- Run to the predicted meeting point rather than getting behind it.
    local passTarget = GetPassReceptionTarget()

    if passTarget then
        State.Phase = "RECEIVING TEAM PASS"
        State.TargetReason = "INTERCEPTING PASS FROM " .. tostring(State.PasserName)
        return passTarget
    end

    local intercept = GetBestIntercept() or ball.Position

    local ourTime, teamTime, opponentTime =
        GetReachTimes(intercept)

    State.OurReachTime = ourTime
    State.TeammateReachTime = teamTime
    State.OpponentReachTime = opponentTime

    local defensive = IsDefensiveDanger(ball.Position)

    if defensive then
        State.Phase = "DEFENDING OWN GOAL"

        -- Defensive movement always uses the direction away
        -- from our own goal, never the attacking shot angle.
        return GetFootballApproach(
            ball.Position,
            true,
            GetAttackDirection()
        )
    end

    if opponentTime + 0.15 < ourTime then
        State.Phase = "CONTESTING OPPONENT"
        State.TargetReason = "CHALLENGE"
    else
        State.Phase = "ATTACKING BALL"
        State.TargetReason = "SHOT SETUP"
    end

    -- Keep the predicted intercept at close range too. Replacing it
    -- with the ball's current position caused late reactions to fast passes.

    -- Recalculate the selected goal angle from the current ball.
    CalculateShot()

    local shotDirection = State.Shot.Direction

    if not shotDirection
        or shotDirection.Magnitude < 0.1
    then
        shotDirection = GetAttackDirection()
    end

    -- The selected shooting direction determines where the
    -- player approaches from and where the follow-through goes.
    return GetFootballApproach(
        intercept,
        false,
        shotDirection
    )
end

--==============================================================
-- GOALKEEPER FACING
--==============================================================

local function RemoveKeeperFacing()
    if State.FaceAlign then
        State.FaceAlign:Destroy()
        State.FaceAlign = nil
    end

    if State.FaceAttachment then
        State.FaceAttachment:Destroy()
        State.FaceAttachment = nil
    end

    if State.Humanoid then
        State.Humanoid.AutoRotate = true
    end
end

local function SetupKeeperFacing()
    RemoveKeeperFacing()

    local root = State.Root
    local humanoid = State.Humanoid

    if not root or not humanoid then
        return
    end

    local attachment = Instance.new("Attachment")
    attachment.Name = "ConnectEyesKeeperFacingAttachment"
    attachment.Parent = root

    local align = Instance.new("AlignOrientation")
    align.Name = "ConnectEyesKeeperFacing"

    align.Mode = Enum.OrientationAlignmentMode.OneAttachment
    align.Attachment0 = attachment

    align.Responsiveness = CONFIG.KEEPER_FACE_RESPONSIVENESS
    align.MaxTorque = CONFIG.KEEPER_FACE_MAX_TORQUE
    align.RigidityEnabled = false

    align.Parent = root

    State.FaceAttachment = attachment
    State.FaceAlign = align

    humanoid.AutoRotate = false
end

local function UpdateKeeperFacing()
    local root = State.Root
    local ball = State.Ball
    local align = State.FaceAlign

    if not root or not ball or not align then
        return
    end

    local direction = Horizontal(
        ball.Position - root.Position
    )

    if direction.Magnitude < 0.05 then
        return
    end

    align.CFrame = CFrame.lookAt(
        Vector3.zero,
        direction.Unit
    )
end

--==============================================================
-- GOALKEEPER COORDINATES
--==============================================================

local function GetKeeperCoordinates(position)
    local ownGoal = GetOwnGoal()

    local direction = GetAttackDirection()
    local side = GetGoalSide()

    local relative = Horizontal(position - ownGoal)

    return relative:Dot(direction), relative:Dot(side)
end

local function IsInsideKeeperClaimArea(position)
    local depth, lateral = GetKeeperCoordinates(position)

    return depth >= -2
        and depth <= CONFIG.KEEPER_CLAIM_DEPTH
        and math.abs(lateral) <= CONFIG.KEEPER_CLAIM_LATERAL
end

local function GetKeeperGuardTarget()
    local goalFront = GetGoalFrontCentre(
        State.AttackGoal == "A" and "B" or "A"
    )
    local direction = GetAttackDirection()
    local side = GetGoalSide()

    local lateral = 0

    if State.Ball then
        local _, ballLateral =
            GetKeeperCoordinates(State.Ball.Position)

        lateral = ballLateral * 0.48
    end

    lateral = math.clamp(
        lateral,
        -CONFIG.KEEPER_MAX_LATERAL,
        CONFIG.KEEPER_MAX_LATERAL
    )

    return goalFront
        + direction * CONFIG.KEEPER_GUARD_DEPTH
        + side * lateral
end

--==============================================================
-- PREDICT ACTUAL GOAL-LINE CROSSING
--==============================================================

local function GetKeeperCrossing()
    local ball = State.Ball

    if not ball then
        return nil, nil
    end

    local ownGoal = GetGoalFrontCentre(
        State.AttackGoal == "A" and "B" or "A"
    )
    local direction = GetAttackDirection()
    local side = GetGoalSide()

    local goalHalfWidth = GetGoalHalfWidth(
        State.AttackGoal == "A" and "B" or "A"
    )

    local ballRadius = math.max(
        ball.Size.X,
        ball.Size.Z
    ) * 0.5

    local safeHalfWidth = math.max(
        1,
        goalHalfWidth - ballRadius
    )

    local previous = ball.Position
    local previousDepth = (previous - ownGoal):Dot(direction)

    -- If the ball is already extremely close to or beyond
    -- the goal plane, still treat it as an urgent save.
    if previousDepth <= 0
        and previousDepth >= -5
    then
        local lateral = Horizontal(
            previous - ownGoal
        ):Dot(side)

        if math.abs(lateral) <= goalHalfWidth + ballRadius then
            return previous, 0
        end
    end

    for t = CONFIG.PREDICTION_STEP,
        CONFIG.KEEPER_PREDICTION_TIME,
        CONFIG.PREDICTION_STEP
    do
        local predicted = PredictBallAt(t)

        if predicted then
            local currentDepth =
                Horizontal(predicted - ownGoal):Dot(direction)

            if previousDepth > 0 and currentDepth <= 0 then
                local denominator = previousDepth - currentDepth
                local alpha = 0

                if math.abs(denominator) > 0.001 then
                    alpha = previousDepth / denominator
                end

                local crossing = Lerp(
                    previous,
                    predicted,
                    alpha
                )

                local crossingLateral = Horizontal(
                    crossing - ownGoal
                ):Dot(side)

                if math.abs(crossingLateral) <= safeHalfWidth then
                    return crossing, t
                end
            end

            previous = predicted
            previousDepth = currentDepth
        end
    end

    return nil, nil
end

--==============================================================
-- GOALKEEPER CLAIM
--==============================================================

local function GetKeeperClaimTarget()
    local ball = State.Ball
    local root = State.Root

    if not ball or not root then
        return nil
    end

    local predicted = nil
    local predictedTime = 0

    for t = 0,
        CONFIG.INTERCEPT_MAX_TIME,
        CONFIG.INTERCEPT_STEP
    do
        local position = PredictBallAt(t)

        if position and IsInsideKeeperClaimArea(position) then
            local reachTime = GetEstimatedReachTime(
                root,
                position,
                CONFIG.WALK_SPEED
                    * CONFIG.KEEPER_CLAIM_SPEED_FACTOR
            )

            if reachTime <= t + CONFIG.KEEPER_REACH_MARGIN
                or t == 0
            then
                predicted = position
                predictedTime = t
                break
            end
        end
    end

    if not predicted then
        return nil
    end

    if Distance(root.Position, predicted)
        > CONFIG.KEEPER_CLAIM_DISTANCE
    then
        return nil
    end

    local attackDirection = GetAttackDirection()
    local side = GetGoalSide()

    local behind = predicted
        - attackDirection * CONFIG.KEEPER_BEHIND_DISTANCE

    local rootRelative = Horizontal(
        root.Position - predicted
    )

    local rootDepth = rootRelative:Dot(attackDirection)

    local behindDistance = Distance(
        root.Position,
        behind
    )

    local wrongSide = rootDepth > 0.8

    if wrongSide then
        local sideSign = GetSideStepForWrongSide(
            root.Position,
            predicted,
            attackDirection
        )

        local reposition =
            behind
            + side * sideSign * 3.8

        State.KeeperAction = "POSITIONING TO CLEAR"
        State.KeeperCanClaim = true

        return ClampToPitch(reposition)
    end

    if behindDistance <= CONFIG.KEEPER_BEHIND_REACHED then
        State.KeeperAction = "CLEARING BALL"
        State.KeeperCanClaim = true

        return ClampToPitch(
            predicted
            + attackDirection * CONFIG.KEEPER_CLEAR_DISTANCE
        )
    end

    State.KeeperAction = "APPROACHING BALL"
    State.KeeperCanClaim = true

    return ClampToPitch(behind)
end

--==============================================================
-- GOALKEEPER SHOT SAVE
--==============================================================

local function GetKeeperSaveTarget(crossing, crossingTime)
    local root = State.Root

    if not root or not crossing then
        return nil
    end

    local ownGoal = GetGoalFrontCentre(
        State.AttackGoal == "A" and "B" or "A"
    )
    local direction = GetAttackDirection()
    local side = GetGoalSide()

    local _, crossingLateral =
        GetKeeperCoordinates(crossing)

    local goalHalfWidth = GetGoalHalfWidth(
        State.AttackGoal == "A" and "B" or "A"
    )

    local targetLateral = math.clamp(
        crossingLateral,
        -goalHalfWidth,
        goalHalfWidth
    )

    -- Move towards the projected shot lane, not just the
    -- centre of the goal. This is important for angled shots.
    local target =
        ownGoal
        + direction * CONFIG.KEEPER_SAVE_DEPTH
        + side * targetLateral

    local keeperReach = GetEstimatedReachTime(
        root,
        target,
        CONFIG.WALK_SPEED
    )

    if keeperReach <= crossingTime
        + CONFIG.KEEPER_CROSSING_MARGIN
    then
        State.KeeperAction = "INTERCEPTING SHOT"
        State.Phase = "SHOT-LANE SAVE"

        return target
    end

    -- If the crossing point is too far away, move towards
    -- the reachable point on the same side of the goal.
    local currentDepth, currentLateral =
        GetKeeperCoordinates(root.Position)

    local lateralStep = math.clamp(
        9 + (CONFIG.KEEPER_PREDICTION_TIME - crossingTime) * 2.5,
        9,
        14
    )

    local limitedLateral = math.clamp(
        targetLateral,
        currentLateral - lateralStep,
        currentLateral + lateralStep
    )

    State.KeeperAction = "RUSHING ACROSS GOAL"
    State.Phase = "URGENT SIDE SAVE"

    return ownGoal
        + direction * math.max(
            CONFIG.KEEPER_MIN_DEPTH,
            math.min(currentDepth, CONFIG.KEEPER_SAVE_DEPTH + 2)
        )
        + side * limitedLateral
end

--==============================================================
-- CLOSE-RANGE GOALKEEPER CHALLENGE
--==============================================================

local function GetKeeperCloseChallenge()
    local root = State.Root
    local ball = State.Ball

    if not root or not ball then
        return nil
    end

    local distance = Distance(
        root.Position,
        ball.Position
    )

    local depth, lateral =
        GetKeeperCoordinates(ball.Position)

    if distance > CONFIG.KEEPER_CLOSE_CHALLENGE_DISTANCE then
        return nil
    end

    if depth < 0
        or depth > CONFIG.KEEPER_CLOSE_CHALLENGE_DEPTH
        or math.abs(lateral) > CONFIG.KEEPER_CLAIM_LATERAL
    then
        return nil
    end

    local velocity = Horizontal(
        ball.AssemblyLinearVelocity
    )

    local towardGoal = -GetAttackDirection()

    local movingTowardGoal = velocity:Dot(towardGoal) > 1.5

    if not movingTowardGoal and distance > 10 then
        return nil
    end

    -- Challenge from the goal side of the ball. The keeper
    -- should close the angle instead of standing deep.
    local behind = ball.Position
        - GetAttackDirection() * 2.8

    local rootDepth = Horizontal(
        root.Position - ball.Position
    ):Dot(GetAttackDirection())

    if rootDepth > 0.8 then
        local side = GetGoalSide()

        local sign = GetSideStepForWrongSide(
            root.Position,
            ball.Position,
            GetAttackDirection()
        )

        State.KeeperAction = "CLOSING SHOOTER"

        return ClampToPitch(
            behind + side * sign * 3.5
        )
    end

    State.KeeperAction = "CHALLENGING CLOSE SHOT"

    return ClampToPitch(
        ball.Position + GetAttackDirection() * 4
    )
end

--==============================================================
-- GOALKEEPER DECISION
--==============================================================

local function GetKeeperTarget()
    local root = State.Root
    local ball = State.Ball

    if not root then
        return nil
    end

    local guardTarget = GetKeeperGuardTarget()

    State.KeeperCanClaim = false
    State.GoalThreat = nil

    if not ball then
        State.KeeperAction = "GUARDING"
        return guardTarget
    end

    -- Priority 1: actual predicted goal-line threat.
    -- This takes priority over chasing a ball that may be
    -- travelling directly into the goal.
    local crossing, crossingTime = GetKeeperCrossing()

    if crossing and crossingTime then
        State.GoalThreat = {
            Position = crossing,
            Time = crossingTime,
        }

        local saveTarget = GetKeeperSaveTarget(
            crossing,
            crossingTime
        )

        if saveTarget then
            return saveTarget
        end
    end

    -- Priority 2: reachable close-range challenge.
    -- This helps against opponents shooting from very close.
    local challenge = GetKeeperCloseChallenge()

    if challenge then
        State.Phase = "CLOSE-RANGE CHALLENGE"
        return challenge
    end

    -- Priority 3: claim a reachable loose ball.
    local claimTarget = GetKeeperClaimTarget()

    if claimTarget then
        State.Phase = "KEEPER CLAIM"
        return claimTarget
    end

    -- Priority 4: track a dangerous ball while remaining
    -- between the ball and the goal.
    local ownGoal = GetOwnGoal()

    local goalDistance = Distance(
        ball.Position,
        ownGoal
    )

    local towardGoal = -GetAttackDirection()

    local velocity = Horizontal(
        ball.AssemblyLinearVelocity
    )

    local approaching = velocity:Dot(towardGoal)

    if goalDistance < CONFIG.KEEPER_TRACK_DISTANCE
        and approaching > 1
    then
        local _, lateral =
            GetKeeperCoordinates(ball.Position)

        local direction = GetAttackDirection()
        local side = GetGoalSide()

        State.KeeperAction = "TRACKING SHOT"
        State.Phase = "KEEPER TRACKING"

        return ownGoal
            + direction * CONFIG.KEEPER_MIN_DEPTH
            + side * math.clamp(
                lateral,
                -CONFIG.KEEPER_MAX_LATERAL,
                CONFIG.KEEPER_MAX_LATERAL
            )
    end

    State.KeeperAction = "GUARDING"
    State.Phase = "KEEPER GUARDING"

    return guardTarget
end

--==============================================================
-- ROLE SELECTION
--==============================================================

local function ChooseRole()
    if State.Mode == "FIELD" then
        return "FIELD"
    end

    if State.Mode == "KEEPER" then
        return "KEEPER"
    end

    local ball = State.Ball

    if not ball then
        return "FIELD"
    end

    local ownGoal = GetOwnGoal()

    local towardGoal = -GetAttackDirection()

    local velocity = Horizontal(
        ball.AssemblyLinearVelocity
    )

    local approaching = velocity:Dot(towardGoal)

    local distance = Distance(
        ball.Position,
        ownGoal
    )

    local crossing = GetKeeperCrossing()

    if crossing then
        return "KEEPER"
    end

    if distance <= CONFIG.KEEPER_TRACK_DISTANCE
        and approaching > 1
    then
        return "KEEPER"
    end

    if State.Role == "KEEPER"
        and distance <= CONFIG.KEEPER_RELEASE_DISTANCE
    then
        return "KEEPER"
    end

    return "FIELD"
end

--==============================================================
-- TARGET UPDATE
--==============================================================

local function UpdateTarget()
    if not State.Active
        or not State.Root
        or not State.Ball
    then
        State.Target = nil
        return
    end

    local newRole = ChooseRole()

    if newRole ~= State.Role then
        State.Role = newRole
        State.Target = nil
        State.KeeperTarget = nil

        if newRole == "KEEPER" then
            SetupKeeperFacing()
        else
            RemoveKeeperFacing()
        end
    end

    if State.Role == "KEEPER" then
        if not State.FaceAlign then
            SetupKeeperFacing()
        end

        State.Target = GetKeeperTarget()
        State.KeeperTarget = State.Target

        return
    end

    if State.FaceAlign then
        RemoveKeeperFacing()
    end

    State.Target = GetFieldTarget()

    -- Wall routing is used for longer approaches. During the
    -- final close-range setup, preserve the chosen ball angle.
    if State.Target
        and Distance(State.Root.Position, State.Ball.Position) > 12
    then
        State.Target = GetWallRoute(State.Target)
    end
end

--==============================================================
-- PREDICTIVE JUMPING
--==============================================================

local function TryJump()
    if not CONFIG.JUMP_ENABLED or not State.Active then
        return
    end

    local humanoid = State.Humanoid
    local root = State.Root
    local ball = State.Ball

    if not humanoid or not root or not ball or not ball.Parent then
        return
    end

    if humanoid.Health <= 0 or humanoid.FloorMaterial == Enum.Material.Air then
        return
    end

    local now = os.clock()
    if now - State.LastJump < CONFIG.JUMP_COOLDOWN then
        return
    end

    local rawBallVelocity = ball.AssemblyLinearVelocity
    local ballVelocity = Horizontal(rawBallVelocity)
    local ballSpeed = ballVelocity.Magnitude
    local ballRadius = math.max(ball.Size.X, ball.Size.Z) * 0.5

    -- The ball is considered aerial when its centre is clearly above
    -- the player's contact height, or it is rising / falling quickly.
    local currentHeight = ball.Position.Y - (root.Position.Y + ballRadius)
    local airborneNow = currentHeight > 0.65
        or math.abs(rawBallVelocity.Y) > 3.0

    local targetDirection = Vector3.zero
    if State.Target then
        targetDirection = Unit(Horizontal(State.Target - root.Position))
    end

    local currentPlayerVelocity = Horizontal(root.AssemblyLinearVelocity)
    local intendedSpeed = math.min(CONFIG.WALK_SPEED, math.max(0, humanoid.WalkSpeed))
    local estimatedPlayerVelocity = currentPlayerVelocity * 0.62
        + targetDirection * intendedSpeed * 0.38

    -- Predict relative motion over the whole jump window. This tests
    -- whether the ball will pass through our reachable aerial area,
    -- including balls travelling across us from the side.
    local maxDistance = State.Role == "KEEPER"
        and CONFIG.KEEPER_JUMP_DISTANCE
        or CONFIG.JUMP_HORIZONTAL_DISTANCE

    local horizontalReach = math.clamp(ballRadius + 3.0, 4.4, maxDistance)
    local bestScore = math.huge
    local bestReason = nil
    local bestTime = nil
    local bestGap = math.huge
    local bestHeight = nil

    for t = 0.04, CONFIG.JUMP_LOOKAHEAD, CONFIG.JUMP_STEP do
        local predictedBall = PredictBallAt(t)
        if predictedBall then
            local predictedPlayer = root.Position + estimatedPlayerVelocity * t
            local horizontalGap = Distance(predictedPlayer, predictedBall)
            local relativeHeight = predictedBall.Y - root.Position.Y

            -- Give the jump a practical vertical envelope. The lower
            -- bound catches fast low headers; the upper bound avoids
            -- jumping for balls that are far above a normal jump.
            local verticalWindow = relativeHeight >= CONFIG.JUMP_MIN_HEIGHT
                and relativeHeight <= CONFIG.JUMP_MAX_HEIGHT
            local horizontalWindow = horizontalGap <= horizontalReach

            if verticalWindow and horizontalWindow then
                local relativeHorizontalVelocity = ballVelocity - estimatedPlayerVelocity
                local currentOffset = Horizontal(ball.Position - root.Position)
                local closingRate = currentOffset:Dot(relativeHorizontalVelocity)

                -- No hard closing-rate rejection: a player can be moving
                -- into a cross-field ball, or the ball can pass across the
                -- player's path. The predicted meeting point is decisive.
                local urgency = math.max(0, 1.5 - closingRate) * 0.08
                local heightCost = math.abs(relativeHeight - 3.0) * 0.32
                local score = horizontalGap * 1.15 + heightCost + t * 1.05 + urgency

                if score < bestScore then
                    bestScore = score
                    bestTime = t
                    bestGap = horizontalGap
                    bestHeight = relativeHeight
                    bestReason = State.Phase == "RECEIVING TEAM PASS"
                        and "AERIAL TEAM PASS"
                        or (State.Role == "KEEPER"
                            and "KEEPER AERIAL INTERCEPT"
                            or "PREDICTED AERIAL INTERCEPT")
                end
            end
        end
    end

    -- A currently airborne ball that is already close is urgent. This
    -- catches the case where the old prediction window started too late
    -- or the ball has just entered the player's jump radius.
    if airborneNow and currentHeight <= CONFIG.JUMP_MAX_HEIGHT then
        local currentGap = Distance(root.Position, ball.Position)
        if currentGap <= horizontalReach + 0.8 then
            local urgentScore = currentGap * 0.85
                + math.abs(math.clamp(currentHeight, 1.5, 4.0) - 2.8) * 0.25

            if urgentScore < bestScore then
                bestScore = urgentScore
                bestGap = currentGap
                bestHeight = currentHeight
                bestTime = 0
                bestReason = State.Phase == "RECEIVING TEAM PASS"
                    and "URGENT AERIAL PASS"
                    or "URGENT AIRBORNE BALL"
            end
        end
    end

    if bestReason then
        State.LastJump = now
        State.LastJumpBallPosition = ball.Position
        State.LastJumpBallVelocity = ballVelocity
        State.JumpReason = bestReason
        humanoid.Jump = true
    elseif airborneNow and ballSpeed > 2 then
        State.JumpReason = "TRACKING AIRBORNE BALL"
    else
        State.JumpReason = "NO REACHABLE AERIAL INTERSECTION"
    end
end

--==============================================================
-- MANUAL INPUT
--==============================================================

local function SetupControls()
    State.Controls = nil

    pcall(function()
        local scripts = Player:FindFirstChild("PlayerScripts")
        local module = scripts
            and scripts:FindFirstChild("PlayerModule")

        if module then
            local playerModule = require(module)
            State.Controls = playerModule:GetControls()
        end
    end)
end

task.spawn(SetupControls)

local function GetManualDirection()
    local move = Vector3.zero

    if State.Controls then
        pcall(function()
            move = State.Controls:GetMoveVector()
        end)
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
        move += Vector3.new(0, 0, -1)
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
        move += Vector3.new(0, 0, 1)
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
        move += Vector3.new(-1, 0, 0)
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
        move += Vector3.new(1, 0, 0)
    end

    if move.Magnitude < 0.08 then
        return Vector3.zero
    end

    local camera = Workspace.CurrentCamera

    if not camera then
        return Unit(move)
    end

    local forward = Unit(
        Horizontal(camera.CFrame.LookVector)
    )

    local right = Unit(
        Horizontal(camera.CFrame.RightVector)
    )

    return Unit(
        right * move.X - forward * move.Z
    )
end

--==============================================================
-- THINK
--==============================================================

local function Think()
    if not State.Active then
        return
    end

    if not State.Root
        or not State.Humanoid
        or not State.Humanoid.Parent
    then
        State.Phase = "WAITING FOR CHARACTER"
        State.Target = nil
        return
    end

    State.Ball = GetBall()

    if not State.Ball then
        State.Target = nil
        State.Phase = "BALL NOT FOUND"

        State.Shot = {
            Clear = false,
            Target = nil,
            Direction = nil,
            Blocker = nil,
            Score = math.huge,
        }

        return
    end

    ScanGoals(false)
    ScanWalls(false)
    ScanPlayers(false)

    CalculateShot()
    UpdateTarget()

    local opponent, opponentDistance =
        GetNearestOpponentToBall()

    State.NearestOpponent = opponent
    State.NearestOpponentDistance = opponentDistance
end

--==============================================================
-- MOVEMENT
--==============================================================

local function UpdateMovement()
    if not State.Active then
        return
    end

    local humanoid = State.Humanoid
    local root = State.Root

    if not humanoid or not root or not humanoid.Parent then
        return
    end

    humanoid.WalkSpeed = CONFIG.WALK_SPEED

    local manual = GetManualDirection()

    if manual.Magnitude > 0.08 then
        humanoid.AutoRotate = true
        RemoveKeeperFacing()

        humanoid:Move(manual, false)

        State.Phase = "MANUAL OVERRIDE"
        return
    end

    if State.Role == "KEEPER" then
        if not State.FaceAlign then
            SetupKeeperFacing()
        end

        humanoid.AutoRotate = false
        UpdateKeeperFacing()
    else
        humanoid.AutoRotate = true
    end

    local target = State.Target

    if not target then
        humanoid:Move(Vector3.zero, false)
        return
    end

    local difference = Horizontal(target - root.Position)
    local distance = difference.Magnitude

    if distance < 0.85 then
        humanoid:Move(Vector3.zero, false)
        return
    end

    -- Slow near the destination to avoid overshooting and twitching.
    local desiredSpeed = CONFIG.WALK_SPEED
    if State.Role == "KEEPER" then
        desiredSpeed = CONFIG.KEEPER_TRACK_SPEED
    elseif distance < CONFIG.FINAL_APPROACH_DISTANCE then
        desiredSpeed = CONFIG.APPROACH_SPEED
    end

    humanoid.WalkSpeed = desiredSpeed
    humanoid:Move(Unit(difference), false)
end

--==============================================================
-- VISUAL HELPERS
--==============================================================

local function Create(className, properties, parent)
    local object = Instance.new(className)

    for key, value in pairs(properties) do
        object[key] = value
    end

    object.Parent = parent

    return object
end

local function Round(object, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius),
    }, object)
end

local function Stroke(object)
    Create("UIStroke", {
        Color = Color3.fromRGB(85, 85, 85),
        Thickness = 1,
        Transparency = 0.2,
    }, object)
end

--==============================================================
-- SHOT LINES
--==============================================================

local function CreateLine(name)
    return Create("Part", {
        Name = name,
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        CastShadow = false,
        Material = Enum.Material.Neon,

        Size = Vector3.new(
            CONFIG.SHOT_LINE_THICKNESS,
            CONFIG.SHOT_LINE_THICKNESS,
            1
        ),

        Transparency = 1,
    }, State.MarkerFolder)
end

local function HideLine(part)
    if part and part.Parent then
        part.Transparency = 1
    end
end

local function SetLine(part, startPosition, endPosition, colour)
    if not part or not part.Parent then
        return
    end

    local difference = endPosition - startPosition
    local length = difference.Magnitude

    if length < 0.5
        or length > CONFIG.SHOT_LINE_MAX_DISTANCE
    then
        HideLine(part)
        return
    end

    part.Size = Vector3.new(
        CONFIG.SHOT_LINE_THICKNESS,
        CONFIG.SHOT_LINE_THICKNESS,
        length
    )

    part.CFrame = CFrame.lookAt(
        (startPosition + endPosition) * 0.5,
        endPosition
    )

    part.Color = colour
    part.Transparency = 0.12
end

local function UpdateVisuals()
    local ball = State.Ball

    if not State.Active
        or not ball
        or not ball.Parent
    then
        HideLine(State.ShotLine)
        HideLine(State.PredictionLine)
        return
    end

    if State.Role == "FIELD"
        and IsDefensiveDanger(ball.Position)
    then
        HideLine(State.ShotLine)
    elseif State.Shot.Target then
        local colour = State.Shot.Clear
            and Color3.fromRGB(95, 225, 125)
            or Color3.fromRGB(235, 105, 75)

        SetLine(
            State.ShotLine,
            ball.Position + Vector3.new(0, CONFIG.SHOT_LINE_HEIGHT, 0),
            State.Shot.Target + Vector3.new(0, CONFIG.SHOT_LINE_HEIGHT, 0),
            colour
        )
    else
        HideLine(State.ShotLine)
    end

    local velocity = Horizontal(
        ball.AssemblyLinearVelocity
    )

    if velocity.Magnitude > 1 then
        local predicted = PredictBallAt(0.45)

        if predicted then
            SetLine(
                State.PredictionLine,
                ball.Position + Vector3.new(0, 0.7, 0),
                predicted + Vector3.new(0, 0.7, 0),
                Color3.fromRGB(90, 190, 235)
            )
        end
    else
        HideLine(State.PredictionLine)
    end
end

--==============================================================
-- GOAL MARKERS
--==============================================================

local function CreateGoalMarker(letter)
    local anchor = Create("Part", {
        Name = "Goal" .. letter .. "_Anchor",
        Size = Vector3.new(1, 1, 1),

        Position = GetGoalCentre(letter) + Vector3.new(0, 5, 0),

        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        Transparency = 1,
    }, State.MarkerFolder)

    local billboard = Create("BillboardGui", {
        Size = UDim2.fromOffset(118, 42),
        StudsOffset = Vector3.new(0, 2, 0),
        AlwaysOnTop = true,
        MaxDistance = 400,
        LightInfluence = 0,
    }, anchor)

    local background = Create("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(25, 25, 25),
        BackgroundTransparency = 0.06,
        BorderSizePixel = 0,
    }, billboard)

    Round(background, 6)
    Stroke(background)

    local title = Create("TextLabel", {
        Size = UDim2.new(1, 0, 0.52, 0),
        Position = UDim2.fromOffset(0, 1),
        BackgroundTransparency = 1,

        Text = "GOAL " .. letter,
        TextColor3 = Color3.new(1, 1, 1),

        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextScaled = false,
    }, background)

    local status = Create("TextLabel", {
        Size = UDim2.new(1, 0, 0.4, 0),
        Position = UDim2.new(0, 0, 0.55, 0),
        BackgroundTransparency = 1,

        Text = "FOUND",
        TextColor3 = Color3.fromRGB(150, 150, 150),

        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextScaled = false,
    }, background)

    State.GoalMarkers[letter] = {
        Anchor = anchor,
        Title = title,
        Status = status,
    }
end

local function BuildMarkers()
    State.MarkerFolder = Create("Folder", {
        Name = CONFIG.MARKER_NAME,
    }, Workspace)

    State.ShotLine = CreateLine("ShotAssessment")
    State.PredictionLine = CreateLine("BallPrediction")

    CreateGoalMarker("A")
    CreateGoalMarker("B")
end

local function UpdateGoalMarkers()
    for _, letter in ipairs({"A", "B"}) do
        local marker = State.GoalMarkers[letter]

        if marker and marker.Anchor and marker.Anchor.Parent then
            local position = GetGoalCentre(letter)

            marker.Anchor.Position =
                position + Vector3.new(0, 5, 0)

            local isAttack = letter == State.AttackGoal
            local isFound = State.GoalDetected[letter]

            marker.Title.Text = "GOAL " .. letter

            if isAttack then
                marker.Status.Text = isFound
                    and "ATTACK"
                    or "ATTACK / FALLBACK"

                marker.Status.TextColor3 =
                    Color3.fromRGB(120, 220, 130)
            else
                marker.Status.Text = isFound
                    and "DEFEND"
                    or "DEFEND / FALLBACK"

                marker.Status.TextColor3 =
                    Color3.fromRGB(230, 160, 65)
            end
        end
    end
end

--==============================================================
-- GUI
--==============================================================

local function BuildGUI()
    local gui = Create("ScreenGui", {
        Name = CONFIG.GUI_NAME,
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }, PlayerGui)

    State.GUI = gui

    local frame = Create("Frame", {
        Name = "Main",

        Size = UDim2.fromOffset(
            CONFIG.GUI_WIDTH,
            CONFIG.GUI_HEIGHT
        ),

        Position = UDim2.new(0, 18, 0.30, 0),

        BackgroundColor3 = Color3.fromRGB(25, 25, 25),
        BorderSizePixel = 0,
        Active = true,
    }, gui)

    Round(frame, 8)
    Stroke(frame)

    local top = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 31),

        BackgroundColor3 = Color3.fromRGB(39, 39, 39),
        BorderSizePixel = 0,
        Active = true,
    }, frame)

    Round(top, 8)

    Create("TextLabel", {
        Size = UDim2.new(1, -40, 1, 0),
        Position = UDim2.fromOffset(9, 0),

        BackgroundTransparency = 1,

        Text = "CONNECTEYES / FOOTBALL V50",
        TextColor3 = Color3.fromRGB(245, 245, 245),

        TextSize = 10,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, top)

    local minimize = Create("TextButton", {
        Size = UDim2.fromOffset(25, 23),
        Position = UDim2.new(1, -29, 0, 4),

        BackgroundColor3 = Color3.fromRGB(65, 65, 65),

        Text = "—",
        TextColor3 = Color3.new(1, 1, 1),

        TextSize = 13,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0,
    }, top)

    Round(minimize, 5)

    local content = Create("Frame", {
        Size = UDim2.new(1, -14, 1, -40),
        Position = UDim2.fromOffset(7, 36),
        BackgroundTransparency = 1,
    }, frame)

    Create("UIListLayout", {
        Padding = UDim.new(0, 4),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, content)

    local function Button(text, callback)
        local button = Create("TextButton", {
            Size = UDim2.new(1, 0, 0, 27),

            BackgroundColor3 = Color3.fromRGB(48, 48, 48),

            Text = text,
            TextColor3 = Color3.fromRGB(245, 245, 245),

            TextSize = 10,
            Font = Enum.Font.GothamBold,
            BorderSizePixel = 0,
        }, content)

        Round(button, 5)

        AddConnection(button.MouseButton1Click:Connect(callback))

        return button
    end

    local function Row(textA, textB, callback)
        local row = Create("Frame", {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundTransparency = 1,
        }, content)

        local a = Create("TextButton", {
            Size = UDim2.new(0.49, -2, 1, 0),

            BackgroundColor3 = Color3.fromRGB(48, 48, 48),

            Text = textA,
            TextColor3 = Color3.new(1, 1, 1),

            TextSize = 9,
            Font = Enum.Font.GothamBold,
            BorderSizePixel = 0,
        }, row)

        local b = Create("TextButton", {
            Size = UDim2.new(0.49, -2, 1, 0),
            Position = UDim2.new(0.51, 2, 0, 0),

            BackgroundColor3 = Color3.fromRGB(48, 48, 48),

            Text = textB,
            TextColor3 = Color3.new(1, 1, 1),

            TextSize = 9,
            Font = Enum.Font.GothamBold,
            BorderSizePixel = 0,
        }, row)

        Round(a, 5)
        Round(b, 5)

        AddConnection(a.MouseButton1Click:Connect(function()
            callback(a, b, true)
        end))

        AddConnection(b.MouseButton1Click:Connect(function()
            callback(a, b, false)
        end))

        return a, b
    end

    local status = Create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 91),

        BackgroundTransparency = 1,

        Text = "STATUS: STOPPED",
        TextColor3 = Color3.fromRGB(230, 160, 65),

        TextSize = 9,
        Font = Enum.Font.GothamBold,

        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
    }, content)

    State.StatusLabel = status

    local autoButton, fieldButton = Row(
        "AUTO",
        "FIELD",
        function(a, b, left)
            State.Mode = left and "AUTO" or "FIELD"

            State.Target = nil
            State.KeeperTarget = nil

            if State.Mode == "FIELD" then
                RemoveKeeperFacing()
            end

            a.BackgroundColor3 = left
                and Color3.fromRGB(120, 75, 30)
                or Color3.fromRGB(48, 48, 48)

            b.BackgroundColor3 = not left
                and Color3.fromRGB(120, 75, 30)
                or Color3.fromRGB(48, 48, 48)
        end
    )

    autoButton.BackgroundColor3 = Color3.fromRGB(120, 75, 30)

    Button("KEEPER MODE", function()
        State.Mode = "KEEPER"
        State.Role = "KEEPER"

        State.Target = nil
        State.KeeperTarget = nil

        SetupKeeperFacing()

        status.Text = "MODE: KEEPER"
    end)

    local attackA, attackB = Row(
        "ATTACK GOAL A",
        "ATTACK GOAL B",
        function(a, b, left)
            State.AttackGoal = left and "A" or "B"

            State.Target = nil
            State.KeeperTarget = nil

            a.BackgroundColor3 = left
                and Color3.fromRGB(120, 75, 30)
                or Color3.fromRGB(48, 48, 48)

            b.BackgroundColor3 = not left
                and Color3.fromRGB(120, 75, 30)
                or Color3.fromRGB(48, 48, 48)

            ScanGoals(true)
            CalculateShot()
            UpdateGoalMarkers()
        end
    )

    attackB.BackgroundColor3 = Color3.fromRGB(120, 75, 30)

    Button("START AUTO PLAYER", function()
        State.Active = true
        State.Ball = GetBall()

        ScanGoals(true)
        ScanWalls(true)
        ScanPlayers(true)

        State.Target = nil
        State.KeeperTarget = nil
        State.LastThink = 0

        if State.Humanoid then
            State.Humanoid.WalkSpeed = CONFIG.WALK_SPEED
            State.Humanoid.AutoRotate = true
        end

        if State.Mode == "KEEPER" then
            State.Role = "KEEPER"
            SetupKeeperFacing()
        end

        status.Text = "STATUS: RUNNING"
        status.TextColor3 = Color3.fromRGB(120, 215, 130)
    end)

    Button("STOP / MANUAL CONTROL", function()
        State.Active = false

        State.Target = nil
        State.KeeperTarget = nil

        RemoveKeeperFacing()

        if State.Humanoid then
            State.Humanoid:Move(Vector3.zero, false)
            State.Humanoid.AutoRotate = true
        end

        HideLine(State.ShotLine)
        HideLine(State.PredictionLine)

        status.Text = "STATUS: MANUAL"
        status.TextColor3 = Color3.fromRGB(230, 160, 65)
    end)

    Create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 27),

        BackgroundTransparency = 1,

        Text = "SPEED 23 | NATURAL CONTACT\nANGLE SHOTS | PREDICTIVE GOAL SAVES",

        TextColor3 = Color3.fromRGB(155, 155, 155),

        TextSize = 8,
        Font = Enum.Font.Gotham,

        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
    }, content)

    -- Dragging
    local dragging = false
    local dragStart
    local startPosition
    local dragInput

    AddConnection(top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch
        then
            dragging = true
            dragStart = input.Position
            startPosition = frame.Position
            dragInput = input
        end
    end))

    AddConnection(UserInputService.InputChanged:Connect(function(input)
        if not dragging then
            return
        end

        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        then
            local delta = input.Position - dragStart

            frame.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end))

    AddConnection(UserInputService.InputEnded:Connect(function(input)
        if input == dragInput
            or input.UserInputType == Enum.UserInputType.MouseButton1
        then
            dragging = false
            dragInput = nil
        end
    end))

    local launcher = Create("TextButton", {
        Name = "Launcher",

        Size = UDim2.fromOffset(43, 35),
        Position = UDim2.new(0, 18, 0.30, 0),

        BackgroundColor3 = Color3.fromRGB(35, 35, 35),

        Text = "CE",
        TextColor3 = Color3.fromRGB(230, 160, 65),

        TextSize = 14,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0,

        Visible = false,
    }, gui)

    Round(launcher, 8)
    Stroke(launcher)

    AddConnection(minimize.MouseButton1Click:Connect(function()
        frame.Visible = false
        launcher.Visible = true
    end))

    AddConnection(launcher.MouseButton1Click:Connect(function()
        frame.Visible = true
        launcher.Visible = false
    end))
end

--==============================================================
-- STATUS
--==============================================================

local function UpdateStatus()
    local label = State.StatusLabel

    if not label or not State.Active then
        return
    end

    if not State.Root or not State.Humanoid then
        label.Text = "WAITING FOR CHARACTER"
        return
    end

    if not State.Ball or not State.Ball.Parent then
        label.Text = "BALL NOT FOUND"
        return
    end

    local distance = Distance(
        State.Root.Position,
        State.Ball.Position
    )

    local shotText = State.Shot.Clear
        and "SHOT LANE OPEN"
        or "SHOT LANE BLOCKED"

    local opponentText = "NONE"

    if State.NearestOpponent then
        opponentText = string.format(
            "%s %.0f",
            State.NearestOpponent.Player.Name,
            State.NearestOpponentDistance
        )
    end

    local reachText = "REACH --"

    if State.OurReachTime < math.huge then
        reachText = string.format(
            "REACH %.2fs",
            State.OurReachTime
        )
    end

    local goalText =
        "A:" .. (State.GoalDetected.A and "FOUND" or "FALLBACK")
        .. " B:" .. (State.GoalDetected.B and "FOUND" or "FALLBACK")

    local roleText = State.Role

    if State.Role == "KEEPER" then
        roleText = "GK / " .. State.KeeperAction
    end

    local threatText = "NO GOAL THREAT"

    if State.GoalThreat then
        threatText = string.format(
            "GOAL THREAT %.2fs",
            State.GoalThreat.Time
        )
    end

    label.Text =
        "ROLE: " .. roleText
        .. "\nPHASE: " .. State.Phase
        .. "\nBALL: " .. string.format("%.1f", distance)
        .. " | " .. reachText
        .. "\n" .. shotText
        .. " | TEAM " .. #State.Teammates
        .. " / OPP " .. #State.Opponents
        .. "\nNEAR: " .. opponentText
        .. "\n" .. threatText
        .. "\nJUMP: " .. State.JumpReason
        .. "\nGOALS: " .. goalText
end

--==============================================================
-- CHARACTER SETUP
--==============================================================

local function SetupCharacter(character)
    RemoveKeeperFacing()

    State.Character = character

    State.Humanoid = character:WaitForChild(
        "Humanoid",
        10
    )

    State.Root = character:WaitForChild(
        "HumanoidRootPart",
        10
    )

    State.Target = nil
    State.KeeperTarget = nil

    if State.Humanoid then
        State.Humanoid.WalkSpeed = CONFIG.WALK_SPEED
        State.Humanoid.AutoRotate = true
    end

    task.delay(1, SetupControls)

    task.delay(1, function()
        ScanPlayers(true)

        if State.Mode == "KEEPER" then
            State.Role = "KEEPER"
            SetupKeeperFacing()
        end
    end)
end

if Player.Character then
    task.spawn(SetupCharacter, Player.Character)
end

AddConnection(Player.CharacterAdded:Connect(SetupCharacter))

--==============================================================
-- BUILD
--==============================================================

ScanGoals(true)
ScanWalls(true)

BuildMarkers()
BuildGUI()

UpdateGoalMarkers()

--==============================================================
-- THINK LOOP
--==============================================================

_G.ConnectEyesFootballV50Think =
    RunService.Heartbeat:Connect(function()
        if not State.Active then
            return
        end

        local now = os.clock()

        if now - State.LastThink >= CONFIG.THINK_INTERVAL then
            State.LastThink = now

            Think()
            UpdateVisuals()
            UpdateGoalMarkers()
        end
    end)

--==============================================================
-- MOVEMENT / JUMP LOOP
--==============================================================

RunService:BindToRenderStep(
    "ConnectEyesFootballV50Movement",
    Enum.RenderPriority.Input.Value + 1,
    function()
        if not State.Active then
            return
        end

        State.Ball = GetBall()

        if State.Role == "KEEPER" then
            UpdateKeeperFacing()
        end

        TryJump()
        UpdateMovement()
    end
)

--==============================================================
-- STATUS LOOP
--==============================================================

_G.ConnectEyesFootballV50Status =
    RunService.Heartbeat:Connect(function()
        UpdateStatus()
    end)

print("ConnectEyes Auto Football Player V50 loaded.")
