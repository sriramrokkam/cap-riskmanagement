sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"rm/riskmanagement/test/integration/pages/MitigationsList",
	"rm/riskmanagement/test/integration/pages/MitigationsObjectPage"
], function (JourneyRunner, MitigationsList, MitigationsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('rm/riskmanagement') + '/test/flp.html#app-preview',
        pages: {
			onTheMitigationsList: MitigationsList,
			onTheMitigationsObjectPage: MitigationsObjectPage
        },
        async: true
    });

    return runner;
});

