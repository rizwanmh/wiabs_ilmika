import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
import { getAuthUser } from "@/lib/auth";
import { isGlobalDummyDataEnabled } from "@/lib/dummyData";

export async function GET(req: Request) {
  try {
    const user = await getAuthUser(req);
    if (!user || user.role !== "ADMIN") {
      return NextResponse.json({ error: "Unauthorized access" }, { status: 403 });
    }

    const { searchParams } = new URL(req.url);
    const filterDummy = searchParams.get("dummy"); // "only", "exclude", "all"

    const dummyGloballyEnabled = await isGlobalDummyDataEnabled();

    let whereClause: any = {};
    if (filterDummy === "only") {
      whereClause.isDummy = true;
    } else if (filterDummy === "exclude") {
      whereClause.isDummy = false;
    }

    const ads = await prisma.advertisement.findMany({
      where: whereClause,
      orderBy: [{ isExclusive: "desc" }, { displayOrder: "asc" }, { createdAt: "desc" }],
    });

    // Calculate aggregated statistics
    const totalAds = ads.length;
    const activeLive = ads.filter((a) => a.isActive).length;
    const inactiveAds = ads.filter((a) => !a.isActive).length;
    const homePageAds = ads.filter((a) => a.placement === "HOME_ONLY" || a.placement === "BOTH").length;
    
    // Genuine clicks vs dummy test clicks
    const totalClicks = ads.reduce((sum, a) => sum + (a.clickCount || 0), 0);
    const prodClicks = ads.filter((a) => !a.isDummy).reduce((sum, a) => sum + (a.clickCount || 0), 0);
    const dummyAdsCount = ads.filter((a) => a.isDummy).length;

    return NextResponse.json({
      ads,
      stats: {
        totalAds,
        activeLive,
        inactiveAds,
        homePageAds,
        totalClicks,
        prodClicks,
        dummyAdsCount,
        dummyGloballyEnabled,
      },
    });
  } catch (error) {
    console.error("Fetch ads error:", error);
    return NextResponse.json({ error: "Failed to fetch advertisements" }, { status: 500 });
  }
}

export async function POST(req: Request) {
  try {
    const user = await getAuthUser(req);
    if (!user || user.role !== "ADMIN") {
      return NextResponse.json({ error: "Unauthorized access" }, { status: 403 });
    }

    const body = await req.json();
    const { name, imageUrl, targetUrl, placement, format, isExclusive, displayOrder, isActive, isDummy } = body;

    if (!name || !imageUrl || !targetUrl) {
      return NextResponse.json({ error: "Name, Image URL, and Target URL are required" }, { status: 400 });
    }

    if (isExclusive) {
      await prisma.advertisement.updateMany({
        data: { isExclusive: false },
      });
    }

    const ad = await prisma.advertisement.create({
      data: {
        name,
        imageUrl,
        targetUrl,
        placement: placement || "BOTH",
        format: format || "FULL_WIDTH",
        isExclusive: Boolean(isExclusive),
        displayOrder: isExclusive ? 1 : (Number(displayOrder) || 1),
        isActive: isActive !== undefined ? Boolean(isActive) : true,
        isDummy: Boolean(isDummy),
      },
    });

    return NextResponse.json({ message: "Advertisement created successfully", ad });
  } catch (error) {
    console.error("Create ad error:", error);
    return NextResponse.json({ error: "Failed to create advertisement" }, { status: 500 });
  }
}

export async function PUT(req: Request) {
  try {
    const user = await getAuthUser(req);
    if (!user || user.role !== "ADMIN") {
      return NextResponse.json({ error: "Unauthorized access" }, { status: 403 });
    }

    const body = await req.json();
    const { id, name, imageUrl, targetUrl, placement, format, isExclusive, displayOrder, isActive, isDummy } = body;

    if (!id) {
      return NextResponse.json({ error: "Ad ID is required" }, { status: 400 });
    }

    if (isExclusive) {
      await prisma.advertisement.updateMany({
        where: { id: { not: id } },
        data: { isExclusive: false },
      });
    }

    const updateData: any = {};
    if (name !== undefined) updateData.name = name;
    if (imageUrl !== undefined) updateData.imageUrl = imageUrl;
    if (targetUrl !== undefined) updateData.targetUrl = targetUrl;
    if (placement !== undefined) updateData.placement = placement;
    if (format !== undefined) updateData.format = format;
    if (isExclusive !== undefined) updateData.isExclusive = Boolean(isExclusive);
    if (displayOrder !== undefined) updateData.displayOrder = isExclusive ? 1 : Number(displayOrder);
    if (isActive !== undefined) updateData.isActive = Boolean(isActive);
    if (isDummy !== undefined) updateData.isDummy = Boolean(isDummy);

    const ad = await prisma.advertisement.update({
      where: { id },
      data: updateData,
    });

    return NextResponse.json({ message: "Advertisement updated successfully", ad });
  } catch (error) {
    console.error("Update ad error:", error);
    return NextResponse.json({ error: "Failed to update advertisement" }, { status: 500 });
  }
}

export async function DELETE(req: Request) {
  try {
    const user = await getAuthUser(req);
    if (!user || user.role !== "ADMIN") {
      return NextResponse.json({ error: "Unauthorized access" }, { status: 403 });
    }

    const { searchParams } = new URL(req.url);
    const id = searchParams.get("id");

    if (!id) {
      return NextResponse.json({ error: "Ad ID is required" }, { status: 400 });
    }

    await prisma.advertisement.delete({ where: { id } });

    return NextResponse.json({ message: "Advertisement deleted successfully" });
  } catch (error) {
    console.error("Delete ad error:", error);
    return NextResponse.json({ error: "Failed to delete advertisement" }, { status: 500 });
  }
}
