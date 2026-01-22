const express = require('express');
const app = express();
const port = 3000;

// INTENTIONAL VULNERABILITY: Hardcoded secret (AWS Access Key format) for gitleaks to catch
const awsAccessKeyId = "AKIAIOSFODNN7EXAMPLE";
const awsSecretAccessKey = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY";

// INTENTIONAL VULNERABILITY: Hardcoded DB password
const dbPassword = "super_secret_db_password_123!";

app.get('/', (req, res) => {
  res.send('Hello World! This app has intentional vulnerabilities for DevSecOps training.');
});

app.get('/debug', (req, res) => {
  // Simulating leaking sensitive info
  res.json({
    status: 'debug enabled',
    awsKey: awsAccessKeyId,
    dbPass: dbPassword
  });
});

app.listen(port, () => {
  console.log(`Vulnerable app listening at http://localhost:${port}`);
});
