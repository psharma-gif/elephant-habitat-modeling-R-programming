# elephant-habitat-modeling-R-programming
Statistical modeling of Asian elephant habitat suitability using boosted regression trees in R, integrating field observations with environmental and topographic data.
# Asian Elephant Habitat Suitability: Statistical Analysis in R

I led this study to examine how vegetation, climate, and topography are associated with wild Asian elephant occurrence in Parsa National Park and its buffer zone, Nepal. The research formed my undergraduate thesis and resulted in a first-author peer-reviewed publication.

This repository shares the analysis dataset, original R script, and selected figures. It demonstrates my experience combining field and environmental data, applying statistical models in R, and communicating research findings.

## Research questions

- Which environmental variables are associated with elephant occurrence?
- How do habitat relationships vary across environmental conditions?
- How can these findings support conservation planning?

## Workflow

![Research workflow](Workflow.jpg)

## Data

The analysis table contains 67 observations: 22 elephant presence and 45 absence records.

Predictors include elevation, slope, aspect, temperature, precipitation, dominant vegetation, habitat preference, ground cover, crown cover, and substrate conditions.

The original study combined vegetation surveys and GPS observations with climatic data from WorldClim and topographic information derived from a JAXA digital elevation model.

## Statistical methods

I used boosted regression trees in R through the `dismo` and `gbm` packages to examine nonlinear habitat relationships.

The workflow includes:

- Preparing continuous and categorical predictors
- Examining relationships among variables
- Fitting boosted regression trees with a Bernoulli response
- Evaluating model performance using internal cross-validation
- Examining predictor simplification
- Interpreting relative predictor influence and partial dependence plots
- Exploring interactions between predictors

## My contribution

I planned and conducted the research, collected field observations with collaborators, worked on environmental data preparation, conducted the statistical analysis, and contributed to interpretation and manuscript preparation. I am the first and corresponding author of the published study.

## Files

| File | Description |
|---|---|
| `2_BRT_BScThesis_v4.R` | Original R script for model fitting, simplification, and diagnostic plots |
| `model.data.csv` | Analysis dataset containing occurrence records and predictors |
| `Workflow.jpg` | Project workflow |
| `summary_lr0.001tc5bf0.5.tiff` | Relative predictor influence from the model refit |
| `GBMPLOT_lr0.001tc5bf0.5.tiff` | Partial dependence plots |
| `GBMPLOTFITS_lr0.001tc5bf0.5.tiff` | Fitted-response diagnostic plots |
| `PairsBetweenIndependentVariables.tiff` | Pairwise predictor diagnostic |
| `ndrop_lr0.001tc5bf0.5.tiff` | Predictor simplification diagnostic |

## Interpretation and limitations

The analysis examines statistical associations rather than causal effects. Model performance was limited, and the study represents one field season. Imperfect detection and spatially blocked validation were not explicitly addressed.

The original script includes a full model and a simplified refit with different bag-fraction settings. Numerical results should therefore be associated with the relevant model version.

Original raster layers and the landscape mapping workflow are not included.

## Running the code

The R script is provided as a historical research record. Before running it, update its working-directory path and review package installation and compatibility requirements.

The script contains the original modeling settings and comments. Supplied figures are historical outputs rather than results from a newly verified run.

## Skills demonstrated

R programming, statistical modeling, ecological data analysis, GIS data integration, model evaluation, scientific visualization, research interpretation, and collaborative scientific writing.

## Publication

Sharma, P., Adhikari, H., Tripathi, S., Ram, A. K., & Bhattarai, R. (2019).
Habitat suitability modeling of Asian Elephant *Elephas maximus*
(Mammalia: Proboscidea: Elephantidae) in Parsa National Park, Nepal
and its buffer zone. *Journal of Threatened Taxa*, 11(13), 14643–14654.

[Read the paper](https://doi.org/10.11609/jott.4467.11.13.14643-14654)
