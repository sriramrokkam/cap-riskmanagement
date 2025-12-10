using {riskmanagement as rm} from '../db/rm';

@path: 'service/risk'
service RiskService {
    
    // Risks entity - authorization temporarily disabled for development
    // To enable: uncomment @restrict annotation below
    entity Risks /* @(restrict: [
        {
            grant: 'READ',
            to   : 'RiskViewer'
        },
        {
            grant: 'READ',
            to   : 'RiskAuditor'
        },
        {
            grant: [
                'READ',
                'WRITE'
            ],
            to   : 'RiskApprover'
        },
        {
            grant: [
                'READ',
                'WRITE',
                'UPDATE',
                'UPSERT',
                'DELETE'
            ],
            to   : 'RiskManager'
        }
    ]) */ as projection on rm.Risks;
    
    annotate Risks with @odata.draft.enabled;

    // Mitigations entity - authorization temporarily disabled for development
    // To enable: uncomment @restrict annotation below
    entity Mitigations /* @(restrict: [
        {
            grant: 'READ',
            to   : 'RiskViewer'
        },
        {
            grant: 'READ',
            to   : 'RiskAuditor'
        },
        {
            grant: [
                'READ',
                'WRITE'
            ],
            to   : 'RiskApprover'
        },
        {
            grant: '*',
            to   : 'RiskManager'
        }
    ]) */ as projection on rm.Mitigations;
    
    annotate Mitigations with @odata.draft.enabled;

    // BusinessPartners - read-only for all authenticated users
    @readonly
    entity BusinessPartners as projection on rm.BusinessPartners;
}
