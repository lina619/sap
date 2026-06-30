const cds = require('@sap/cds');

module.exports = cds.service.impl(function () {

    this.before('CREATE', 'Employees', req => {

        const { email, age } = req.data || {};

        // 1️⃣ email 安全校验
        if (!email || !email.includes('@')) {
            req.reject(400, '邮箱格式错误');
        }

        // 2️⃣ age 安全校验
        if (age !== undefined && age < 18) {
            req.reject(400, '年龄必须大于18');
        }

    });

});