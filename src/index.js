const { greet, formatDate } = require('../utils/helpers');

const user = "Bhawani";
console.log(greet(user));
console.log("Today:", formatDate(new Date()));
