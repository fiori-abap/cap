// const cds = require('@sap/cds');

// module.exports = cds.service.impl(async function () {
//     const remote = await cds.connect.to('carrier_service');

//     this.on('READ', 'Carriers', req => {
//         return remote.run(req.query);
//     });
// });

import cds from '@sap/cds';

export default cds.service.impl(async function () {
    const remote = await cds.connect.to('carrier_service');

    this.on('READ', 'Carriers', async (req) => {
        return remote.run(req.query);
    });
});