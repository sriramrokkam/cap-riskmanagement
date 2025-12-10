using RiskService as service from '../../srv/rm';
using from '../../db/rm';

// ========== Mitigations Annotations ==========
annotate service.Mitigations with @(
    UI.SelectionFields : [
        descr,
        owner,
        timeline,
    ],
    UI.HeaderInfo : {
        TypeName       : 'Mitigation',
        TypeNamePlural : 'Mitigations',
        Title          : {
            $Type : 'UI.DataField',
            Value : descr,
        },
        Description : {
            $Type : 'UI.DataField',
            Value : owner,
        },
    },
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Description',
            Value : descr,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Owner',
            Value : owner,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Timeline',
            Value : timeline,
        },
    ],
    UI.Facets : [
        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Mitigation Details',
            Target : '@UI.FieldGroup#MitigationDetails',
        },
    ],
    UI.FieldGroup #MitigationDetails : {
        $Type : 'UI.FieldGroupType',
        Data  : [
            {
                $Type : 'UI.DataField',
                Label : 'Description',
                Value : descr,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Owner',
                Value : owner,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Timeline',
                Value : timeline,
            },
        ],
    },
);

// ========== Risks Annotations ==========
annotate service.Risks with @(
    UI.SelectionFields : [
        title,
        owner,
        prio.code,
        impact,
    ],
    UI.HeaderInfo : {
        TypeName       : 'Risk',
        TypeNamePlural : 'Risks',
        Title          : {
            $Type : 'UI.DataField',
            Value : title,
        },
        Description : {
            $Type : 'UI.DataField',
            Value : descr,
        },
        TypeImageUrl : 'sap-icon://ai',
    },
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Title',
            Value : title,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Owner',
            Value : owner,
        },
        {
            $Type       : 'UI.DataField',
            Label       : 'Priority',
            Value       : prio.code,
            Criticality : PrioCriticality,
            CriticalityRepresentation : #WithIcon,
        },
        {
            $Type       : 'UI.DataField',
            Label       : 'Impact',
            Value       : impact,
            Criticality : criticality,
            CriticalityRepresentation : #WithIcon,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Description',
            Value : descr,
        },
    ],
    UI.Facets : [
        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Risk Details',
            Target : '@UI.FieldGroup#RiskDetails',
        },
    ],
    UI.FieldGroup #RiskDetails : {
        $Type : 'UI.FieldGroupType',
        Data  : [
            {
                $Type : 'UI.DataField',
                Label : 'Title',
                Value : title,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Description',
                Value : descr,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Owner',
                Value : owner,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Impact',
                Value : impact,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Priority',
                Value : prio_code,
            },
        ],
    },
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>RiskHeader}',
            ID : 'RiskHeader',
            Target : '@UI.FieldGroup#RiskHeader',
        },
    ],
    UI.FieldGroup #H1Headers : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
    UI.FieldGroup #RiskHeader : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : title,
            },
        ],
    },
);

// ========== Field Labels ==========
annotate service.Risks with {
    title  @(
        Common.Label : 'Title',
        Common.FieldControl : #Mandatory,
    );
    descr  @Common.Label : 'Description';
    owner  @Common.Label : 'Owner';
    impact @Common.Label : 'Impact';
    prio   @Common.Label : 'Priority';
};

annotate service.Mitigations with {
    descr    @Common.Label : 'Description';
    owner    @Common.Label : 'Owner';
    timeline @Common.Label : 'Timeline';
};

annotate service.Priority with {
    code @Common.Label : 'Priority'
};

