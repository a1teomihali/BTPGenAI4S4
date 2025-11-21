sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"customermessagesapp/test/integration/pages/CustomerMessagesList",
	"customermessagesapp/test/integration/pages/CustomerMessagesObjectPage"
], function (JourneyRunner, CustomerMessagesList, CustomerMessagesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('customermessagesapp') + '/test/flpSandbox.html#customermessagesapp-tile',
        pages: {
			onTheCustomerMessagesList: CustomerMessagesList,
			onTheCustomerMessagesObjectPage: CustomerMessagesObjectPage
        },
        async: true
    });

    return runner;
});

