// Seattle New Business Licenses - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New restaurants and bars with a Seattle address
const run = await client.actor('Turboextract/seattle-new-business-licenses').call({
    "startedWithinDays": 90,
    "naicsCodes": [
        "722"
    ],
    "seattleAddressOnly": true,
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.businessName, item.industry, item.city);
}
