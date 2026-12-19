
export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const [route, id, extra] = url.pathname
      .split("/")
      .filter(Boolean);

    const method = request.method;

    if (
      route !== "beaches" ||
      extra ||
      (id && !/^\d+$/.test(id))
    ) {
      return notFound();
    }

    // GET: Load all beaches
    if (method === "GET" && !id) {
      const { results } = await env.DB
        .prepare("SELECT * FROM beaches ORDER BY name")
        .all();

      return json(results);
    }

    // DELETE: Delete beach
    if (method === "DELETE" && id) {
      const result = await env.DB
        .prepare("DELETE FROM beaches WHERE id = ?")
        .bind(Number(id))
        .run();

      return result.meta.changes
        ? json({ deleted: Number(id) })
        : notFound();
    }

    // POST / PUT
    if (
      (method === "POST" && !id) ||
      (method === "PUT" && id)
    ) {
      let b;

      try {
        b = await request.json();
      } catch {
        return json({ error: "Invalid JSON" }, 400);
      }

      // STAR RATING
      if (method === "PUT" && b?.rate !== undefined) {
        const rate = Number(b.rate);

        if (
          !Number.isInteger(rate) ||
          rate < 1 ||
          rate > 5
        ) {
          return json({
            error: "Rate must be between 1 and 5"
          }, 400);
        }

        const prev = Number(b.previous);
        const hasPrev =
          Number.isInteger(prev) &&
          prev >= 1 &&
          prev <= 5;

        const stmt = hasPrev
          ? env.DB.prepare(`
              UPDATE beaches
              SET rating_total = rating_total + ?
                - CASE WHEN rating_count > 0 THEN ? ELSE 0 END,
                  rating_count = CASE
                    WHEN rating_count > 0 THEN rating_count
                    ELSE 1
                  END
              WHERE id = ?
              RETURNING *
            `).bind(rate, prev, Number(id))
          : env.DB.prepare(`
              UPDATE beaches
              SET rating_total = rating_total + ?,
                  rating_count = rating_count + 1
              WHERE id = ?
              RETURNING *
            `).bind(rate, Number(id));

        const row = await stmt.first();
        return row ? json(row) : notFound();
      }

      // VALIDATE REQUIRED FIELDS
      const name = String(b?.name ?? "").trim();
      const town = String(b?.town ?? "").trim();

      if (!name || !town) {
        return json({
          error: "name and town are required"
        }, 400);
      }

      // ADDITIONAL BEACH INFORMATION
      const category = String(
        b.category || "Town Beach"
      ).trim();

      const gallery = String(
        b.gallery || ""
      ).split(/[\s,]+/).filter(Boolean).join(",");

      const address = String(
        b.address || ""
      ).trim();

      const lat = Number(b.lat) || 0;
      const lng = Number(b.lng) || 0;

      const values = [
        name,
        town,
        String(b.fee || "To verify").trim(),
        String(b.map_url || ""),
        String(b.image_url || ""),
        gallery,
        category,
        address,
        lat,
        lng
      ];

      // CREATE BEACH
      const insertSQL = `
        INSERT INTO beaches
        (name, town, fee, map_url, image_url,
         gallery, category, address, lat, lng)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        RETURNING *
      `;

      // UPDATE BEACH
      const updateSQL = `
        UPDATE beaches
        SET name = ?, town = ?, fee = ?,
            map_url = ?, image_url = ?, gallery = ?,
            category = ?, address = ?, lat = ?, lng = ?
        WHERE id = ?
        RETURNING *
      `;

      const sql = method === "POST"
        ? insertSQL
        : updateSQL;

      if (id) {
        values.push(Number(id));
      }

      const row = await env.DB
        .prepare(sql)
        .bind(...values)
        .first();

      return row
        ? json(row, method === "POST" ? 201 : 200)
        : notFound();
    }

    return notFound();
  },
};

const json = (data, status = 200) =>
  Response.json(data, { status });

const notFound = () =>
  json({ error: "Not found" }, 404);
