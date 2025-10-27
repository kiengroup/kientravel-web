'use strict';

/**
 * tour-master service.
 */

const { createCoreService } = require('@strapi/strapi').factories;

module.exports = createCoreService('api::tour-master.tour-master');
