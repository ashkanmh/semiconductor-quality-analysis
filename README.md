# semiconductor-quality-analysis

# Semiconductor Quality Analysis — Process Variable Impact on Batch Outcomes

End-to-end data analysis project identifying which process variables 
most strongly predict product quality failures in semiconductor 
manufacturing, using a dataset of 1,567 production batches and 
590 process measurements.

## Live Dashboard
👉 [View Interactive Tableau Dashboard](https://public.tableau.com/views/SemiconductorQualityAnalysis/SemiconductorQualityAna)

## Business Problem

A semiconductor factory records 590 process variables for every 
production batch. Only 6.6% of batches pass quality control. 
The key questions are:

1. Which process variables differ most between passing and failing batches?
2. Is there a measurable threshold below which failure becomes near-certain?
3. Can we identify the smallest set of variables that best predicts quality?

## Dataset

**Source:** UCI SECOM Manufacturing Dataset  
**Size:** 1,567 production batches, 590 process variables  
**Overall pass rate:** 6.64% (104 passed, 1,463 failed)  
**Challenge:** 91% of columns had missing values requiring careful cleaning

## Tools Used

| Tool | Purpose |
|------|---------|
| Python (pandas, matplotlib) | Data cleaning, feature analysis, visualisation |
| SQL (SQLite) | Business queries and threshold analysis |
| Tableau Public | Interactive dashboard |
| Jupyter Notebook | Analysis environment |

## Data Cleaning Approach

The raw dataset had significant quality issues:
- 538 of 590 columns had missing values
- Some columns were 91% missing (sensors essentially offline)
- Several columns had zero variance (no analytical value)

**Cleaning steps:**
1. Dropped columns with more than 50% missing values — reduced from 590 to 447 columns
2. Dropped zero variance columns
3. Filled remaining missing values with column median
4. Final clean dataset: 1,567 rows × 448 columns, zero missing values

## Key Findings

### 1. Variable 59 is the strongest quality predictor
Passing batches average 8.51 on Variable 59 versus 2.55 for failing 
batches — more than 3x higher. When Variable 59 drops below 4.0, 
the failure rate is 96.1%. This single variable provides a clear, 
actionable quality threshold.

### 2. 73.8% of all batches run in the danger zone
1,156 out of 1,567 batches run Variable 59 below the 4.0 threshold, 
and 96.1% of those fail. This suggests a systemic process control 
issue rather than random variation.

### 3. A cluster of related variables all point the same direction
Variables 510, 431, 430, and 434 all show consistently higher values 
in passing batches. Variable 510 shows the largest absolute difference 
— passing batches average 74.3 versus 54.4 for failing ones (37% higher). 
These variables likely represent related parameters from the same 
production stage.

### 4. The problem is systemic not random
With a 93.4% failure rate and clear variable thresholds, this is not 
a random quality problem — it is a process control problem. The passing 
batches are not lucky — they are running at consistently different 
process conditions.

## Recommendations

1. **Implement real-time monitoring of Variable 59** — alert operators 
when it drops below 4.0. This single intervention could significantly 
reduce the 93.4% failure rate.

2. **Investigate the Variable 510/431/430/434 cluster** — these variables 
move together suggesting a shared upstream cause. Identifying and 
controlling that cause would address multiple failure drivers simultaneously.

3. **Conduct a process audit** — a 93.4% failure rate indicates the 
standard operating conditions are misaligned with quality requirements. 
This requires an engineering review of target process parameters, 
not just monitoring.

## How to Run

1. Clone this repository
2. Install dependencies: `pip install pandas matplotlib jupyter`
3. Open `quality_analysis.ipynb` in Jupyter Notebook
4. Run all cells in order
5. View the live dashboard at the link above
