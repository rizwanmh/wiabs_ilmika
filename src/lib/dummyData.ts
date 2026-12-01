import { prisma } from "@/lib/prisma";
import bcrypt from "bcryptjs";

export const DUMMY_DATA_KEY = "GLOBAL_DUMMY_DATA_ENABLED";
export const DUMMY_DATA_LAST_GENERATED_KEY = "DUMMY_DATA_LAST_GENERATED";

/**
 * Checks whether Global Dummy Data testing mode is currently enabled in SystemSettings.
 */
export async function isGlobalDummyDataEnabled(): Promise<boolean> {
  try {
    const setting = await prisma.systemSetting.findUnique({
      where: { key: DUMMY_DATA_KEY },
    });
    return setting?.value === "true";
  } catch (err) {
    console.error("Error reading dummy data setting:", err);
    return false;
  }
}

/**
 * Sets the global dummy data toggle state.
 */
export async function setGlobalDummyDataEnabled(enabled: boolean): Promise<boolean> {
  await prisma.systemSetting.upsert({
    where: { key: DUMMY_DATA_KEY },
    update: { value: enabled ? "true" : "false" },
    create: { key: DUMMY_DATA_KEY, value: enabled ? "true" : "false" },
  });

  if (enabled) {
    // If enabled and no dummy records exist, generate initial sample data
    const existingDummyAds = await prisma.advertisement.count({ where: { isDummy: true } });
    if (existingDummyAds === 0) {
      await generateAllDummyData();
    }
  }

  return enabled;
}

/**
 * Returns comprehensive statistics and status about global dummy data across modules.
 */
export async function getDummyDataSummary() {
  const isEnabled = await isGlobalDummyDataEnabled();

  const lastGenSetting = await prisma.systemSetting.findUnique({
    where: { key: DUMMY_DATA_LAST_GENERATED_KEY },
  });

  const [
    usersCount,
    collegesCount,
    coursesCount,
    applicationsCount,
    enquiriesCount,
    adsCount,
    activeAdsCount,
    inactiveAdsCount,
    scholarshipsCount,
    examsCount,
    reportsCount,
    prodAdsCount,
  ] = await Promise.all([
    prisma.user.count({ where: { isDummy: true } }),
    prisma.college.count({ where: { isDummy: true } }),
    prisma.course.count({ where: { isDummy: true } }),
    prisma.application.count({ where: { isDummy: true } }),
    prisma.collegeEnquiry.count({ where: { isDummy: true } }),
    prisma.advertisement.count({ where: { isDummy: true } }),
    prisma.advertisement.count({ where: { isDummy: true, isActive: true } }),
    prisma.advertisement.count({ where: { isDummy: true, isActive: false } }),
    prisma.scholarship.count({ where: { isDummy: true } }),
    prisma.entranceExam.count({ where: { isDummy: true } }),
    prisma.collegeReport.count({ where: { isDummy: true } }),
    prisma.advertisement.count({ where: { isDummy: false } }),
  ]);

  return {
    isEnabled,
    lastGeneratedAt: lastGenSetting?.value || null,
    counts: {
      users: usersCount,
      colleges: collegesCount,
      courses: coursesCount,
      applications: applicationsCount,
      enquiries: enquiriesCount,
      ads: adsCount,
      activeAds: activeAdsCount,
      inactiveAds: inactiveAdsCount,
      scholarships: scholarshipsCount,
      exams: examsCount,
      reports: reportsCount,
      prodAds: prodAdsCount,
    },
    modules: [
      { id: "dashboard", name: "Dashboard & Analytics", available: true, count: usersCount + collegesCount + applicationsCount, status: isEnabled ? "Active" : "Disabled" },
      { id: "users", name: "User Directory", available: true, count: usersCount, status: usersCount > 0 ? "Ready" : "Empty" },
      { id: "colleges", name: "Listed Colleges", available: true, count: collegesCount, status: collegesCount > 0 ? "Ready" : "Empty" },
      { id: "courses", name: "Course Management", available: true, count: coursesCount, status: coursesCount > 0 ? "Ready" : "Empty" },
      { id: "enquiries", name: "Enquiries & Applications", available: true, count: applicationsCount + enquiriesCount, status: applicationsCount + enquiriesCount > 0 ? "Ready" : "Empty" },
      { id: "ads", name: "Ads Buzz Manager", available: true, count: adsCount, status: adsCount > 0 ? "Ready" : "Empty" },
      { id: "exams", name: "Entrance Exams Directory", available: true, count: examsCount, status: examsCount > 0 ? "Ready" : "Empty" },
      { id: "scholarships", name: "Scholarships Directory", available: true, count: scholarshipsCount, status: scholarshipsCount > 0 ? "Ready" : "Empty" },
      { id: "reports", name: "Flagged Colleges / Reports", available: true, count: reportsCount, status: reportsCount > 0 ? "Ready" : "Empty" },
    ],
  };
}

