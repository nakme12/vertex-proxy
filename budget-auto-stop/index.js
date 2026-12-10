const { CloudBillingClient } = require("@google-cloud/billing").v1;

const billing = new CloudBillingClient();
const PROJECT_ID = process.env.GCP_PROJECT || process.env.GOOGLE_CLOUD_PROJECT;
const HARD_CAP = Number(process.env.HARD_CAP_INR || 26500);

exports.stopBilling = async (pubsubEvent) => {
  const data = pubsubEvent.data
    ? JSON.parse(Buffer.from(pubsubEvent.data, "base64").toString())
    : {};

  const cost = Number(data.costAmount || 0);
  const budget = Number(data.budgetAmount || HARD_CAP);
  console.log(`Budget check: cost=${cost}, budget=${budget}, hardCap=${HARD_CAP}`);

  if (cost < HARD_CAP && cost < budget) {
    console.log("Under limit. Keeping billing enabled.");
    return;
  }

  const name = `projects/${PROJECT_ID}`;
  const [info] = await billing.getProjectBillingInfo({ name });
  if (!info.billingEnabled) {
    console.log("Billing already disabled.");
    return;
  }

  await billing.updateProjectBillingInfo({
    name,
    projectBillingInfo: { billingAccountName: "" },
  });
  console.log(`HARD CAP REACHED (${cost}). Billing disabled for ${PROJECT_ID}!`);
};
