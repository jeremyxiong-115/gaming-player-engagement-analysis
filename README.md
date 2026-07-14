# 在线游戏玩家参与度分析

## 项目简介

本项目基于一份包含 40,034 名玩家记录的在线游戏行为数据集，使用 Excel、Python、SQL Server 和 Tableau 对玩家参与度、付费行为和玩家分层进行分析。

本项目的主要目标包括：

- 识别与玩家参与度相关的关键行为指标
- 比较不同参与度玩家的游戏行为和付费率
- 根据玩家行为进行运营分层
- 识别高参与但尚未付费的潜在转化玩家
- 为玩家活跃提升、付费转化和核心用户维护提出运营建议

## 项目链接

- [查看 Tableau Public 在线 Dashboard](https://public.tableau.com/app/profile/jeremy.xio/viz/gaming_player_engagement_dashboard/PlayerEngagementDashboard)
- 数据来源：[Predict Online Gaming Behavior Dataset](https://www.kaggle.com/datasets/rabieelkharoua/predict-online-gaming-behavior-dataset)

## 使用工具

- Excel
- Python
  - Pandas
  - NumPy
  - Matplotlib
- SQL Server
- Tableau Public
- Jupyter Notebook

## 数据集概况

数据集包含：

- 40,034 名玩家
- 13 个原始字段
- 4 个通过 Python 新增的分析字段

主要原始字段包括：

- Player ID
- Age
- Gender
- Location
- Game Genre
- Play Time Hours
- In Game Purchases
- Game Difficulty
- Sessions Per Week
- Avg Session Duration Minutes
- Player Level
- Achievements Unlocked
- Engagement Level

通过 Python 新增的字段包括：

- Age Group
- Purchase Status
- Session Frequency Group
- Player Segment

## 项目流程

### 1. Excel 数据检查与初步分析

使用 Excel 完成以下工作：

- 建立数据字典
- 检查缺失值
- 检查重复记录
- 检查数值范围
- 检查分类变量分布
- 使用数据透视表进行初步分析
- 比较不同参与度玩家的核心行为指标

初步检查结果：

- 数据中没有缺失值
- 数据中没有重复记录
- 玩家年龄范围为 15 至 49 岁
- 整体付费率约为 20.09%

### 2. Python 数据清洗与玩家分层

使用 Python 完成以下工作：

- 检查数据类型和数据质量
- 建立年龄分组
- 建立付费状态分类
- 建立游戏频率分组
- 设置参与度顺序
- 建立玩家运营分层
- 进行交叉表分析
- 绘制行为指标图表
- 导出分析就绪数据集

玩家被划分为以下四类：

- Medium Engagement Player
- Low Engagement Player
- High Engagement Non-Payer
- High Engagement Payer

玩家分层结果如下：

| 玩家分层 | 玩家人数 | 占比 |
|---|---:|---:|
| Medium Engagement Player | 19,374 | 48.39% |
| Low Engagement Player | 10,324 | 25.79% |
| High Engagement Non-Payer | 8,202 | 20.49% |
| High Engagement Payer | 2,134 | 5.33% |

### 3. SQL 业务分析

使用 SQL Server 完成以下工作：

- 汇总整体玩家指标
- 比较不同参与度玩家的行为
- 分析不同玩家分层的规模和占比
- 建立高参与未付费玩家画像
- 分析目标玩家的游戏类型分布
- 筛选优先触达玩家
- 计算优先触达人群占比

SQL 分析中使用的主要方法包括：

- `GROUP BY`
- `CASE WHEN`
- 聚合函数
- 子查询
- 公用表表达式 CTE
- 窗口函数
- 百分比计算
- 条件筛选与排序

### 4. Tableau Dashboard

最终 Tableau Dashboard 包含以下内容：

- Total Players
- Purchase Rate
- Priority Target Players
- Average Sessions by Engagement
- Average Session Duration by Engagement
- Player Segment Distribution
- Purchase Rate by Engagement
- Genre Distribution of High Engagement Non-Payers

## 关键结论

### 1. 玩家参与度主要与游戏频率和单次游戏时长有关

不同参与度玩家的平均每周游戏次数：

| 参与度 | 平均每周游戏次数 |
|---|---:|
| Low | 4.53 |
| Medium | 9.55 |
| High | 14.25 |

不同参与度玩家的平均单次游戏时长：

| 参与度 | 平均单次游戏时长 |
|---|---:|
| Low | 66.88 分钟 |
| Medium | 89.86 分钟 |
| High | 131.92 分钟 |

高参与玩家不仅游戏频率更高，平均单次游戏时间也明显更长。因此，每周游戏次数和单次游戏时长是区分玩家参与度的重要行为指标。

### 2. 高参与不等于高付费

不同参与度玩家的付费率如下：

| 参与度 | 付费率 |
|---|---:|
| Low | 19.73% |
| Medium | 19.98% |
| High | 20.65% |

三类玩家的付费率都接近 20%，差异较小。这说明高参与玩家不一定已经发生付费，活跃提升和付费转化应作为两个不同的运营目标。

### 3. 高参与未付费玩家是主要潜在转化群体

高参与未付费玩家共有 8,202 人，占全部玩家的 20.49%，并占全部高参与玩家的约 79.4%。

该群体平均表现为：

- 每周游戏 14.28 次
- 平均单次游戏时长为 132.09 分钟
- 平均玩家等级为 50.69
- 平均解锁成就数为 25.04

这类玩家已经在游戏中投入了较多时间，但尚未完成付费，因此是重要的潜在付费转化群体。

### 4. 中参与玩家是规模最大的培养群体

中参与玩家共有 19,374 人，占全部玩家的 48.39%，是规模最大的玩家分层。

这类玩家已经具备一定的活跃基础，但游戏频率和单次游戏时长仍低于高参与玩家，因此适合通过任务和奖励机制进一步培养。

### 5. 低参与玩家是主要的活跃提升对象

低参与玩家共有 10,324 人，占全部玩家的 25.79%。

该群体平均每周游戏 4.53 次，平均单次游戏时长为 66.88 分钟，明显低于其他玩家分层。

因此，低参与玩家是回流活动、连续登录奖励和低门槛任务的主要目标群体。

### 6. 游戏类型不是主要的转化区分因素

高参与未付费玩家在不同游戏类型中的人数如下：

| 游戏类型 | 玩家人数 |
|---|---:|
| Strategy | 1,660 |
| Action | 1,658 |
| Sports | 1,658 |
| Simulation | 1,648 |
| RPG | 1,578 |

不同游戏类型中的人数非常接近，说明游戏类型不是区分高参与未付费玩家的主要因素。

因此，付费转化活动不应只根据游戏类型进行定向，而应优先依据玩家行为指标进行筛选。

### 7. 筛选出 1,586 名优先触达玩家

优先触达玩家的筛选条件为：

```text
Player Segment = High Engagement Non-Payer
Sessions Per Week >= 14
Avg Session Duration Minutes >= 120
Player Level >= 50
```

最终筛选结果：

- 优先触达玩家人数：1,586
- 占全部高参与未付费玩家的比例：19.34%

这些玩家同时具有高频率、长时长和较高等级的特征，可以作为首购活动和个性化优惠测试的优先目标群体。

需要注意的是，这些筛选条件属于人为设定的业务规则，并不代表已经验证的最优标准，因此仍需要通过 A/B 测试验证实际效果。

## 运营建议

### 低参与玩家

建议采用：

- 回流奖励
- 连续登录奖励
- 低门槛任务
- 首次完成奖励
- 短周期任务链

目标是降低玩家重新进入游戏的门槛，并提高短期活跃度。

### 中参与玩家

建议采用：

- 每周累计任务
- 阶段奖励
- 连续活跃奖励
- 内容推荐
- 成长路径引导

目标是提高玩家的游戏频率和单次游戏时长，推动其向高参与玩家转化。

### 高参与未付费玩家

建议测试：

- 低门槛首购礼包
- 限定外观
- 个性化优惠
- 高活跃玩家专属奖励
- 限时付费活动

可以优先对筛选出的 1,586 名玩家开展 A/B 测试，并比较不同活动方案的付费转化率。

### 高参与付费玩家

建议提供：

- 专属奖励
- 稀有内容
- 会员权益
- 提前体验
- 高价值活动

目标是提高核心付费玩家的长期留存，并降低流失风险。

## 总体结论

本项目发现，玩家参与度主要由每周游戏次数和平均单次游戏时长区分，而年龄、游戏类型、游戏难度和付费状态的区分作用相对较弱。

建议运营团队根据玩家行为进行分层，并采用不同策略：

- 提升低参与玩家的活跃度
- 培养中参与玩家向高参与转化
- 推动高参与未付费玩家完成首次付费
- 重点维护高参与付费玩家

## 项目文件结构

```text
gaming-player-engagement-analysis/
│
├── gaming_player_engagement_analysis.ipynb
├── gaming_player_engagement_analysis.sql
├── gaming_player_engagement_dashboard.twbx
├── online_gaming_behavior_dataset.csv
├── online_gaming_behavior_analysis_ready.csv
├── online_gaming_behavior_dataset_analysis.xlsx
├── online_gaming_behavior_dataset_data_dictionary.xlsx
├── python_stage_key_findings.xlsx
└── README.md
```

## 文件说明

| 文件 | 说明 |
|---|---|
| gaming_player_engagement_analysis.ipynb | Python 数据清洗、玩家分层、分析和可视化 |
| gaming_player_engagement_analysis.sql | SQL 业务分析和优先触达玩家筛选 |
| gaming_player_engagement_dashboard.twbx | Tableau 打包工作簿 |
| online_gaming_behavior_dataset.csv | 原始数据集 |
| online_gaming_behavior_analysis_ready.csv | Python 处理后的分析就绪数据 |
| online_gaming_behavior_dataset_analysis.xlsx | Excel 数据检查和数据透视分析 |
| online_gaming_behavior_dataset_data_dictionary.xlsx | 数据字典 |
| python_stage_key_findings.xlsx | Python 阶段关键结论汇总 |

## 项目限制

- 数据集中没有日期字段，因此无法分析留存率、流失率和玩家生命周期趋势。
- `In Game Purchases` 只表示玩家是否付费，没有提供具体消费金额。
- 当前结果反映的是变量之间的关联，不能证明因果关系。
- 优先触达玩家的筛选阈值是人为设定的业务规则，需要通过实验进一步验证。
- 部分变量的分布较为均衡，该数据集可能具有模拟数据特征，因此结论还需要结合真实业务数据进行验证。
---

# English Version

# Online Gaming Player Engagement Analysis

## Project Overview

This project analyzes an online gaming behavior dataset containing 40,034 player records. Excel, Python, SQL Server, and Tableau were used to examine player engagement, purchasing behavior, and player segmentation.

The main objectives of this project were to:

- Identify the key behavioral indicators associated with player engagement
- Compare gaming behavior and purchase rates across engagement levels
- Segment players based on their behavior
- Identify highly engaged players who have not yet made a purchase
- Provide recommendations for engagement growth, payment conversion, and core-player retention

## Project Links

- [View the Tableau Public Dashboard](https://public.tableau.com/app/profile/jeremy.xio/viz/gaming_player_engagement_dashboard/PlayerEngagementDashboard)
- [Dataset Source: Predict Online Gaming Behavior Dataset](https://www.kaggle.com/datasets/rabieelkharoua/predict-online-gaming-behavior-dataset)

## Tools Used

- Excel
- Python
  - Pandas
  - NumPy
  - Matplotlib
- SQL Server
- Tableau Public
- Jupyter Notebook

## Dataset Overview

The dataset contains:

- 40,034 players
- 13 original variables
- 4 additional analytical variables created in Python

The original variables include:

- Player ID
- Age
- Gender
- Location
- Game Genre
- Play Time Hours
- In Game Purchases
- Game Difficulty
- Sessions Per Week
- Avg Session Duration Minutes
- Player Level
- Achievements Unlocked
- Engagement Level

The additional variables created in Python include:

- Age Group
- Purchase Status
- Session Frequency Group
- Player Segment

## Project Workflow

### 1. Excel Data Validation and Initial Analysis

Excel was used to complete the following tasks:

- Create a data dictionary
- Check for missing values
- Check for duplicate records
- Validate numerical ranges
- Review categorical variable distributions
- Perform initial analysis with pivot tables
- Compare core behavioral indicators across engagement levels

Initial data-validation results:

- No missing values were found
- No duplicate records were found
- Player ages ranged from 15 to 49
- The overall purchase rate was approximately 20.09%

### 2. Python Data Preparation and Player Segmentation

Python was used to complete the following tasks:

- Validate data types and data quality
- Create age groups
- Classify purchase status
- Create session-frequency groups
- Set the engagement-level order
- Build operational player segments
- Perform cross-tabulation analysis
- Visualize behavioral indicators
- Export an analysis-ready dataset

Players were divided into four segments:

- Medium Engagement Player
- Low Engagement Player
- High Engagement Non-Payer
- High Engagement Payer

The segmentation results were:

| Player Segment | Player Count | Share |
|---|---:|---:|
| Medium Engagement Player | 19,374 | 48.39% |
| Low Engagement Player | 10,324 | 25.79% |
| High Engagement Non-Payer | 8,202 | 20.49% |
| High Engagement Payer | 2,134 | 5.33% |

### 3. SQL Business Analysis

SQL Server was used to complete the following tasks:

- Summarize overall player metrics
- Compare player behavior across engagement levels
- Analyze the size and share of each player segment
- Profile high-engagement non-payers
- Analyze game genre distribution within the target segment
- Identify priority target players
- Calculate the share of the priority target group

The main SQL methods used included:

- `GROUP BY`
- `CASE WHEN`
- Aggregate functions
- Subqueries
- Common Table Expressions
- Window functions
- Percentage calculations
- Conditional filtering and sorting

### 4. Tableau Dashboard

The final Tableau Dashboard includes:

- Total Players
- Purchase Rate
- Priority Target Players
- Average Sessions by Engagement
- Average Session Duration by Engagement
- Player Segment Distribution
- Purchase Rate by Engagement
- Genre Distribution of High Engagement Non-Payers

## Key Findings

### 1. Player engagement is mainly associated with session frequency and session duration

Average weekly sessions by engagement level:

| Engagement Level | Average Sessions per Week |
|---|---:|
| Low | 4.53 |
| Medium | 9.55 |
| High | 14.25 |

Average session duration by engagement level:

| Engagement Level | Average Session Duration |
|---|---:|
| Low | 66.88 minutes |
| Medium | 89.86 minutes |
| High | 131.92 minutes |

Highly engaged players not only play more frequently, but also spend substantially more time in each session. Therefore, weekly session frequency and average session duration are important indicators for distinguishing player engagement.

### 2. High engagement does not necessarily mean high payment

Purchase rates across engagement levels were:

| Engagement Level | Purchase Rate |
|---|---:|
| Low | 19.73% |
| Medium | 19.98% |
| High | 20.65% |

All three groups had purchase rates close to 20%, and the differences were small. This suggests that a highly engaged player is not necessarily a paying player. Engagement growth and payment conversion should therefore be treated as separate operational goals.

### 3. High-engagement non-payers are the main potential conversion segment

There were 8,202 high-engagement non-payers. They represented 20.49% of all players and approximately 79.4% of all highly engaged players.

On average, this group had:

- 14.28 sessions per week
- 132.09 minutes per session
- An average player level of 50.69
- An average of 25.04 achievements unlocked

These players already invested substantial time in the game but had not yet made a purchase, making them an important conversion opportunity.

### 4. Medium-engagement players are the largest development segment

There were 19,374 medium-engagement players, representing 48.39% of all players.

This group already had a moderate level of activity, but its session frequency and session duration were still lower than those of highly engaged players. This segment is therefore suitable for further development through missions, rewards, and content guidance.

### 5. Low-engagement players are the main engagement-growth segment

There were 10,324 low-engagement players, representing 25.79% of all players.

This group averaged 4.53 sessions per week and 66.88 minutes per session, which was substantially lower than the other player segments.

Low-engagement players should therefore be the main target for comeback campaigns, consecutive login rewards, and low-barrier missions.

### 6. Game genre is not a strong conversion indicator

The distribution of high-engagement non-payers across game genres was:

| Game Genre | Player Count |
|---|---:|
| Strategy | 1,660 |
| Action | 1,658 |
| Sports | 1,658 |
| Simulation | 1,648 |
| RPG | 1,578 |

The player counts were very similar across genres, suggesting that game genre is not a strong factor for distinguishing high-engagement non-payers.

Conversion campaigns should therefore not rely mainly on game genre. Behavioral indicators should be prioritized instead.

### 7. A priority target group of 1,586 players was identified

The priority target group was defined using the following business rules:

```text
Player Segment = High Engagement Non-Payer
Sessions Per Week >= 14
Avg Session Duration Minutes >= 120
Player Level >= 50
```

The final results were:

- Priority target players: 1,586
- Share of all high-engagement non-payers: 19.34%

These players showed high session frequency, long session duration, and relatively high player levels. They can be used as the first target group for testing first-purchase campaigns and personalized offers.

These thresholds were manually defined business rules rather than proven optimal cutoffs. Their effectiveness should therefore be validated through A/B testing.

## Business Recommendations

### Low-Engagement Players

Recommended strategies:

- Comeback rewards
- Consecutive login rewards
- Low-barrier missions
- First-completion rewards
- Short mission chains

The goal is to reduce the effort required to return to the game and improve short-term activity.

### Medium-Engagement Players

Recommended strategies:

- Weekly cumulative missions
- Staged rewards
- Consecutive activity rewards
- Content recommendations
- Progression guidance

The goal is to increase session frequency and session duration and move these players toward high engagement.

### High-Engagement Non-Payers

Recommended tests:

- Low-entry first-purchase bundles
- Limited cosmetic items
- Personalized discounts
- Exclusive rewards for highly active players
- Limited-time purchase campaigns

The 1,586 priority target players can be used as the initial audience for A/B testing. Different campaigns can then be compared based on purchase conversion rates.

### High-Engagement Payers

Recommended strategies:

- Exclusive rewards
- Rare content
- Membership benefits
- Early access
- High-value events

The goal is to improve long-term retention among core paying players and reduce the risk of churn.

## Overall Conclusion

This project found that player engagement is mainly distinguished by weekly session frequency and average session duration. Age, game genre, game difficulty, and purchase status provided relatively limited separation.

The recommended operational strategy is to:

- Improve engagement among low-engagement players
- Develop medium-engagement players toward high engagement
- Convert high-engagement non-payers into paying players
- Retain high-engagement payers

## Project Structure

```text
gaming-player-engagement-analysis/
│
├── gaming_player_engagement_analysis.ipynb
├── gaming_player_engagement_analysis.sql
├── gaming_player_engagement_dashboard.twbx
├── online_gaming_behavior_dataset.csv
├── online_gaming_behavior_analysis_ready.csv
├── online_gaming_behavior_dataset_analysis.xlsx
├── online_gaming_behavior_dataset_data_dictionary.xlsx
├── python_stage_key_findings.xlsx
└── README.md
```

## File Descriptions

| File | Description |
|---|---|
| gaming_player_engagement_analysis.ipynb | Python data preparation, player segmentation, analysis, and visualization |
| gaming_player_engagement_analysis.sql | SQL business analysis and priority target-player selection |
| gaming_player_engagement_dashboard.twbx | Packaged Tableau workbook |
| online_gaming_behavior_dataset.csv | Original dataset |
| online_gaming_behavior_analysis_ready.csv | Analysis-ready dataset created in Python |
| online_gaming_behavior_dataset_analysis.xlsx | Excel data validation and pivot-table analysis |
| online_gaming_behavior_dataset_data_dictionary.xlsx | Data dictionary |
| python_stage_key_findings.xlsx | Summary of key findings from the Python stage |

## Limitations

- The dataset does not include date variables, so retention, churn, and player lifecycle trends could not be analyzed.
- `In Game Purchases` only indicates whether a player made a purchase and does not include purchase amounts.
- The results show associations rather than causal relationships.
- The priority target thresholds were manually defined business rules and require experimental validation.
- Some variables were distributed very evenly, which may indicate that the dataset has simulated characteristics. The findings should therefore be validated with real operational data.
