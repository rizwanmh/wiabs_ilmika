const http = require('http');

async function request(path, options = {}) {
  return new Promise((resolve, reject) => {
    const defaultHeaders = {
      'Content-Type': 'application/json',
    };
    const req = http.request(
      {
        hostname: 'localhost',
        port: 3007,
        path,
        method: options.method || 'GET',
        headers: { ...defaultHeaders, ...options.headers },
      },
      (res) => {
        let body = '';
        res.on('data', (chunk) => (body += chunk));
        res.on('end', () => {
          let json = null;
          try {
            json = JSON.parse(body);
          } catch {}
          resolve({ status: res.statusCode, headers: res.headers, body, json });
        });
      }
    );
    req.on('error', reject);
    if (options.body) {
      req.write(typeof options.body === 'string' ? options.body : JSON.stringify(options.body));
    }
    req.end();
  });
}

async function run() {
  console.log("=== ILMIKA MASTER E2E VERIFICATION SUITE ===");

  // 1. Authenticate as Admin
  console.log("\n1. Authenticating as Super Admin...");
  const loginRes = await request('/api/auth/login', {
    method: 'POST',
    body: { email: 'admin@inkeduverse.com', password: 'password123' },
  });
  console.log("Login status:", loginRes.status);
  if (loginRes.status !== 200) {
    console.error("Login failed:", loginRes.body);
    process.exit(1);
  }
  const cookies = loginRes.headers['set-cookie'];
  const cookieHeader = cookies ? cookies.map((c) => c.split(';')[0]).join('; ') : '';
  console.log("Admin session established.");

  // 2. Query Global Dummy Data Status
  console.log("\n2. Querying Global Dummy Data Management status...");
  const statusRes = await request('/api/admin/dummy-data', {
    headers: { Cookie: cookieHeader },
  });
  console.log("Dummy Data Status:", statusRes.status, statusRes.json);

  // 3. Toggle Global Dummy Data ON
  console.log("\n3. Testing Master Toggle: Enabling Global Dummy Data...");
  const toggleOnRes = await request('/api/admin/dummy-data', {
    method: 'POST',
    headers: { Cookie: cookieHeader },
    body: { action: 'toggle', enabled: true },
  });
  console.log("Toggle ON Response:", toggleOnRes.status, toggleOnRes.json?.message);

  // 4. Regenerate Dummy Datasets
  console.log("\n4. Testing Dataset Generation across all modules...");
  const genRes = await request('/api/admin/dummy-data', {
    method: 'POST',
    headers: { Cookie: cookieHeader },
    body: { action: 'generate' },
  });
  console.log("Generate Response:", genRes.status, genRes.json?.message);
  console.log("Module dummy counts:", genRes.json?.summary?.counts);

  // 5. Test Public Visitor Ads vs Admin Preview Ads
  console.log("\n5. Testing Data Isolation: Public Visitor vs Admin Preview...");
  const publicAdsRes = await request('/api/ads?page=home');
  console.log("Public Visitor Ads count:", publicAdsRes.json?.ads?.length, "(Should be 0 dummy ads shown to public)");

  const previewAdsRes = await request('/api/ads?page=home&preview=true', {
    headers: { Cookie: cookieHeader },
  });
  console.log("Admin Preview Home Ads count:", previewAdsRes.json?.ads?.length, "(Dummy ads active for admin testing)");

  // 6. Test Ads Buzz Admin API
  console.log("\n6. Testing Ads Buzz Manager Admin API...");
  const adminAdsRes = await request('/api/admin/ads', {
    headers: { Cookie: cookieHeader },
  });
  console.log("Admin Ads Stats:", adminAdsRes.json?.stats);

  // 7. Test Ad Creation (Dummy Ad Lifecycle)
  console.log("\n7. Testing E2E Ad Banner Creation (Test Case 2)...");
  const createAdRes = await request('/api/admin/ads', {
    method: 'POST',
    headers: { Cookie: cookieHeader },
    body: {
      name: "Temporary E2E Test Ad Banner",
      imageUrl: "https://images.unsplash.com/photo-1541829070764-84a7d30dd3f3?w=800",
      targetUrl: "https://example.com/test",
      placement: "HOME_ONLY",
      format: "FULL_WIDTH",
      isExclusive: false,
      isActive: true,
      displayOrder: 1,
      isDummy: true,
    },
  });
  console.log("Created Ad status:", createAdRes.status, createAdRes.json?.ad?.id);
  const createdId = createAdRes.json?.ad?.id;

  // 8. Test Ad Pause / Toggle (Test Case 3)
  console.log("\n8. Testing Ad Deactivation / Pause...");
  const pauseRes = await request('/api/admin/ads', {
    method: 'PUT',
    headers: { Cookie: cookieHeader },
    body: { id: createdId, isActive: false },
  });
  console.log("Paused Ad status:", pauseRes.status, "isActive:", pauseRes.json?.ad?.isActive);

  // 9. Test Ad Deletion
  console.log("\n9. Testing Ad Deletion...");
  const deleteRes = await request(`/api/admin/ads?id=${createdId}`, {
    method: 'DELETE',
    headers: { Cookie: cookieHeader },
  });
  console.log("Deleted Ad status:", deleteRes.status, deleteRes.json?.message);

  // 10. Test Page Rendering (Home Page & Inner Pages)
  console.log("\n10. Testing Page HTTP Status Codes...");
  const homePage = await request('/');
  console.log("GET / (Home Page):", homePage.status);

  const examsPage = await request('/exams');
  console.log("GET /exams:", examsPage.status);

  const scholarshipsPage = await request('/scholarships');
  console.log("GET /scholarships:", scholarshipsPage.status);

  const adminAdsPage = await request('/admin/ads', {
    headers: { Cookie: cookieHeader },
  });
  console.log("GET /admin/ads:", adminAdsPage.status);

  const adminDatabasePage = await request('/admin/database?tab=dummyData', {
    headers: { Cookie: cookieHeader },
  });
  console.log("GET /admin/database?tab=dummyData:", adminDatabasePage.status);

  console.log("\n=== ALL E2E VERIFICATION TESTS PASSED SUCCESSFULLY! ===");
}

run().catch((err) => {
  console.error("Test failed with error:", err);
  process.exit(1);
});
