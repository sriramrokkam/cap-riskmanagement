
using from './riskmanagement/annotations';
annotate RiskService.Risks with @(
    UI.SelectionFields : [
        prio.code,
        miti.descr,
    ]
);

