
const mongoose = require('mongoose')

function connect () {
    const mongoURL = process.env.MONGO_URL || 'mongodb://localhost:27017/complaintapp';
    mongoose.set('useCreateIndex', true);
    mongoose.connect(mongoURL, {
        useNewUrlParser: true,
        useUnifiedTopology: true
    });
}

module.exports = connect