/**
 * Resets/deletes ALL dummy data from the database safely.
 * Only rows with `isDummy: true` are affected. Genuine data is preserved.
 */
export async function resetDummyData() {
  // Delete in reverse relational dependency order
  await prisma.advertisement.deleteMany({ where: { isDummy: true } });
  await prisma.collegeReport.deleteMany({ where: { isDummy: true } });
  await prisma.application.deleteMany({ where: { isDummy: true } });
  await prisma.collegeEnquiry.deleteMany({ where: { isDummy: true } });
  await prisma.course.deleteMany({ where: { isDummy: true } });
  await prisma.collegeFacility.deleteMany({ where: { college: { isDummy: true } } });
  await prisma.collegeImage.deleteMany({ where: { college: { isDummy: true } } });
  await prisma.college.deleteMany({ where: { isDummy: true } });
  await prisma.scholarship.deleteMany({ where: { isDummy: true } });
  await prisma.entranceExam.deleteMany({ where: { isDummy: true } });
  await prisma.user.deleteMany({ where: { isDummy: true } });

  await prisma.systemSetting.upsert({
    where: { key: DUMMY_DATA_LAST_GENERATED_KEY },
    update: { value: "" },
    create: { key: DUMMY_DATA_LAST_GENERATED_KEY, value: "" },
  });

  return { success: true, message: "All dummy datasets safely removed." };
}

/**
 * Generates or regenerates comprehensive dummy records across all modules.
 * Every created record is marked with `isDummy: true`.
 */
