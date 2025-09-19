import { eq, desc } from "drizzle-orm";
import { 
  clankerTokenCreatedV100,
  clankerTokenCreatedV200,
  clankerTokenCreatedV300,
  clankerTokenCreatedV310,
  clankerTokenCreatedV400,
  zoraCoinCreated,
  zoraCoinCreatedV4,
  zoraCreatorCoinCreated,
} from "./db/schema/Listener";
import { types, db, App, middlewares } from "@duneanalytics/sim-idx";

const app = App.create();
app.use("*", middlewares.authentication);

// Route for ClankerV1_0_0 tokens
app.get("/clanker/v1", async (c) => {
  try {
    const result = await db
      .client(c)
      .select()
      .from(clankerTokenCreatedV100)
      .limit(50);

    return Response.json({
      version: "v1.0.0",
      count: result.length,
      tokens: result,
    });
  } catch (e) {
    console.error("Database operation failed:", e);
    return Response.json({ error: (e as Error).message }, { status: 500 });
  }
});

// Route for ClankerV2_0_0 tokens
app.get("/clanker/v2", async (c) => {
  try {
    const result = await db
      .client(c)
      .select()
      .from(clankerTokenCreatedV200)
      .orderBy(desc(clankerTokenCreatedV200.txHash))
      .limit(50);

    return Response.json({
      version: "v2.0.0",
      count: result.length,
      tokens: result,
    });
  } catch (e) {
    console.error("Database operation failed:", e);
    return Response.json({ error: (e as Error).message }, { status: 500 });
  }
});

// Route for ClankerV3_0_0 tokens
app.get("/clanker/v3.0", async (c) => {
  try {
    const result = await db
      .client(c)
      .select()
      .from(clankerTokenCreatedV300)
      .orderBy(desc(clankerTokenCreatedV300.txHash))
      .limit(50);

    return Response.json({
      version: "v3.0.0",
      count: result.length,
      tokens: result,
    });
  } catch (e) {
    console.error("Database operation failed:", e);
    return Response.json({ error: (e as Error).message }, { status: 500 });
  }
});

// Route for ClankerV3_1_0 tokens
app.get("/clanker/v3.1", async (c) => {
  try {
    const result = await db
      .client(c)
      .select()
      .from(clankerTokenCreatedV310)
      .orderBy(desc(clankerTokenCreatedV310.txHash))
      .limit(50);

    return Response.json({
      version: "v3.1.0",
      count: result.length,
      tokens: result,
    });
  } catch (e) {
    console.error("Database operation failed:", e);
    return Response.json({ error: (e as Error).message }, { status: 500 });
  }
});

// Route for ClankerV4_0_0 tokens
app.get("/clanker/v4", async (c) => {
  try {
    const result = await db
      .client(c)
      .select()
      .from(clankerTokenCreatedV400)
      .orderBy(desc(clankerTokenCreatedV400.txHash))
      .limit(50);

    return Response.json({
      version: "v4.0.0",
      count: result.length,
      tokens: result,
    });
  } catch (e) {
    console.error("Database operation failed:", e);
    return Response.json({ error: (e as Error).message }, { status: 500 });
  }
});

// Route for ZoraFactory coins
app.get("/zora-factory/coins", async (c) => {
  try {
    const result = await db
      .client(c)
      .select()
      .from(zoraCoinCreated)
      .limit(50);

    return Response.json({
      version: "v1.0.0",
      count: result.length,
      coins: result,
    });
  } catch (e) {
    console.error("Database operation failed:", e);
    return Response.json({ error: (e as Error).message }, { status: 500 });
  }
});

// Route for ZoraFactory coins V4
app.get("/zora-factory/coins-v4", async (c) => {
  try {
    const result = await db
      .client(c)
      .select()
      .from(zoraCoinCreatedV4)
      .limit(50);
    

    return Response.json({
      version: "v4.0.0",
      count: result.length,
      coins: result,
    });
  } catch (e) {
    console.error("Database operation failed:", e);
    return Response.json({ error: (e as Error).message }, { status: 500 });
  }
});

// Route for ZoraFactory creator coins
app.get("/zora-factory/creator-coins", async (c) => {
  try {
    const result = await db
      .client(c)
      .select()
      .from(zoraCreatorCoinCreated)
      .limit(50);
    

    return Response.json({
      version: "v1.0.0",
      count: result.length,
      creatorCoins: result,
    });
  } catch (e) {
    console.error("Database operation failed:", e);
    return Response.json({ error: (e as Error).message }, { status: 500 });
  }
});

export default app;
