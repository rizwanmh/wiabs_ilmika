import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
import { getAuthUser } from "@/lib/auth";
import { isGlobalDummyDataEnabled } from "@/lib/dummyData";

export async function GET(req: Request) {
  try {
    const { searchParams } = new URL(req.url);
    const page = searchParams.get("page"); // "home", "colleges", "college_detail", "scholarships", "exams", "inner"
    const explicitPreview = searchParams.get("preview") === "true";

    // Check if requester is an authorized admin
    let isAdminUser = false;
    try {
      const user = await getAuthUser(req);
      if (user && user.role === "ADMIN") {
        isAdminUser = true;
      }
    } catch {
      isAdminUser = false;
    }

    const dummyEnabled = await isGlobalDummyDataEnabled();
    // When Global Dummy Data is ON, dummy test ads are available across the entire platform
    // (Home Page & Inner Pages) so admins and testers can verify layout and functionality.
    // When Global Dummy Data is OFF, only genuine production ads (isDummy: false) are returned.
    const canSeeDummyAds = dummyEnabled || explicitPreview || isAdminUser;

    let placementCondition: any = {};
    if (page === "home") {
      placementCondition = { in: ["HOME_ONLY", "BOTH"] };
    } else if (page === "colleges") {
      placementCondition = { in: ["COLLEGES_ONLY", "INNER_ONLY", "BOTH"] };
    } else if (page === "college_detail") {
      placementCondition = { in: ["COLLEGE_DETAIL_ONLY", "INNER_ONLY", "BOTH"] };
    } else if (page === "scholarships") {
      placementCondition = { in: ["SCHOLARSHIPS_ONLY", "INNER_ONLY", "BOTH"] };
    } else if (page === "exams") {
      placementCondition = { in: ["EXAMS_ONLY", "INNER_ONLY", "BOTH"] };
    } else if (page === "inner") {
      placementCondition = { in: ["INNER_ONLY", "COLLEGES_ONLY", "COLLEGE_DETAIL_ONLY", "SCHOLARSHIPS_ONLY", "EXAMS_ONLY", "BOTH"] };
    }

    const ads = await prisma.advertisement.findMany({
      where: {
        isActive: true,
        ...(page && { placement: placementCondition }),
        // If dummy data is OFF and not in preview mode, strictly exclude dummy ads
        ...(!canSeeDummyAds ? { isDummy: false } : {}),
      },
      orderBy: [{ isExclusive: "desc" }, { displayOrder: "asc" }, { createdAt: "desc" }],
    });

    return NextResponse.json({
      ads,
      meta: {
        total: ads.length,
        hasExclusive: ads.some((a) => a.isExclusive),
        dummyDataActive: canSeeDummyAds,
      },
    });
  } catch (error) {
    console.error("Public ads fetch error:", error);
    return NextResponse.json({ ads: [], meta: { total: 0 } });
  }
}

export async function POST(req: Request) {
  try {
    const body = await req.json();
    const { id } = body;

    if (!id) {
      return NextResponse.json({ error: "Ad ID required" }, { status: 400 });
    }

    const ad = await prisma.advertisement.findUnique({ where: { id } });
    if (!ad) {
      return NextResponse.json({ error: "Ad not found" }, { status: 404 });
    }

    // Protect genuine analytics: do not inflate production click counts if it's a dummy test ad
    if (!ad.isDummy) {
      await prisma.advertisement.update({
        where: { id },
        data: { clickCount: { increment: 1 } },
      });
    }

    return NextResponse.json({ success: true, isDummy: ad.isDummy });
  } catch (error) {
    console.error("Ad click increment error:", error);
    return NextResponse.json({ error: "Failed to log ad click" }, { status: 500 });
  }
}