export async function generateAllDummyData() {
  // First clear any previous dummy records
  await resetDummyData();

  const timestamp = new Date().toISOString();
  const passwordHash = await bcrypt.hash("password123", 10);

  // 1. Fetch reference Country and City
  let country = await prisma.country.findFirst({ where: { code: "IN" } });
  if (!country) country = await prisma.country.findFirst();
  if (!country) {
    country = await prisma.country.create({
      data: { name: "India", code: "IN", flag: "🇮🇳" },
    });
  }

  let city = await prisma.city.findFirst({ where: { countryId: country.id } });
  if (!city) {
    city = await prisma.city.create({
      data: { name: "Bengaluru", slug: "bengaluru", countryId: country.id },
    });
  }

  // 2. Generate Dummy Users
  const dummyUsers = await Promise.all([
    // Student 1 (Verified, Active)
    prisma.user.create({
      data: {
        email: "dummy.student.aarav@ilmika-test.com",
        passwordHash,
        plainPassword: "password123",
        name: "Aarav Sharma (Test Student)",
        phone: "+91 98765 00001",
        city: city.name,
        country: country.name,
        role: "USER",
        isEmailVerified: true,
        isApproved: true,
        isSuspended: false,
        isDummy: true,
      },
    }),
    // Student 2 (Suspended)
    prisma.user.create({
      data: {
        email: "dummy.student.suspended@ilmika-test.com",
        passwordHash,
        plainPassword: "password123",
        name: "Karan Verma (Suspended Test)",
        phone: "+91 98765 00002",
        city: city.name,
        country: country.name,
        role: "USER",
        isEmailVerified: true,
        isApproved: true,
        isSuspended: true,
        isDummy: true,
      },
    }),
    // College Admin (Approved)
    prisma.user.create({
      data: {
        email: "dummy.college.admin@ilmika-test.com",
        passwordHash,
        plainPassword: "password123",
        name: "Dr. Ramesh Chandra (College Admin)",
        phone: "+91 98765 00003",
        city: city.name,
        country: country.name,
        role: "COLLEGE_ADMIN",
        isEmailVerified: true,
        isApproved: true,
        isSuspended: false,
        isDummy: true,
      },
    }),
    // Agent / Educational Consultant
    prisma.user.create({
      data: {
        email: "dummy.agent.counselor@ilmika-test.com",
        passwordHash,
        plainPassword: "password123",
        name: "Global Admissions Advisor (Agent)",
        phone: "+91 98765 00004",
        city: city.name,
        country: country.name,
        role: "AGENT",
        isEmailVerified: true,
        isApproved: true,
        isSuspended: false,
        isDummy: true,
      },
    }),
  ]);

  const testStudent = dummyUsers[0];
  const testCollegeAdmin = dummyUsers[2];

  // 3. Generate Dummy Listed Colleges
  const dummyColleges = await Promise.all([
    // Verified & Active Top College
    prisma.college.create({
      data: {
        name: "Imperial Global Institute of Technology [TEST]",
        slug: `imperial-global-tech-test-${Date.now()}`,
        description: "Premier autonomous engineering and technology institution specializing in advanced AI, computing, and aerospace systems.",
        collegeType: "AUTONOMOUS",
        countryId: country.id,
        cityId: city.id,
        state: "Karnataka",
        address: "7th Tech Boulevard, Electronic City Phase 1",
        pincode: "560100",
        website: "https://imperial-global-test.edu",
        phone: "+91 80 2345 6789",
        email: "admissions@imperial-global-test.edu",
        establishedYear: 1998,
        totalStudents: 4500,
        campusArea: "85 acres",
        gender: "CO_ED",
        nirfRanking: 14,
        qsRanking: 220,
        isVerified: true,
        isFeatured: true,
        status: "ACTIVE",
        ownerId: testCollegeAdmin.id,
        isDummy: true,
      },
    }),
    // Pending Verification College
    prisma.college.create({
      data: {
        name: "Cambridge International School of Business [TEST]",
        slug: `cambridge-intl-business-test-${Date.now()}`,
        description: "New business school offering globally accredited dual-degree MBA and executive management programs.",
        collegeType: "PRIVATE",
        countryId: country.id,
        cityId: city.id,
        state: "Karnataka",
        address: "Corporate Hub Avenue, Whitefield",
        pincode: "560066",
        website: "https://cambridge-biz-test.edu",
        establishedYear: 2018,
        totalStudents: 1200,
        isVerified: false,
        isFeatured: false,
        status: "PENDING_VERIFICATION",
        ownerId: testCollegeAdmin.id,
        isDummy: true,
      },
    }),
    // Suspended / Draft College
    prisma.college.create({
      data: {
        name: "Metropolitan Academy of Arts & Design [TEST]",
        slug: `metro-arts-design-test-${Date.now()}`,
        description: "Contemporary arts, animation, architecture, and interior design studio academy.",
        collegeType: "PRIVATE",
        countryId: country.id,
        cityId: city.id,
        state: "Karnataka",
        address: "Art District Road, Indiranagar",
        isVerified: false,
        isFeatured: false,
        status: "DRAFT",
        ownerId: testCollegeAdmin.id,
        isDummy: true,
      },
    }),
  ]);

  const activeCollege = dummyColleges[0];
  const pendingCollege = dummyColleges[1];

  // 4. Generate Dummy Courses
  const dummyCourses = await Promise.all([
    prisma.course.create({
      data: {
        collegeId: activeCollege.id,
        name: "B.Tech in Artificial Intelligence & Robotics",
        degree: "BACHELOR",
        stream: "ENGINEERING",
        durationYears: 4,
        totalSeats: 120,
        annualFees: 240000,
        feeCurrency: "INR",
        mode: "FULL_TIME",
        eligibility: "10+2 with Physics, Mathematics, and Computer Science (Min 75% aggregate)",
        entranceExams: ["JEE Main", "KCET"],
        placementRate: 94.5,
        avgSalary: 1250000,
        highestSalary: 3800000,
        salaryCurrency: "INR",
        scholarshipAvailable: true,
        isActive: true,
        isDummy: true,
      },
    }),
    prisma.course.create({
      data: {
        collegeId: activeCollege.id,
        name: "M.Tech in Quantum Computing & Cyber Systems",
        degree: "MASTER",
        stream: "INFORMATION_TECHNOLOGY",
        durationYears: 2,
        totalSeats: 40,
        annualFees: 180000,
        feeCurrency: "INR",
        mode: "FULL_TIME",
        eligibility: "B.E./B.Tech in CS/IT/ECE with valid GATE score",
        entranceExams: ["GATE"],
        placementRate: 98.0,
        avgSalary: 1800000,
        highestSalary: 4500000,
        salaryCurrency: "INR",
        scholarshipAvailable: true,
        isActive: true,
        isDummy: true,
      },
    }),
    prisma.course.create({
      data: {
        collegeId: pendingCollege.id,
        name: "Global Executive MBA in Strategic Leadership",
        degree: "MASTER",
        stream: "MANAGEMENT",
        durationYears: 2,
        totalSeats: 60,
        annualFees: 850000,
        feeCurrency: "INR",
        mode: "HYBRID",
        eligibility: "Bachelor's degree with 3+ years managerial work experience",
        entranceExams: ["CAT", "GMAT"],
        placementRate: 91.0,
        avgSalary: 2200000,
        highestSalary: 5200000,
        salaryCurrency: "INR",
        scholarshipAvailable: true,
        isActive: true,
        isDummy: true,
      },
    }),
  ]);

  // 5. Generate Dummy Applications & Enquiries
  await Promise.all([
    prisma.application.create({
      data: {
        studentId: testStudent.id,
        collegeId: activeCollege.id,
        courseId: dummyCourses[0].id,
        name: testStudent.name,
        email: testStudent.email,
        phone: testStudent.phone,
        message: "Applying for B.Tech AI & Robotics early decision cycle 2026.",
        status: "NEW",
        isDummy: true,
      },
    }),
    prisma.application.create({
      data: {
        studentId: testStudent.id,
        collegeId: activeCollege.id,
        courseId: dummyCourses[1].id,
        name: testStudent.name,
        email: testStudent.email,
        phone: testStudent.phone,
        message: "Submitted application for M.Tech Quantum Computing with GATE scorecard.",
        status: "SHORTLISTED",
        isDummy: true,
      },
    }),
    prisma.collegeEnquiry.create({
      data: {
        studentId: testStudent.id,
        collegeId: activeCollege.id,
        courseId: dummyCourses[0].id,
        name: testStudent.name,
        email: testStudent.email,
        phone: testStudent.phone,
        message: "Requesting fee structure brochure and hostel accommodation details for international scholars.",
        status: "NEW",
        isDummy: true,
      },
    }),
    prisma.collegeEnquiry.create({
      data: {
        studentId: testStudent.id,
        collegeId: pendingCollege.id,
        courseId: dummyCourses[2].id,
        name: testStudent.name,
        email: testStudent.email,
        phone: testStudent.phone,
        message: "Inquiring regarding corporate sponsorship and weekend hybrid schedule for Executive MBA.",
        status: "RESPONDED",
        isDummy: true,
      },
    }),
  ]);

  // 6. Generate Dummy Ads Buzz Banners (Covering all formats, placements, active & inactive)
  await Promise.all([
    // Ad 1: Active Home Page Banner (Full Width)
    prisma.advertisement.create({
      data: {
        name: "Oxford Millennium Global Admissions 2026 [TEST]",
        imageUrl: "https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=800&q=80",
        targetUrl: "https://apply.oxfordmillennium-test.edu",
        placement: "HOME_ONLY",
        format: "FULL_WIDTH",
        isExclusive: false,
        isActive: true,
        displayOrder: 1,
        clickCount: 14,
        isDummy: true,
      },
    }),
    // Ad 2: Active Inner Page Banner (Full Width)
    prisma.advertisement.create({
      data: {
        name: "Silicon Valley Tech Scholarship Drive [TEST]",
        imageUrl: "https://images.unsplash.com/photo-1541829070764-84a7d30dd3f3?auto=format&fit=crop&w=800&q=80",
        targetUrl: "https://scholarships.sv-test.org",
        placement: "INNER_ONLY",
        format: "FULL_WIDTH",
        isExclusive: false,
        isActive: true,
        displayOrder: 2,
        clickCount: 8,
        isDummy: true,
      },
    }),
    // Ad 3: Half-Width Banner Pair 1
    prisma.advertisement.create({
      data: {
        name: "Cambridge Global Fellowship 2026 [TEST]",
        imageUrl: "https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=800&q=80",
        targetUrl: "https://cambridge-fellowship-test.edu",
        placement: "BOTH",
        format: "HALF_WIDTH",
        isExclusive: false,
        isActive: true,
        displayOrder: 3,
        clickCount: 22,
        isDummy: true,
      },
    }),
    // Ad 4: Half-Width Banner Pair 2
    prisma.advertisement.create({
      data: {
        name: "MIT AI Summer School 2026 [TEST]",
        imageUrl: "https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?auto=format&fit=crop&w=800&q=80",
        targetUrl: "https://ai-summerschool-test.mit.edu",
        placement: "BOTH",
        format: "HALF_WIDTH",
        isExclusive: false,
        isActive: true,
        displayOrder: 4,
        clickCount: 17,
        isDummy: true,
      },
    }),
    // Ad 5: Quad Grid Ad Item 1
    prisma.advertisement.create({
      data: {
        name: "Imperial College London Grant [TEST]",
        imageUrl: "https://images.unsplash.com/photo-1592280771190-3e2e4d571952?auto=format&fit=crop&w=800&q=80",
        targetUrl: "https://imperial-grant-test.ac.uk",
        placement: "HOME_ONLY",
        format: "QUAD_GRID",
        isExclusive: false,
        isActive: true,
        displayOrder: 5,
        clickCount: 5,
        isDummy: true,
      },
    }),
    // Ad 6: Quad Grid Ad Item 2
    prisma.advertisement.create({
      data: {
        name: "NUS Singapore Executive MBA [TEST]",
        imageUrl: "https://images.unsplash.com/photo-1498243691581-b145c3f54a5a?auto=format&fit=crop&w=800&q=80",
        targetUrl: "https://nus-exec-test.edu.sg",
        placement: "HOME_ONLY",
        format: "QUAD_GRID",
        isExclusive: false,
        isActive: true,
        displayOrder: 6,
        clickCount: 9,
        isDummy: true,
      },
    }),
    // Ad 7: Inactive / Paused Ad
    prisma.advertisement.create({
      data: {
        name: "Harvard Winter Research Summit [PAUSED TEST]",
        imageUrl: "https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=800&q=80",
        targetUrl: "https://harvard-summit-test.edu",
        placement: "HOME_ONLY",
        format: "FULL_WIDTH",
        isExclusive: false,
        isActive: false, // Inactive / Paused
        displayOrder: 7,
        clickCount: 0,
        isDummy: true,
      },
    }),
  ]);

  // 7. Generate Dummy Scholarships & Entrance Exams
  await Promise.all([
    prisma.scholarship.create({
      data: {
        name: "Global Excellence STEM Scholarship 2026 [TEST]",
        provider: "International Foundation for Advanced Sciences",
        countryId: country.id,
        amount: 500000,
        currency: "INR",
        eligibility: "Open to undergraduate engineering & science students with 85%+ academic excellence.",
        stream: "ENGINEERING",
        degree: "BACHELOR",
        link: "https://stem-scholarship-test.org",
        isFeatured: true,
        isDummy: true,
      },
    }),
    prisma.entranceExam.create({
      data: {
        name: "TEST-JEE-2026",
        fullName: "Joint Entrance Examination (Sample Mock Test)",
        countryId: country.id,
        stream: "ENGINEERING",
        degree: "BACHELOR",
        description: "National level testing mock for premier engineering institutes.",
        conductedBy: "National Testing Agency (Mock)",
        frequency: "Twice a year",
        website: "https://jeemain-mock-test.ac.in",
        cutoffScore: "Cut-off: 92 Percentile",
        isFeatured: true,
        isDummy: true,
      },
    }),
    // 8. Generate Dummy Flagged College Report
    prisma.collegeReport.create({
      data: {
        collegeId: activeCollege.id,
        reporterId: testStudent.id,
        reason: "INCORRECT_INFORMATION",
        details: "[TEST DUMMY REPORT] Verification sample report testing admin moderation queue.",
        isDummy: true,
      },
    }),
  ]);

  // Record generation timestamp
  await prisma.systemSetting.upsert({
    where: { key: DUMMY_DATA_LAST_GENERATED_KEY },
    update: { value: timestamp },
    create: { key: DUMMY_DATA_LAST_GENERATED_KEY, value: timestamp },
  });

  return { success: true, timestamp };
}
