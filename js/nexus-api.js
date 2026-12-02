(function () {
  const API_BASE = window.NEXUS_API_BASE || "https://3ecad538217822.app.lhr.life";

  async function postJson(path, payload) {
    try {
      const resp = await fetch(`${API_BASE}${path}`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload)
      });
      if (!resp.ok) return null;
      return await resp.json();
    } catch (_) {
      return null;
    }
  }

  async function getJson(path) {
    try {
      const resp = await fetch(`${API_BASE}${path}`);
      if (!resp.ok) return null;
      return await resp.json();
    } catch (_) {
      return null;
    }
  }

  window.NexusApi = {
    baseUrl: API_BASE,
    health: () => getJson("/api/health"),
    createOrder: (orderPayload) => postJson("/api/orders/create", orderPayload),
    confirmWebhook: (invId) => postJson("/api/payments/webhook", { invId }),
    getOrder: (invId) => getJson(`/api/orders/${encodeURIComponent(invId)}`)
  };
})();
