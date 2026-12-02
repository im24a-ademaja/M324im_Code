'use strict';

const express = require('express');
const bodyParser = require('body-parser');
const cors = require("cors");

const app = express();
app.use(cors({ origin: '*' }));
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

require('./api.trafficlight')(app);

const port = process.env.PORT || 3000;

if (require.main === module) {
    const server = app.listen(port, () => {
        console.log(`Running at Port ${port}`);
    });
    server.timeout = 1000 * 60 * 2;
}

module.exports = app;

