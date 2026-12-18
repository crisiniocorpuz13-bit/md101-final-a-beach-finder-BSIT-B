export default {
  async fetch(request, env) {
    const [route, id, extra] = new URL(request.url).pathname.split("/").filter(Boolean);
    const method = request.method;
    if (route !== "beaches" || extra || (id && !/^\d+$/.test(id))) return notFound();

    if (method === "GET" && !id) {
      const { results } = await env.DB.prepare("SELECT * FROM beaches ORDER BY name").all();
      return json(results);
    }

    if (method === "DELETE" && id) {
      const r = await env.DB.prepare("DELETE FROM beaches WHERE id = ?").bind(id).run();
      return r.meta.changes ? json({ deleted: Number(id) }) : notFound();
    }

    if ((method === "POST" && !id) || (method === "PUT" && id)) {
      let b;
      try { b = await request.json(); } catch { return json({ error: "Invalid JSON" }, 400); }
      const name = String(b?.name ?? "").trim();
      const town = String(b?.town ?? "").trim();
      if (!name || !town) return json({ error: "name and town are required" }, 400);
      const values = [name, town, String(b.fee || "To verify"), String(b.map_url || ""),
                      String(b.image_url || ""), b.visited ? 1 : 0];

      const sql = method === "POST"
        ? "INSERT INTO beaches (name, town, fee, map_url, image_url, visited) VALUES (?,?,?,?,?,?) RETURNING *"
        : "UPDATE beaches SET name=?, town=?, fee=?, map_url=?, image_url=?, visited=? WHERE id=? RETURNING *";
      if (id) values.push(id);
      const row = await env.DB.prepare(sql).bind(...values).first();
      return row ? json(row, method === "POST" ? 201 : 200) : notFound();
    }
    return notFound();
  },
};

const json = (data, status = 200) => Response.json(data, { status });
const notFound = () => json({ error: "Not found" }, 404);
