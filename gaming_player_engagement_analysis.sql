-- 整体玩家概况
SELECT
    COUNT(*) AS TotalPlayers,
    ROUND(AVG(CAST(PlayTimeHours AS FLOAT)), 2) AS AvgPlayTimeHours,
    ROUND(AVG(CAST(SessionsPerWeek AS FLOAT)), 2) AS AvgSessionsPerWeek,
    ROUND(AVG(CAST(AvgSessionDurationMinutes AS FLOAT)), 2) AS AvgSessionDurationMinutes,
    ROUND(AVG(CAST(InGamePurchases AS FLOAT)) * 100, 2) AS PurchaseRate
FROM dbo.player_engagement;

-- 按 EngagementLevel 比较核心行为指标
SELECT
    EngagementLevel,
    COUNT(*) AS PlayerCount,
    CAST(ROUND(AVG(CAST(SessionsPerWeek AS FLOAT)), 2) AS DECIMAL(10,2)) AS AvgSessionsPerWeek,
    CAST(ROUND(AVG(CAST(AvgSessionDurationMinutes AS FLOAT)), 2) AS DECIMAL(10,2)) AS AvgSessionDurationMinutes,
    CAST(ROUND(AVG(CAST(PlayerLevel AS FLOAT)), 2) AS DECIMAL(10,2)) AS AvgPlayerLevel,
    CAST(ROUND(AVG(CAST(AchievementsUnlocked AS FLOAT)), 2) AS DECIMAL(10,2)) AS AvgAchievementsUnlocked,
    CAST(ROUND(AVG(CAST(InGamePurchases AS FLOAT)) * 100, 2) AS DECIMAL(10,2)) AS PurchaseRate
FROM dbo.player_engagement
GROUP BY EngagementLevel
ORDER BY
    CASE EngagementLevel
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END;

-- 玩家分层汇总
SELECT
    PlayerSegment,
    COUNT(*) AS PlayerCount,
    CAST(
        ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2)
        AS DECIMAL(10,2)
    ) AS PlayerShare,
    CAST(
        ROUND(AVG(CAST(SessionsPerWeek AS FLOAT)), 2)
        AS DECIMAL(10,2)
    ) AS AvgSessionsPerWeek,
    CAST(
        ROUND(AVG(CAST(AvgSessionDurationMinutes AS FLOAT)), 2)
        AS DECIMAL(10,2)
    ) AS AvgSessionDurationMinutes
FROM dbo.player_engagement
GROUP BY PlayerSegment
ORDER BY PlayerCount DESC;

-- 高参与未付费玩家的整体特征
SELECT
    COUNT(*) AS PlayerCount,
    CAST(ROUND(AVG(CAST(Age AS FLOAT)), 2) AS DECIMAL(10,2)) AS AvgAge,
    CAST(ROUND(AVG(CAST(PlayerLevel AS FLOAT)), 2) AS DECIMAL(10,2)) AS AvgPlayerLevel,
    CAST(ROUND(AVG(CAST(AchievementsUnlocked AS FLOAT)), 2) AS DECIMAL(10,2)) AS AvgAchievementsUnlocked,
    CAST(ROUND(AVG(CAST(SessionsPerWeek AS FLOAT)), 2) AS DECIMAL(10,2)) AS AvgSessionsPerWeek,
    CAST(ROUND(AVG(CAST(AvgSessionDurationMinutes AS FLOAT)), 2) AS DECIMAL(10,2)) AS AvgSessionDurationMinutes
FROM dbo.player_engagement
WHERE PlayerSegment = 'High Engagement Non-Payer';

-- 查看这批玩家最常玩的游戏类型
SELECT
    GameGenre,
    COUNT(*) AS PlayerCount,
    CAST(
        ROUND(
            COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
            2
        ) AS DECIMAL(10,2)
    ) AS PlayerShare
FROM dbo.player_engagement
WHERE PlayerSegment = 'High Engagement Non-Payer'
GROUP BY GameGenre
ORDER BY PlayerCount DESC;

-- 高参与未付费玩家的年龄组分布
SELECT
    AgeGroup,
    COUNT(*) AS PlayerCount,
    CAST(
        ROUND(
            COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
            2
        ) AS DECIMAL(10,2)
    ) AS PlayerShare
FROM dbo.player_engagement
WHERE PlayerSegment = 'High Engagement Non-Payer'
GROUP BY AgeGroup
ORDER BY
    CASE AgeGroup
        WHEN '15-24' THEN 1
        WHEN '25-34' THEN 2
        WHEN '35-44' THEN 3
        WHEN '45-49' THEN 4
    END;

-- 筛选优先触达的高参与未付费玩家
SELECT
    PlayerID,
    Age,
    Location,
    GameGenre,
    SessionsPerWeek,
    AvgSessionDurationMinutes,
    PlayerLevel,
    AchievementsUnlocked
FROM dbo.player_engagement
WHERE PlayerSegment = 'High Engagement Non-Payer'
  AND SessionsPerWeek >= 14
  AND AvgSessionDurationMinutes >= 120
  AND PlayerLevel >= 50
