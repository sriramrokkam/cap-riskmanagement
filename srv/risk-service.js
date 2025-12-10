// Import the cds facade object (https://cap.cloud.sap/docs/node.js/cds-facade)
const cds = require("@sap/cds");

// The service implementation with all service handlers
module.exports = cds.service.impl(async function () {
  // Define constants for the Risk and BusinessPartner entities from the service
  const { Risks, BusinessPartners } = this.entities;

  // Hook executed after READ on Risks
  this.after("READ", Risks, (data) => {
    const risks = Array.isArray(data) ? data : [data]; // Normalize data to array

    risks.forEach((risk) => {
      // Iterate over risks to enrich virtual fields
      // Set criticality based on impact
      if (risk.impact >= 100000) {
        risk.criticality = 1;
      } else {
        risk.criticality = 2;
      }

      // Set criticality for priority
      switch (risk.prio_code) {
        case "H":
          risk.PrioCriticality = 1;
          break;
        case "M":
          risk.PrioCriticality = 2;
          break;
        case "L":
          risk.PrioCriticality = 3;
          break;
        default:
          break;
      }
    });
  });

  // Connect to remote service
  const BPsrv = await cds.connect.to("API_BUSINESS_PARTNER");

  // Event-handler for read-events on the BusinessPartners entity.
  // Each request to the API Business Hub requires the apikey in the header.
  this.on("READ", BusinessPartners, async (req) => {
    // The API Sandbox returns a lot of business partners with empty names.
    // We don't want them in our application
    req.query.where("LastName <> '' and FirstName <> '' ");
    return await BPsrv.transaction(req).send({
      query: req.query,
      headers: {
        apikey: process.env.apikey,
      },
    });
  });
});

