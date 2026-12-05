import { extname, join } from "node:path"

const root = new URL("..", import.meta.url).pathname
const port = process.env.PORT ? Number(process.env.PORT) : 6969

const contentTypes = {
    ".html": "text/html; charset=utf-8",
    ".css": "text/css; charset=utf-8",
    ".js": "text/javascript; charset=utf-8",
    ".mjs": "text/javascript; charset=utf-8",
    ".json": "application/json; charset=utf-8",
    ".ttf": "font/ttf",
    ".svg": "image/svg+xml",
}

const resolve = async pathname => {
    const trimmed = pathname.replace(/^\/+/, "")
    const candidates =
        trimmed === "" ? ["example/index.html"] : [trimmed, `${trimmed}/index.html`, `example/${trimmed}/index.html`]

    for (const candidate of candidates) {
        const path = join(root, candidate)
        if (await Bun.file(path).exists()) return path
    }
    return null
}

Bun.serve({
    port,
    async fetch(req) {
        const { pathname } = new URL(req.url)
        const path = await resolve(pathname)
        if (!path) return new Response("Not found", { status: 404 })

        const type = contentTypes[extname(path)] ?? "application/octet-stream"
        return new Response(Bun.file(path), { headers: { "Content-Type": type } })
    },
})

console.log(`Serving udupi examples at http://localhost:${port}`)
