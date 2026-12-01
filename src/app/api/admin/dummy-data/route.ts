import { NextResponse } from "next/server";
import { getAuthUser } from "@/lib/auth";
import {
  isGlobalDummyDataEnabled,
  setGlobalDummyDataEnabled,
  getDummyDataSummary,
  generateAllDummyData,
  resetDummyData,
} from "@/lib/dummyData";

export async function GET(req: Request) {
  try {
    const user = await getAuthUser(req);
    if (!user || user.role !== "ADMIN") {
      return NextResponse.json({ error: "Unauthorized access" }, { status: 403 });
    }

    const summary = await getDummyDataSummary();
    return NextResponse.json(summary);
  } catch (error) {
    console.error("Dummy data summary GET error:", error);
    return NextResponse.json({ error: "Failed to retrieve dummy data status." }, { status: 500 });
  }
}

export async function POST(req: Request) {
  try {
    const user = await getAuthUser(req);
    if (!user || user.role !== "ADMIN") {
      return NextResponse.json({ error: "Unauthorized access" }, { status: 403 });
    }

    const body = await req.json();
    const { action, enabled } = body;

    if (action === "toggle") {
      const newState = typeof enabled === "boolean" ? enabled : !(await isGlobalDummyDataEnabled());
      await setGlobalDummyDataEnabled(newState);
      const summary = await getDummyDataSummary();
      return NextResponse.json({
        message: `Global Dummy Data ${newState ? "Enabled" : "Disabled"} successfully.`,
        isEnabled: newState,
        summary,
      });
    }

    if (action === "generate") {
      await generateAllDummyData();
      const summary = await getDummyDataSummary();
      return NextResponse.json({
        message: "Dummy datasets regenerated successfully across all modules.",
        isEnabled: summary.isEnabled,
        summary,
      });
    }

    if (action === "reset") {
      await resetDummyData();
      const summary = await getDummyDataSummary();
      return NextResponse.json({
        message: "All dummy data records safely cleared without affecting production data.",
        isEnabled: summary.isEnabled,
        summary,
      });
    }

    return NextResponse.json({ error: "Invalid action." }, { status: 400 });
  } catch (error: any) {
    console.error("Dummy data action POST error:", error);
    return NextResponse.json({ error: error.message || "Failed to execute dummy data operation." }, { status: 500 });
  }
}