ORDER BY
    SessionsPerWeek DESC,
    AvgSessionDurationMinutes DESC,
    PlayerLevel DESC;

-- 统计优先触达玩家规模
WITH PriorityTargets AS (
    SELECT PlayerID
    FROM dbo.player_engagement
    WHERE PlayerSegment = 'High Engagement Non-Payer'
      AND SessionsPerWeek >= 14
      AND AvgSessionDurationMinutes >= 120
      AND PlayerLevel >= 50
)
SELECT
    COUNT(*) AS PriorityTargetCount,
    CAST(
        ROUND(
            COUNT(*) * 100.0 /
            (
                SELECT COUNT(*)
                FROM dbo.player_engagement
                WHERE PlayerSegment = 'High Engagement Non-Payer'
            ),
            2
        ) AS DECIMAL(10,2)
    ) AS ShareOfHighEngagementNonPayers
FROM PriorityTargets;




/*
关键结论与运营建议

1. 玩家参与度主要与每周游戏次数和单次游戏时长有关。
高参与玩家平均每周游戏 14.25 次，平均单次游戏时长为 131.92 分钟。
中参与玩家平均每周游戏 9.55 次，平均单次游戏时长为 89.86 分钟。
低参与玩家平均每周游戏 4.53 次，平均单次游戏时长为 66.88 分钟。

运营建议：
应优先根据玩家行为进行分层，尤其关注每周游戏次数和单次游戏时长。
对于低频玩家，可以设计累计登录奖励、每周任务和连续活跃奖励。
对于中参与玩家，可以通过阶段奖励和内容引导，推动其向高参与玩家转化。

2. 玩家等级和成就数量主要用于识别低参与玩家。
低参与玩家平均等级为 46.10，平均解锁成就数量为 22.66。
中参与和高参与玩家在平均等级和成就数量上的差异较小。

运营建议：
应优化低等级、低成就玩家的早期成长体验。
可以降低前期任务难度，并增加分阶段成长奖励。
不应只依靠玩家等级或成就数量区分中参与和高参与玩家。

3. 高参与不等于高付费。
低参与、中参与和高参与玩家的付费率分别为 19.73%、19.98% 和 20.65%。
三类玩家的付费率差异较小。

运营建议：
应将活跃提升和付费转化作为两个独立的运营目标。
需要单独识别高参与但尚未付费的玩家，并针对他们设计转化活动。

4. 高参与未付费玩家是最重要的潜在转化群体。
高参与未付费玩家共有 8,202 人。
他们占全部玩家的 20.49%，并占全部高参与玩家的约 79.4%。
他们平均每周游戏 14.28 次，平均单次游戏时长为 132.09 分钟，平均玩家等级为 50.69。

运营建议：
应优先针对这类玩家测试低门槛首购礼包、限定外观、个性化优惠或高活跃玩家专属奖励。
具体方案应通过 A/B 测试比较转化效果。

5. 中参与玩家是规模最大的培养群体。
中参与玩家共有 19,374 人，占全部玩家的 48.39%。

运营建议：
可以通过每周累计任务、阶段奖励、连续登录机制和内容推荐，
提高他们的游戏频率和单次游戏时长，推动其向高参与玩家转化。

6. 低参与玩家是主要的活跃提升对象。
低参与玩家共有 10,324 人，占全部玩家的 25.79%。
他们平均每周游戏 4.53 次，平均单次游戏时长为 66.88 分钟。

运营建议：
可针对该群体设计低门槛、短周期活动，
例如回流奖励、首次完成奖励、简单任务链和连续登录奖励。

7. 高参与付费玩家是核心维护人群。
高参与付费玩家共有 2,134 人，占全部玩家的 5.33%。

运营建议：
应通过专属奖励、稀有内容、会员权益、提前体验和高价值活动，
提高该群体的长期留存并降低流失风险。

8. 游戏类型不适合作为主要的付费转化依据。
高参与未付费玩家在 Strategy、Action、Sports、Simulation 和 RPG 五种游戏类型中的分布接近。

运营建议：
不应主要按照游戏类型进行付费转化定向。
应优先依据每周游戏次数、单次游戏时长、玩家等级和付费状态进行筛选。

9. 已筛选出优先触达玩家。
筛选条件为：
- PlayerSegment = 'High Engagement Non-Payer'
- SessionsPerWeek >= 14
- AvgSessionDurationMinutes >= 120
- PlayerLevel >= 50

最终筛选出 1,586 名优先触达玩家。
他们占全部高参与未付费玩家的 19.34%。

运营建议：
可以优先对这批玩家开展首购礼包、限定外观或个性化优惠的 A/B 测试。
这些阈值属于人为设定的业务规则，并非经过验证的最优标准，
因此需要通过实验进一步验证实际效果。

总体结论

玩家参与度主要由每周游戏次数和单次游戏时长区分。
年龄、游戏类型、游戏难度和付费状态的区分作用较弱。

建议采用以下运营策略：
- 提升低参与玩家的活跃度；
- 培养中参与玩家向高参与转化；
- 推动高参与未付费玩家完成付费转化；
- 重点维护高参与付费玩家。
*/