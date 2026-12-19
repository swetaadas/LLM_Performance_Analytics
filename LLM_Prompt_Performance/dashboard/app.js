/* ============================================================================
   LLM Prompt Performance Analytics — Interactive Dashboard Engine
   Author: Sweta Das (MCA Graduate)
   ============================================================================ */

(() => {
  "use strict";

  const DATA = window.LLM_DATA;
  if (!DATA) {
    document.body.innerHTML = "<p style='padding:40px;color:#fff'>Missing data.js dataset. Run scripts/build_data.py.</p>";
    return;
  }

  const T = DATA.tables;

  // Lookup maps for normalized relational joins
  const userById = new Map(T.Users.map((u) => [u.UserID, u]));
  const modelById = new Map(T.AI_Models.map((m) => [m.ModelID, m]));
  const catById = new Map(T.Prompt_Categories.map((c) => [c.CategoryID, c]));
  const sessionById = new Map(T.Sessions.map((s) => [s.SessionID, s]));
  const responseByPromptId = new Map(T.Responses.map((r) => [r.PromptID, r]));
  const metricByResponseId = new Map(T.Performance_Metrics.map((m) => [m.ResponseID, m]));
  const ratingByResponseId = new Map(T.Ratings.map((r) => [r.ResponseID, r]));
  const tagById = new Map(T.Tags.map((t) => [t.TagID, t]));
  const tagsByPromptId = new Map();
  for (const pt of T.Prompt_Tags) {
    const tag = tagById.get(pt.TagID);
    if (!tag) continue;
    if (!tagsByPromptId.has(pt.PromptID)) tagsByPromptId.set(pt.PromptID, []);
    tagsByPromptId.get(pt.PromptID).push(tag.TagName);
  }

  // Enriched joined fact records (mirrors vw_PromptAnalytics + full metadata)
  const RECORDS = T.Prompts.map((p) => {
    const user = userById.get(p.UserID) || {};
    const model = modelById.get(p.ModelID) || {};
    const cat = catById.get(p.CategoryID) || {};
    const session = sessionById.get(p.SessionID) || {};
    const resp = responseByPromptId.get(p.PromptID) || {};
    const metric = resp.ResponseID ? metricByResponseId.get(resp.ResponseID) || {} : {};
    const rating = resp.ResponseID ? ratingByResponseId.get(resp.ResponseID) || {} : {};
    return {
      promptId: p.PromptID,
      promptText: p.PromptText,
      createdAt: p.CreatedAt,
      date: (p.CreatedAt || "").slice(0, 10),
      userId: p.UserID,
      userName: user.UserName || "—",
      email: user.Email || "—",
      userRole: user.UserRole || "—",
      sessionId: p.SessionID,
      deviceType: session.DeviceType || "—",
      modelId: p.ModelID,
      modelName: model.ModelName || "—",
      provider: model.Provider || "—",
      costPer1K: model.CostPer1KTokens || 0,
      maxContext: model.MaxContextTokens || 0,
      categoryId: p.CategoryID,
      categoryName: cat.CategoryName || "—",
      responseId: resp.ResponseID || null,
      responseText: resp.ResponseText || "No response recorded.",
      generatedAt: resp.GeneratedAt || "—",
      latencyMs: metric.LatencyMs ?? 0,
      inputTokens: metric.InputTokens ?? 0,
      outputTokens: metric.OutputTokens ?? 0,
      totalTokens: metric.TotalTokens ?? 0,
      estimatedCost: metric.EstimatedCost ?? 0,
      processingTimeSec: metric.ProcessingTimeSec ?? 0,
      ratingValue: rating.RatingValue ?? 0,
      feedback: rating.Feedback || "—",
      ratedAt: rating.RatedAt || "—",
      tags: tagsByPromptId.get(p.PromptID) || [],
    };
  });

  // Palette constants
  const PROVIDER_COLORS = {
    OpenAI: "#818cf8",
    Anthropic: "#2dd4bf",
    Google: "#38bdf8",
    Meta: "#a78bfa",
    DeepSeek: "#fbbf24",
  };
  const FEEDBACK_COLORS = {
    Excellent: "#34d399",
    Helpful: "#38bdf8",
    "Needs Improvement": "#fbbf24",
    Incorrect: "#fb7185",
  };
  const DEVICE_COLORS = {
    Laptop: "#818cf8",
    Desktop: "#2dd4bf",
    Tablet: "#38bdf8",
    Mobile: "#fbbf24",
  };
  const ROLE_COLORS = {
    Student: "#818cf8",
    Developer: "#2dd4bf",
    Researcher: "#a78bfa",
    Admin: "#fbbf24",
  };

  // State
  const state = {
    tab: "overview",
    filters: { model: "all", category: "all", device: "all", rating: "all" },
    modelMetric: "rating",
    scatterX: "cost",
    activeView: "vw_PromptAnalytics",
    viewSearch: "",
    viewSort: { key: null, dir: "asc" },
    viewPage: 1,
    viewPageSize: 12,
    objTab: "queries",
    objSearch: "",
    selectedTable: "Prompts",
  };

  // Helpers
  const $ = (sel) => document.querySelector(sel);
  const $$ = (sel) => Array.from(document.querySelectorAll(sel));
  const avg = (arr, fn) => (arr.length ? arr.reduce((s, x) => s + fn(x), 0) / arr.length : 0);
  const sum = (arr, fn) => arr.reduce((s, x) => s + fn(x), 0);
  const fmtInt = (n) => Math.round(n).toLocaleString("en-US");
  const fmtMoney = (n) => `$${Number(n).toFixed(4)}`;
  const esc = (s) =>
    String(s ?? "")
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;");

  function badgeClassForFeedback(fb) {
    if (fb === "Excellent") return "badge-emerald";
    if (fb === "Helpful") return "badge-sky";
    if (fb === "Needs Improvement") return "badge-amber";
    return "badge-rose";
  }

  function renderStars(val) {
    const v = Math.round(Number(val) || 0);
    return `<span class="stars" title="${val}/5">${"★".repeat(v)}<span class="stars-muted">${"★".repeat(Math.max(0, 5 - v))}</span></span>`;
  }

  function providerBadge(p) {
    const map = { OpenAI: "badge-indigo", Anthropic: "badge-teal", Google: "badge-sky", Meta: "badge-violet", DeepSeek: "badge-amber" };
    return `<span class="badge ${map[p] || "badge-indigo"}">${esc(p)}</span>`;
  }

  function highlightSql(raw) {
    const code = esc(raw);
    const tokens = [];
    const stash = (html) => {
      const id = `\u0000${tokens.length}\u0000`;
      tokens.push(html);
      return id;
    };
    let out = code
      .replace(/(--[^\n]*)/g, (m) => stash(`<span class="sql-cmt">${m}</span>`))
      .replace(/('(?:''|[^'])*')/g, (m) => stash(`<span class="sql-str">${m}</span>`))
      .replace(/\b(SELECT|FROM|WHERE|JOIN|INNER|LEFT|RIGHT|ON|GROUP BY|ORDER BY|HAVING|AS|AND|OR|IN|DISTINCT|TOP|WITH|CREATE|VIEW|PROCEDURE|FUNCTION|TRIGGER|NONCLUSTERED|INDEX|ALTER|INSERT|INTO|VALUES|UPDATE|SET|DELETE|BEGIN|END|DECLARE|RETURN|RETURNS|IF|ELSE|EXISTS|NOT|NULL|CAST|DECIMAL|VARCHAR|NVARCHAR|INT|DATE|DATETIME|BETWEEN|EXEC|DESC|ASC|AFTER|INSTEAD OF|ROLLBACK|TRANSACTION|THROW|RAISERROR|COUNT|AVG|SUM|MIN|MAX|DATEDIFF|GETDATE)\b/gi, (m) => `<span class="sql-kw">${m.toUpperCase()}</span>`)
      .replace(/\b(\d+(?:\.\d+)?)\b/g, `<span class="sql-num">$1</span>`);
    return out.replace(/\u0000(\d+)\u0000/g, (_, idx) => tokens[Number(idx)]);
  }

  // Tooltip
  const tooltipEl = $("#chartTooltip");
  function showTooltip(evt, title, rows) {
    tooltipEl.innerHTML =
      `<div class="tt-title">${esc(title)}</div>` +
      rows.map(([k, v]) => `<div class="tt-row"><span>${esc(k)}</span><b>${esc(v)}</b></div>`).join("");
    tooltipEl.classList.remove("hidden");
    moveTooltip(evt);
  }
  function moveTooltip(evt) {
    const pad = 14;
    let x = evt.clientX + pad;
    let y = evt.clientY + pad;
    const rect = tooltipEl.getBoundingClientRect();
    if (x + rect.width > window.innerWidth - 12) x = evt.clientX - rect.width - pad;
    if (y + rect.height > window.innerHeight - 12) y = evt.clientY - rect.height - pad;
    tooltipEl.style.left = `${x}px`;
    tooltipEl.style.top = `${y}px`;
  }
  function hideTooltip() {
    tooltipEl.classList.add("hidden");
  }

  function showToast(msg) {
    const el = $("#toast");
    el.textContent = msg;
    el.classList.remove("hidden");
    clearTimeout(showToast._t);
    showToast._t = setTimeout(() => el.classList.add("hidden"), 2100);
  }

  // Filtering
  function getFilteredRecords() {
    return RECORDS.filter((r) => {
      if (state.filters.model !== "all" && r.modelName !== state.filters.model) return false;
      if (state.filters.category !== "all" && r.categoryName !== state.filters.category) return false;
      if (state.filters.device !== "all" && r.deviceType !== state.filters.device) return false;
      if (state.filters.rating === "5" && r.ratingValue !== 5) return false;
      if (state.filters.rating === "4" && r.ratingValue < 4) return false;
      if (state.filters.rating === "3" && r.ratingValue > 3) return false;
      return true;
    });
  }

  function populateFilters() {
    const modelSel = $("#filterModel");
    for (const m of T.AI_Models) {
      modelSel.insertAdjacentHTML("beforeend", `<option value="${esc(m.ModelName)}">${esc(m.ModelName)} (${esc(m.Provider)})</option>`);
    }
    const catSel = $("#filterCategory");
    for (const c of T.Prompt_Categories) {
      catSel.insertAdjacentHTML("beforeend", `<option value="${esc(c.CategoryName)}">${esc(c.CategoryName)}</option>`);
    }
    const devSel = $("#filterDevice");
    const devices = [...new Set(T.Sessions.map((s) => s.DeviceType))].sort();
    for (const d of devices) {
      devSel.insertAdjacentHTML("beforeend", `<option value="${esc(d)}">${esc(d)}</option>`);
    }
  }

  // Sparkline helper
  function sparkSvg(values, color) {
    if (!values.length) return "";
    const w = 64, h = 22;
    const min = Math.min(...values);
    const max = Math.max(...values);
    const span = max - min || 1;
    const pts = values
      .map((v, i) => {
        const x = (i / Math.max(1, values.length - 1)) * w;
        const y = h - 2 - ((v - min) / span) * (h - 4);
        return `${x.toFixed(1)},${y.toFixed(1)}`;
      })
      .join(" ");
    return `<svg class="kpi-spark" viewBox="0 0 ${w} ${h}"><polyline fill="none" stroke="${color}" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" points="${pts}"/></svg>`;
  }

  // ===================== OVERVIEW RENDER =====================
  function renderOverview() {
    const rows = getFilteredRecords();
    $("#filterSummary").textContent = `Showing ${rows.length} of ${RECORDS.length} prompts`;

    renderKPIs(rows);
    renderModelComparison(rows);
    renderTokenTrend(rows);
    renderCategories(rows);
    renderFeedbackDonut(rows);
    renderDevices(rows);
    renderRoles(rows);
    renderTags(rows);
    renderFeaturedTable(rows);
  }

  function renderKPIs(rows) {
    const totalPrompts = rows.length;
    const avgLatency = avg(rows, (r) => r.latencyMs);
    const totalTokens = sum(rows, (r) => r.totalTokens);
    const totalCost = sum(rows, (r) => r.estimatedCost);
    const avgRating = avg(rows, (r) => r.ratingValue);

    const byDate = groupBy(rows, (r) => r.date).sort((a, b) => a[0].localeCompare(b[0]));
    const trendCounts = byDate.map(([, items]) => items.length).slice(-14);
    const trendLat = byDate.map(([, items]) => avg(items, (x) => x.latencyMs)).slice(-14);
    const trendTok = byDate.map(([, items]) => sum(items, (x) => x.totalTokens)).slice(-14);
    const trendCost = byDate.map(([, items]) => sum(items, (x) => x.estimatedCost)).slice(-14);
    const trendRat = byDate.map(([, items]) => avg(items, (x) => x.ratingValue)).slice(-14);

    const cards = [
      {
        label: "Total Prompts",
        value: fmtInt(totalPrompts),
        sub: `${new Set(rows.map((r) => r.userId)).size} active users`,
        accent: "#818cf8",
        spark: trendCounts,
        icon: `<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>`,
      },
      {
        label: "Avg Latency",
        value: `${fmtInt(avgLatency)} ms`,
        sub: `${avg(rows, (r) => r.processingTimeSec).toFixed(2)}s avg proc`,
        accent: "#38bdf8",
        spark: trendLat,
        icon: `<circle cx="12" cy="12" r="9"/><polyline points="12 7 12 12 15 15"/>`,
      },
      {
        label: "Total Tokens",
        value: fmtInt(totalTokens),
        sub: `${fmtInt(sum(rows, (r) => r.inputTokens))} in · ${fmtInt(sum(rows, (r) => r.outputTokens))} out`,
        accent: "#2dd4bf",
        spark: trendTok,
        icon: `<polyline points="4 17 10 11 4 5"/><line x1="12" y1="19" x2="20" y2="19"/>`,
      },
      {
        label: "Total Est. Cost",
        value: `$${totalCost.toFixed(2)}`,
        sub: `${totalPrompts ? (totalCost / totalPrompts).toFixed(4) : "0.0000"} / prompt`,
        accent: "#a78bfa",
        spark: trendCost,
        icon: `<line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/>`,
      },
      {
        label: "Avg User Rating",
        value: `${avgRating.toFixed(2)}`,
        sub: `${rows.filter((r) => r.ratingValue >= 4).length} rated 4–5 ★`,
        accent: "#fbbf24",
        spark: trendRat,
        icon: `<polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/>`,
      },
    ];

    $("#kpiGrid").innerHTML = cards
      .map(
        (c) => `
      <div class="kpi-card" style="--kpi-accent:${c.accent}">
        <div class="kpi-top">
          <span class="kpi-label">${c.label}</span>
          <span class="kpi-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">${c.icon}</svg></span>
        </div>
        <div class="kpi-value">${c.value}</div>
        <div class="kpi-foot">
          <span>${c.sub}</span>
          ${sparkSvg(c.spark, c.accent)}
        </div>
      </div>`
      )
      .join("");
  }

  function groupBy(arr, keyFn) {
    const map = new Map();
    for (const item of arr) {
      const k = keyFn(item);
      if (!map.has(k)) map.set(k, []);
      map.get(k).push(item);
    }
    return Array.from(map.entries());
  }

  function renderModelComparison(rows) {
    const box = $("#chartModelComparison");
    if (!rows.length) {
      box.innerHTML = `<div class="chart-empty">No prompts match current filters.</div>`;
      return;
    }

    const metric = state.modelMetric;
    const stats = groupBy(rows, (r) => r.modelName).map(([name, items]) => ({
      name,
      provider: items[0].provider,
      count: items.length,
      rating: avg(items, (x) => x.ratingValue),
      latency: avg(items, (x) => x.latencyMs),
      tokens: sum(items, (x) => x.totalTokens),
      cost: sum(items, (x) => x.estimatedCost),
    }));

    const sorters = {
      rating: (a, b) => b.rating - a.rating,
      latency: (a, b) => a.latency - b.latency,
      tokens: (a, b) => b.tokens - a.tokens,
      cost: (a, b) => b.cost - a.cost,
    };
    stats.sort(sorters[metric]);

    const maxVal =
      metric === "rating" ? 5 : Math.max(...stats.map((s) => s[metric]), 1);
    const W = 560, H = 270;
    const pad = { top: 14, right: 64, bottom: 26, left: 128 };
    const innerW = W - pad.left - pad.right;
    const innerH = H - pad.top - pad.bottom;
    const rowH = innerH / stats.length;
    const barH = Math.min(20, rowH * 0.6);

    const fmt = (v) => {
      if (metric === "rating") return `${v.toFixed(2)} ★`;
      if (metric === "latency") return `${fmtInt(v)} ms`;
      if (metric === "tokens") return fmtInt(v);
      return `$${v.toFixed(4)}`;
    };

    let svg = `<svg viewBox="0 0 ${W} ${H}">`;
    // Grid ticks
    for (let i = 0; i <= 4; i++) {
      const gx = pad.left + (innerW * i) / 4;
      const tickVal = (maxVal * i) / 4;
      const tickLabel =
        metric === "rating"
          ? tickVal.toFixed(1)
          : metric === "cost"
          ? `$${tickVal.toFixed(2)}`
          : fmtInt(tickVal);
      svg += `<line class="grid-stroke" x1="${gx}" y1="${pad.top}" x2="${gx}" y2="${H - pad.bottom}" stroke-dasharray="3 3"/>`;
      svg += `<text class="axis-label" x="${gx}" y="${H - 8}" text-anchor="middle">${tickLabel}</text>`;
    }

    stats.forEach((s, i) => {
      const cy = pad.top + i * rowH + rowH / 2;
      const bw = Math.max(4, (s[metric] / maxVal) * innerW);
      const color = PROVIDER_COLORS[s.provider] || "#818cf8";
      svg += `
        <g class="chart-bar" data-idx="${i}">
          <text class="axis-label-sans" x="${pad.left - 10}" y="${cy + 4}" text-anchor="end">${esc(s.name)}</text>
          <rect x="${pad.left}" y="${cy - barH / 2}" width="${innerW}" height="${barH}" rx="6" fill="var(--bg-hover)"/>
          <rect x="${pad.left}" y="${cy - barH / 2}" width="${bw}" height="${barH}" rx="6" fill="${color}"/>
          <text class="axis-label" x="${pad.left + bw + 8}" y="${cy + 4}">${fmt(s[metric])}</text>
        </g>`;
    });
    svg += `</svg>`;
    box.innerHTML = svg;

    box.querySelectorAll(".chart-bar").forEach((el) => {
      const s = stats[Number(el.dataset.idx)];
      el.addEventListener("mouseenter", (e) =>
        showTooltip(e, `${s.name} (${s.provider})`, [
          ["Prompts", s.count],
          ["Avg Rating", `${s.rating.toFixed(2)} / 5`],
          ["Avg Latency", `${fmtInt(s.latency)} ms`],
          ["Total Tokens", fmtInt(s.tokens)],
          ["Total Cost", fmtMoney(s.cost)],
        ])
      );
      el.addEventListener("mousemove", moveTooltip);
      el.addEventListener("mouseleave", hideTooltip);
    });
  }

  function renderTokenTrend(rows) {
    const box = $("#chartTokenTrend");
    if (!rows.length) {
      box.innerHTML = `<div class="chart-empty">No prompts match current filters.</div>`;
      return;
    }

    const daily = groupBy(rows, (r) => r.date)
      .sort((a, b) => a[0].localeCompare(b[0]))
      .map(([date, items]) => ({
        date,
        inTok: sum(items, (x) => x.inputTokens),
        outTok: sum(items, (x) => x.outputTokens),
        total: sum(items, (x) => x.totalTokens),
        count: items.length,
      }));

    const W = 560, H = 270;
    const pad = { top: 18, right: 18, bottom: 30, left: 48 };
    const innerW = W - pad.left - pad.right;
    const innerH = H - pad.top - pad.bottom;
    const maxY = Math.max(...daily.map((d) => Math.max(d.inTok, d.outTok)), 100) * 1.12;
    const xOf = (i) =>
      daily.length === 1 ? pad.left + innerW / 2 : pad.left + (i / (daily.length - 1)) * innerW;
    const yOf = (v) => pad.top + innerH - (v / maxY) * innerH;

    const linePath = (key) =>
      daily.map((d, i) => `${i === 0 ? "M" : "L"}${xOf(i).toFixed(1)},${yOf(d[key]).toFixed(1)}`).join(" ");
    const areaPath = (key) =>
      `${linePath(key)} L${xOf(daily.length - 1).toFixed(1)},${(pad.top + innerH).toFixed(1)} L${xOf(0).toFixed(1)},${(pad.top + innerH).toFixed(1)} Z`;

    let svg = `<svg viewBox="0 0 ${W} ${H}">
      <defs>
        <linearGradient id="gradIn" x1="0" y1="0" x2="0" y2="1">
          <stop offset="0%" stop-color="#818cf8" stop-opacity="0.34"/>
          <stop offset="100%" stop-color="#818cf8" stop-opacity="0.0"/>
        </linearGradient>
        <linearGradient id="gradOut" x1="0" y1="0" x2="0" y2="1">
          <stop offset="0%" stop-color="#2dd4bf" stop-opacity="0.28"/>
          <stop offset="100%" stop-color="#2dd4bf" stop-opacity="0.0"/>
        </linearGradient>
      </defs>`;

    for (let i = 0; i <= 4; i++) {
      const y = pad.top + (innerH * i) / 4;
      const val = maxY * (1 - i / 4);
      svg += `<line class="grid-stroke" x1="${pad.left}" y1="${y}" x2="${W - pad.right}" y2="${y}" stroke-dasharray="3 3"/>`;
      svg += `<text class="axis-label" x="${pad.left - 8}" y="${y + 4}" text-anchor="end">${fmtInt(val)}</text>`;
    }

    svg += `<path d="${areaPath("inTok")}" fill="url(#gradIn)"/>`;
    svg += `<path d="${areaPath("outTok")}" fill="url(#gradOut)"/>`;
    svg += `<path d="${linePath("inTok")}" fill="none" stroke="#818cf8" stroke-width="2.2" stroke-linejoin="round"/>`;
    svg += `<path d="${linePath("outTok")}" fill="none" stroke="#2dd4bf" stroke-width="2.2" stroke-linejoin="round"/>`;

    const step = Math.max(1, Math.ceil(daily.length / 6));
    daily.forEach((d, i) => {
      if (i % step === 0 || i === daily.length - 1) {
        svg += `<text class="axis-label" x="${xOf(i)}" y="${H - 8}" text-anchor="middle">${d.date.slice(5)}</text>`;
      }
      svg += `<circle class="tt-dot" data-idx="${i}" cx="${xOf(i)}" cy="${yOf(d.inTok)}" r="3.2" fill="#818cf8" style="cursor:pointer"/>`;
      svg += `<circle class="tt-dot" data-idx="${i}" cx="${xOf(i)}" cy="${yOf(d.outTok)}" r="3.2" fill="#2dd4bf" style="cursor:pointer"/>`;
    });
    svg += `</svg>`;
    box.innerHTML = svg;

    box.querySelectorAll(".tt-dot").forEach((el) => {
      const d = daily[Number(el.dataset.idx)];
      el.addEventListener("mouseenter", (e) =>
        showTooltip(e, d.date, [
          ["Prompts", d.count],
          ["Input Tokens", fmtInt(d.inTok)],
          ["Output Tokens", fmtInt(d.outTok)],
          ["Total Tokens", fmtInt(d.total)],
        ])
      );
      el.addEventListener("mousemove", moveTooltip);
      el.addEventListener("mouseleave", hideTooltip);
    });
  }

  function renderCategories(rows) {
    const box = $("#chartCategories");
    if (!rows.length) {
      box.innerHTML = `<div class="chart-empty">No prompts match current filters.</div>`;
      return;
    }

    const stats = groupBy(rows, (r) => r.categoryName)
      .map(([name, items]) => ({
        name,
        count: items.length,
        latency: avg(items, (x) => x.latencyMs),
        rating: avg(items, (x) => x.ratingValue),
        tokens: sum(items, (x) => x.totalTokens),
      }))
      .sort((a, b) => b.count - a.count);

    const W = 740, H = 260;
    const pad = { top: 20, right: 20, bottom: 52, left: 44 };
    const innerW = W - pad.left - pad.right;
    const innerH = H - pad.top - pad.bottom;
    const maxCount = Math.max(...stats.map((s) => s.count), 1) * 1.15;
    const slot = innerW / stats.length;
    const bw = Math.min(46, slot * 0.56);

    const colors = ["#818cf8", "#2dd4bf", "#38bdf8", "#a78bfa", "#34d399", "#fbbf24", "#fb7185", "#60a5fa"];

    let svg = `<svg viewBox="0 0 ${W} ${H}">`;
    for (let i = 0; i <= 4; i++) {
      const y = pad.top + (innerH * i) / 4;
      svg += `<line class="grid-stroke" x1="${pad.left}" y1="${y}" x2="${W - pad.right}" y2="${y}" stroke-dasharray="3 3"/>`;
      svg += `<text class="axis-label" x="${pad.left - 8}" y="${y + 4}" text-anchor="end">${Math.round((maxCount * (4 - i)) / 4)}</text>`;
    }

    stats.forEach((s, i) => {
      const x = pad.left + i * slot + (slot - bw) / 2;
      const bh = (s.count / maxCount) * innerH;
      const y = pad.top + innerH - bh;
      const shortName = s.name.length > 13 ? s.name.slice(0, 12) + "…" : s.name;
      svg += `
        <g class="chart-bar" data-idx="${i}">
          <rect x="${x}" y="${y}" width="${bw}" height="${bh}" rx="8" fill="${colors[i % colors.length]}" fill-opacity="0.88"/>
          <text class="axis-label" x="${x + bw / 2}" y="${y - 6}" text-anchor="middle">${s.count} · ★${s.rating.toFixed(1)}</text>
          <text class="axis-label-sans" x="${x + bw / 2}" y="${H - 28}" text-anchor="middle">${esc(shortName)}</text>
          <text class="axis-label" x="${x + bw / 2}" y="${H - 12}" text-anchor="middle">${fmtInt(s.latency)}ms</text>
        </g>`;
    });
    svg += `</svg>`;
    box.innerHTML = svg;

    box.querySelectorAll(".chart-bar").forEach((el) => {
      const s = stats[Number(el.dataset.idx)];
      el.addEventListener("mouseenter", (e) =>
        showTooltip(e, s.name, [
          ["Total Prompts", s.count],
          ["Avg Rating", `${s.rating.toFixed(2)} / 5`],
          ["Avg Latency", `${fmtInt(s.latency)} ms`],
          ["Total Tokens", fmtInt(s.tokens)],
        ])
      );
      el.addEventListener("mousemove", moveTooltip);
      el.addEventListener("mouseleave", hideTooltip);
    });
  }

  function renderFeedbackDonut(rows) {
    const box = $("#chartFeedback");
    if (!rows.length) {
      box.innerHTML = `<div class="chart-empty">No ratings to display.</div>`;
      return;
    }

    const order = ["Excellent", "Helpful", "Needs Improvement", "Incorrect"];
    const counts = order.map((fb) => ({
      name: fb,
      count: rows.filter((r) => r.feedback === fb).length,
      color: FEEDBACK_COLORS[fb],
    }));
    const total = rows.length;
    const R = 70, C = 2 * Math.PI * R;
    let offset = 0;

    const segments = counts
      .filter((c) => c.count > 0)
      .map((c) => {
        const len = (c.count / total) * C;
        const seg = `<circle class="chart-bar" data-name="${esc(c.name)}" data-count="${c.count}" cx="98" cy="98" r="${R}" fill="none" stroke="${c.color}" stroke-width="22" stroke-dasharray="${len} ${C - len}" stroke-dashoffset="${-offset}" transform="rotate(-90 98 98)"/>`;
        offset += len;
        return seg;
      })
      .join("");

    const avgR = avg(rows, (r) => r.ratingValue).toFixed(2);
    box.innerHTML = `
      <div class="donut-wrap">
        <div class="donut-svg-box">
          <svg viewBox="0 0 196 196">
            <circle cx="98" cy="98" r="${R}" fill="none" stroke="var(--bg-hover)" stroke-width="22"/>
            ${segments}
            <text x="98" y="94" text-anchor="middle" fill="var(--text)" font-family="var(--font-mono)" font-size="24" font-weight="700">${avgR}</text>
            <text x="98" y="114" text-anchor="middle" fill="var(--text-muted)" font-size="11" font-weight="600">AVG RATING</text>
          </svg>
        </div>
        <div class="donut-legend">
          ${counts
            .map(
              (c) => `
            <div class="donut-leg-item">
              <span class="donut-leg-left"><i class="donut-dot" style="background:${c.color}"></i>${esc(c.name)}</span>
              <span class="donut-leg-val">${c.count}</span>
            </div>`
            )
            .join("")}
        </div>
      </div>`;

    box.querySelectorAll(".chart-bar").forEach((el) => {
      el.addEventListener("mouseenter", (e) => {
        const cnt = Number(el.dataset.count);
        showTooltip(e, el.dataset.name, [
          ["Responses", cnt],
          ["Share", `${((cnt / total) * 100).toFixed(1)}%`],
        ]);
      });
      el.addEventListener("mousemove", moveTooltip);
      el.addEventListener("mouseleave", hideTooltip);
    });
  }

  function renderHorizontalBars(boxId, items, colorMap) {
    const box = $(boxId);
    if (!items.length) {
      box.innerHTML = `<div class="chart-empty">No data</div>`;
      return;
    }
    const total = sum(items, (x) => x.value) || 1;
    const max = Math.max(...items.map((x) => x.value), 1);
    box.innerHTML = `<div class="h-bars">${items
      .map(
        (it) => `
      <div class="h-bar-row">
        <div class="h-bar-top">
          <span class="h-bar-name"><i class="donut-dot" style="background:${colorMap[it.name] || "#818cf8"}"></i>${esc(it.name)}</span>
          <span class="h-bar-val">${it.value} (${((it.value / total) * 100).toFixed(0)}%)</span>
        </div>
        <div class="h-bar-track">
          <div class="h-bar-fill" style="width:${(it.value / max) * 100}%;background:${colorMap[it.name] || "#818cf8"}"></div>
        </div>
      </div>`
      )
      .join("")}</div>`;
  }

  function renderDevices(rows) {
    const items = groupBy(rows, (r) => r.deviceType)
      .map(([name, arr]) => ({ name, value: arr.length }))
      .sort((a, b) => b.value - a.value);
    renderHorizontalBars("#chartDevices", items, DEVICE_COLORS);
  }

  function renderRoles(rows) {
    const items = groupBy(rows, (r) => r.userRole)
      .map(([name, arr]) => ({ name, value: arr.length }))
      .sort((a, b) => b.value - a.value);
    renderHorizontalBars("#chartRoles", items, ROLE_COLORS);
  }

  function renderTags(rows) {
    const box = $("#chartTags");
    const counts = new Map();
    for (const r of rows) {
      for (const t of r.tags) counts.set(t, (counts.get(t) || 0) + 1);
    }
    const sorted = Array.from(counts.entries()).sort((a, b) => b[1] - a[1]);
    if (!sorted.length) {
      box.innerHTML = `<div class="chart-empty">No tags</div>`;
      return;
    }
    box.innerHTML = `<div class="tag-pills">${sorted
      .map(([name, count]) => `<span class="tag-chip">#${esc(name)} <b>${count}</b></span>`)
      .join("")}</div>`;
  }

  function renderFeaturedTable(rows) {
    const top = [...rows].sort((a, b) => b.ratingValue - a.ratingValue || a.latencyMs - b.latencyMs).slice(0, 8);
    const tbl = $("#recentPromptsTable");
    tbl.innerHTML = `
      <thead>
        <tr>
          <th>ID</th>
          <th>Prompt</th>
          <th>Category</th>
          <th>Model</th>
          <th>Latency</th>
          <th>Tokens</th>
          <th>Cost</th>
          <th>Rating</th>
        </tr>
      </thead>
      <tbody>
        ${top
          .map(
            (r) => `
          <tr class="clickable" data-prompt-id="${r.promptId}">
            <td class="cell-mono">#${r.promptId}</td>
            <td class="cell-primary cell-truncate" title="${esc(r.promptText)}">${esc(r.promptText)}</td>
            <td><span class="badge badge-indigo">${esc(r.categoryName)}</span></td>
            <td>${esc(r.modelName)}</td>
            <td class="cell-mono">${fmtInt(r.latencyMs)} ms</td>
            <td class="cell-mono">${fmtInt(r.totalTokens)}</td>
            <td class="cell-mono">${fmtMoney(r.estimatedCost)}</td>
            <td>${renderStars(r.ratingValue)}</td>
          </tr>`
          )
          .join("")}
      </tbody>`;
    tbl.querySelectorAll("tr.clickable").forEach((tr) =>
      tr.addEventListener("click", () => openPromptDrawer(Number(tr.dataset.promptId)))
    );
  }

  // ===================== MODELS LAB RENDER =====================
  function renderModelsLab() {
    const modelStats = T.AI_Models.map((m) => {
      const items = RECORDS.filter((r) => r.modelId === m.ModelID);
      return {
        ...m,
        count: items.length,
        avgLatency: avg(items, (x) => x.latencyMs),
        avgRating: avg(items, (x) => x.ratingValue),
        totalTokens: sum(items, (x) => x.totalTokens),
        totalCost: sum(items, (x) => x.estimatedCost),
        avgProc: avg(items, (x) => x.processingTimeSec),
      };
    });

    renderScatter(modelStats);
    renderProviders(modelStats);

    const maxCtx = Math.max(...modelStats.map((m) => m.MaxContextTokens));
    $("#modelsCards").innerHTML = modelStats
      .sort((a, b) => b.avgRating - a.avgRating)
      .map((m) => {
        const ctxPct = Math.max(8, (Math.log10(m.MaxContextTokens) / Math.log10(maxCtx)) * 100);
        return `
        <article class="model-card glass">
          <div class="model-card-head">
            <div>
              <h3>${esc(m.ModelName)}</h3>
              <div style="margin-top:6px">${providerBadge(m.Provider)}</div>
            </div>
            <div style="text-align:right">
              <div class="cell-mono" style="font-size:1.05rem;font-weight:700;color:var(--accent-amber)">★ ${m.avgRating.toFixed(2)}</div>
              <div style="font-size:0.68rem;color:var(--text-muted)">${m.count} prompts</div>
            </div>
          </div>
          <div class="model-metrics">
            <div class="mm-item"><div class="mm-label">Cost / 1K</div><div class="mm-val">$${m.CostPer1KTokens.toFixed(4)}</div></div>
            <div class="mm-item"><div class="mm-label">Avg Latency</div><div class="mm-val">${fmtInt(m.avgLatency)}ms</div></div>
            <div class="mm-item"><div class="mm-label">Total Tokens</div><div class="mm-val">${fmtInt(m.totalTokens)}</div></div>
            <div class="mm-item"><div class="mm-label">Total Spend</div><div class="mm-val">$${m.totalCost.toFixed(3)}</div></div>
          </div>
          <div>
            <div class="context-bar-label"><span>Context Window</span><span class="cell-mono">${fmtInt(m.MaxContextTokens)} tok</span></div>
            <div class="h-bar-track"><div class="h-bar-fill" style="width:${ctxPct}%;background:${PROVIDER_COLORS[m.Provider]}"></div></div>
          </div>
        </article>`;
      })
      .join("");
  }

  function renderScatter(stats) {
    const box = $("#chartScatter");
    const xKey = state.scatterX === "cost" ? "CostPer1KTokens" : "avgLatency";
    const W = 560, H = 330;
    const pad = { top: 24, right: 32, bottom: 44, left: 52 };
    const innerW = W - pad.left - pad.right;
    const innerH = H - pad.top - pad.bottom;

    const maxX = Math.max(...stats.map((s) => s[xKey])) * 1.15;
    const minY = Math.max(1, Math.min(...stats.map((s) => s.avgRating)) - 0.35);
    const maxY = Math.min(5, Math.max(...stats.map((s) => s.avgRating)) + 0.3);

    const xOf = (v) => pad.left + (v / maxX) * innerW;
    const yOf = (v) => pad.top + innerH - ((v - minY) / (maxY - minY || 1)) * innerH;

    let svg = `<svg viewBox="0 0 ${W} ${H}">`;
    for (let i = 0; i <= 4; i++) {
      const y = pad.top + (innerH * i) / 4;
      const val = maxY - ((maxY - minY) * i) / 4;
      svg += `<line class="grid-stroke" x1="${pad.left}" y1="${y}" x2="${W - pad.right}" y2="${y}" stroke-dasharray="3 3"/>`;
      svg += `<text class="axis-label" x="${pad.left - 8}" y="${y + 4}" text-anchor="end">${val.toFixed(1)}</text>`;

      const x = pad.left + (innerW * i) / 4;
      const xv = (maxX * i) / 4;
      svg += `<line class="grid-stroke" x1="${x}" y1="${pad.top}" x2="${x}" y2="${H - pad.bottom}" stroke-dasharray="3 3"/>`;
      svg += `<text class="axis-label" x="${x}" y="${H - 22}" text-anchor="middle">${state.scatterX === "cost" ? `$${xv.toFixed(3)}` : `${fmtInt(xv)}ms`}</text>`;
    }
    svg += `<text class="axis-label-sans" x="${pad.left + innerW / 2}" y="${H - 4}" text-anchor="middle">${state.scatterX === "cost" ? "Cost per 1K Tokens (USD)" : "Average Latency (ms)"}</text>`;

    stats.forEach((s, i) => {
      const cx = xOf(s[xKey]);
      const cy = yOf(s.avgRating);
      const r = 10 + Math.sqrt(s.count) * 4;
      const color = PROVIDER_COLORS[s.provider || s.Provider] || "#818cf8";
      svg += `
        <g class="chart-bar" data-idx="${i}">
          <circle cx="${cx}" cy="${cy}" r="${r}" fill="${color}" fill-opacity="0.32" stroke="${color}" stroke-width="2"/>
          <text class="axis-label-sans" x="${cx}" y="${cy - r - 6}" text-anchor="middle" style="font-size:10.5px">${esc(s.ModelName)}</text>
        </g>`;
    });
    svg += `</svg>`;
    box.innerHTML = svg;

    box.querySelectorAll(".chart-bar").forEach((el) => {
      const s = stats[Number(el.dataset.idx)];
      el.addEventListener("mouseenter", (e) =>
        showTooltip(e, `${s.ModelName} (${s.Provider})`, [
          ["Avg Rating", `${s.avgRating.toFixed(2)} ★`],
          ["Cost / 1K", `$${s.CostPer1KTokens.toFixed(4)}`],
          ["Avg Latency", `${fmtInt(s.avgLatency)} ms`],
          ["Total Prompts", s.count],
        ])
      );
      el.addEventListener("mousemove", moveTooltip);
      el.addEventListener("mouseleave", hideTooltip);
    });
  }

  function renderProviders(modelStats) {
    const box = $("#chartProviders");
    const provs = groupBy(modelStats, (m) => m.Provider)
      .map(([name, items]) => ({
        name,
        prompts: sum(items, (x) => x.count),
        cost: sum(items, (x) => x.totalCost),
        tokens: sum(items, (x) => x.totalTokens),
        models: items.length,
        avgRating: avg(items, (x) => x.avgRating),
      }))
      .sort((a, b) => b.prompts - a.prompts);

    const maxP = Math.max(...provs.map((p) => p.prompts), 1);
    box.innerHTML = `<div class="h-bars" style="gap:16px;padding-top:12px">${provs
      .map(
        (p) => `
      <div class="h-bar-row">
        <div class="h-bar-top">
          <span class="h-bar-name"><i class="donut-dot" style="background:${PROVIDER_COLORS[p.name]}"></i>${esc(p.name)} <span style="color:var(--text-muted);font-weight:400;font-size:0.74rem">(${p.models} model${p.models > 1 ? "s" : ""})</span></span>
          <span class="h-bar-val">${p.prompts} prompts · ★${p.avgRating.toFixed(2)} · $${p.cost.toFixed(3)}</span>
        </div>
        <div class="h-bar-track" style="height:10px">
          <div class="h-bar-fill" style="width:${(p.prompts / maxP) * 100}%;background:${PROVIDER_COLORS[p.name]}"></div>
        </div>
        <div style="font-size:0.71rem;color:var(--text-muted);font-family:var(--font-mono)">${fmtInt(p.tokens)} total tokens consumed</div>
      </div>`
      )
      .join("")}</div>`;
  }

  // ===================== SQL VIEWS EXPLORER =====================
  function computeViews() {
    return {
      vw_UserActivitySummary: T.Users.map((u) => {
        const sess = T.Sessions.filter((s) => s.UserID === u.UserID);
        const prompts = RECORDS.filter((r) => r.userId === u.UserID);
        return {
          UserID: u.UserID,
          UserName: u.UserName,
          Email: u.Email,
          TotalSessions: sess.length,
          TotalPrompts: prompts.length,
          TotalResponses: prompts.filter((p) => p.responseId).length,
        };
      }),
      vw_ModelPerformance: T.AI_Models.map((m) => {
        const items = RECORDS.filter((r) => r.modelId === m.ModelID);
        return {
          ModelName: m.ModelName,
          Provider: m.Provider,
          "Total Responses Generated": items.filter((i) => i.responseId).length,
          "Average Latency (ms)": Number(avg(items, (x) => x.latencyMs).toFixed(1)),
          "Cost Per 1K Tokens": m.CostPer1KTokens,
          "Average Rating": Number(avg(items, (x) => x.ratingValue).toFixed(2)),
        };
      }),
      vw_PromptAnalytics: RECORDS.map((r) => ({
        PromptID: r.promptId,
        PromptText: r.promptText,
        CategoryName: r.categoryName,
        "Model Used": r.modelName,
        "Response Time (s)": r.processingTimeSec,
        TotalTokens: r.totalTokens,
        "User Rating": r.ratingValue,
      })),
      vw_CategoryStatistics: T.Prompt_Categories.map((c) => {
        const items = RECORDS.filter((r) => r.categoryId === c.CategoryID);
        return {
          CategoryName: c.CategoryName,
          "Total Prompts": items.length,
          "Average Rating": Number(avg(items, (x) => x.ratingValue).toFixed(2)),
          "Average Latency (ms)": Number(avg(items, (x) => x.latencyMs).toFixed(1)),
        };
      }),
      vw_SessionDetails: T.Sessions.map((s) => {
        const u = userById.get(s.UserID) || {};
        const dur =
          s.SessionStart && s.SessionEnd
            ? Math.round((new Date(s.SessionEnd.replace(" ", "T")) - new Date(s.SessionStart.replace(" ", "T"))) / 60000)
            : null;
        return {
          SessionID: s.SessionID,
          UserName: u.UserName || "—",
          "Login Time": s.SessionStart,
          "Logout Time": s.SessionEnd,
          "Duration (Mins)": dur,
          "Device Used": s.DeviceType,
        };
      }),
      vw_TopRatedResponses: RECORDS.filter((r) => r.ratingValue >= 4).map((r) => ({
        ResponseID: r.responseId,
        ModelName: r.modelName,
        PromptText: r.promptText,
        Rating: r.ratingValue,
        Feedback: r.feedback,
        _promptId: r.promptId,
      })),
    };
  }

  const COMPUTED_VIEWS = computeViews();

  function renderViewExplorer() {
    const viewDefs = DATA.objects.views;
    $("#viewPills").innerHTML = viewDefs
      .map(
        (v) => `
      <button class="view-pill ${v.name === state.activeView ? "active" : ""}" data-view="${v.name}">
        <span>${esc(v.title)}</span>
        <code>${esc(v.name)}</code>
      </button>`
      )
      .join("");

    $$("#viewPills .view-pill").forEach((btn) =>
      btn.addEventListener("click", () => {
        state.activeView = btn.dataset.view;
        state.viewSort = { key: null, dir: "asc" };
        state.viewPage = 1;
        renderViewExplorer();
      })
    );

    const def = viewDefs.find((v) => v.name === state.activeView) || viewDefs[0];
    let rows = [...(COMPUTED_VIEWS[def.name] || [])];
    const cols = rows.length ? Object.keys(rows[0]).filter((k) => !k.startsWith("_")) : [];

    // Search
    const q = state.viewSearch.trim().toLowerCase();
    if (q) {
      rows = rows.filter((r) => cols.some((c) => String(r[c] ?? "").toLowerCase().includes(q)));
    }

    // Sort
    if (state.viewSort.key) {
      const { key, dir } = state.viewSort;
      rows.sort((a, b) => {
        const av = a[key], bv = b[key];
        if (typeof av === "number" && typeof bv === "number") return dir === "asc" ? av - bv : bv - av;
        return dir === "asc" ? String(av).localeCompare(String(bv)) : String(bv).localeCompare(String(av));
      });
    }

    $("#activeViewTitle").textContent = def.name;
    $("#activeViewMeta").textContent = `${def.title} · ${rows.length} rows computed live from SQL dataset`;
    $("#activeViewSqlCode").innerHTML = highlightSql(def.sql);

    // Paginate
    const totalPages = Math.max(1, Math.ceil(rows.length / state.viewPageSize));
    state.viewPage = Math.min(state.viewPage, totalPages);
    const start = (state.viewPage - 1) * state.viewPageSize;
    const pageRows = rows.slice(start, start + state.viewPageSize);

    const tbl = $("#viewDataTable");
    tbl.innerHTML = `
      <thead>
        <tr>
          ${cols
            .map((c) => {
              const sorted = state.viewSort.key === c;
              const ind = sorted ? (state.viewSort.dir === "asc" ? "▲" : "▼") : "⇅";
              return `<th class="${sorted ? "sorted" : ""}" data-col="${esc(c)}">${esc(c)} <span class="sort-ind">${ind}</span></th>`;
            })
            .join("")}
        </tr>
      </thead>
      <tbody>
        ${
          pageRows.length
            ? pageRows
                .map((r) => {
                  const pid = r.PromptID || r._promptId;
                  return `<tr class="${pid ? "clickable" : ""}" ${pid ? `data-prompt-id="${pid}"` : ""}>
                    ${cols
                      .map((c) => {
                        const val = r[c];
                        if (c === "Feedback") return `<td><span class="badge ${badgeClassForFeedback(val)}">${esc(val)}</span></td>`;
                        if (c === "Provider") return `<td>${providerBadge(val)}</td>`;
                        if (c === "Rating" || c === "User Rating") return `<td>${renderStars(val)}</td>`;
                        if (c === "PromptText") return `<td class="cell-primary cell-truncate" title="${esc(val)}">${esc(val)}</td>`;
                        if (typeof val === "number") return `<td class="cell-mono">${Number.isInteger(val) ? fmtInt(val) : val}</td>`;
                        return `<td>${esc(val ?? "—")}</td>`;
                      })
                      .join("")}
                  </tr>`;
                })
                .join("")
            : `<tr><td colspan="${cols.length}" style="text-align:center;padding:30px;color:var(--text-muted)">No matching rows found.</td></tr>`
        }
      </tbody>`;

    tbl.querySelectorAll("th").forEach((th) =>
      th.addEventListener("click", () => {
        const col = th.dataset.col;
        state.viewSort = {
          key: col,
          dir: state.viewSort.key === col && state.viewSort.dir === "asc" ? "desc" : "asc",
        };
        renderViewExplorer();
      })
    );
    tbl.querySelectorAll("tr.clickable").forEach((tr) =>
      tr.addEventListener("click", () => openPromptDrawer(Number(tr.dataset.promptId)))
    );

    $("#viewRowInfo").textContent = rows.length
      ? `Showing ${start + 1}–${Math.min(start + state.viewPageSize, rows.length)} of ${rows.length} rows`
      : "0 rows";

    const pag = $("#viewPagination");
    pag.innerHTML = "";
    const makeBtn = (label, page, disabled, active) => {
      const b = document.createElement("button");
      b.className = `page-btn ${active ? "active" : ""}`;
      b.textContent = label;
      b.disabled = disabled;
      b.addEventListener("click", () => {
        state.viewPage = page;
        renderViewExplorer();
      });
      return b;
    };
    pag.appendChild(makeBtn("‹", state.viewPage - 1, state.viewPage <= 1, false));
    for (let p = 1; p <= totalPages; p++) {
      pag.appendChild(makeBtn(String(p), p, false, p === state.viewPage));
    }
    pag.appendChild(makeBtn("›", state.viewPage + 1, state.viewPage >= totalPages, false));

    // Store current rows for CSV export
    state._currentExport = { name: def.name, cols, rows };
  }

  // ===================== SCHEMA & OBJECTS =====================
  const ER_LAYOUT = {
    Users: { x: 24, y: 24, w: 185 },
    Sessions: { x: 260, y: 24, w: 185 },
    AI_Models: { x: 24, y: 230, w: 185 },
    Prompt_Categories: { x: 260, y: 280, w: 185 },
    Prompts: { x: 496, y: 120, w: 190 },
    Responses: { x: 735, y: 40, w: 180 },
    Performance_Metrics: { x: 940, y: 40, w: 165 },
    Ratings: { x: 735, y: 250, w: 180 },
    Tags: { x: 496, y: 395, w: 190 },
    Prompt_Tags: { x: 735, y: 412, w: 180 },
  };

  function renderER() {
    const svg = $("#erSvg");
    const edges = [];
    for (const s of DATA.schema) {
      for (const fk of s.fks) {
        const target = fk.split(".")[0];
        edges.push({ from: s.table, to: target });
      }
    }

    const center = (tbl) => {
      const pos = ER_LAYOUT[tbl];
      const sch = DATA.schema.find((s) => s.table === tbl);
      const h = 32 + sch.columns.length * 16 + 8;
      return { x: pos.x + pos.w / 2, y: pos.y + h / 2, left: pos.x, right: pos.x + pos.w, top: pos.y, bottom: pos.y + h, h };
    };

    const sel = state.selectedTable;
    const connected = new Set([sel]);
    edges.forEach((e) => {
      if (e.from === sel) connected.add(e.to);
      if (e.to === sel) connected.add(e.from);
    });

    let html = "";
    // Edges first
    for (const e of edges) {
      const a = center(e.from);
      const b = center(e.to);
      const mx = (a.x + b.x) / 2;
      const active = e.from === sel || e.to === sel;
      html += `<path class="er-edge ${active ? "active" : ""}" d="M${a.x},${a.y} C${mx},${a.y} ${mx},${b.y} ${b.x},${b.y}"/>`;
    }

    // Nodes
    for (const s of DATA.schema) {
      const pos = ER_LAYOUT[s.table];
      const h = 32 + s.columns.length * 16 + 8;
      const rowCount = (T[s.table] || []).length;
      const isSel = s.table === sel;
      const isDim = sel && !connected.has(s.table);
      const fkCols = new Set(s.fks.map((f) => f.split(".")[1]));
      const pkCols = new Set(s.pk.split(",").map((p) => p.trim()));

      html += `<g class="er-node ${isSel ? "selected" : ""} ${isDim ? "dimmed" : ""}" data-table="${s.table}" transform="translate(${pos.x},${pos.y})">
        <rect class="er-box" width="${pos.w}" height="${h}" rx="10"/>
        <rect class="er-head" width="${pos.w}" height="28" rx="10"/>
        <text class="er-title" x="10" y="18">${s.table}</text>
        <text class="er-count" x="${pos.w - 10}" y="18" text-anchor="end">${rowCount}</text>
        ${s.columns
          .map((c, idx) => {
            const cls = pkCols.has(c) ? "er-col-pk" : fkCols.has(c) ? "er-col-fk" : "er-col";
            const prefix = pkCols.has(c) ? "PK " : fkCols.has(c) ? "FK " : "   ";
            return `<text class="${cls}" x="10" y="${44 + idx * 16}">${prefix}${c}</text>`;
          })
          .join("")}
      </g>`;
    }

    svg.innerHTML = html;
    svg.querySelectorAll(".er-node").forEach((node) => {
      node.addEventListener("click", () => {
        state.selectedTable = node.dataset.table;
        renderER();
        renderERInspector();
      });
    });
    renderERInspector();
  }

  function renderERInspector() {
    const tblName = state.selectedTable;
    const box = $("#erInspector");
    const rows = T[tblName] || [];
    const sch = DATA.schema.find((s) => s.table === tblName);
    if (!sch) return;
    box.classList.remove("hidden");
    const sample = rows.slice(0, 5);
    const cols = sch.columns;
    box.innerHTML = `
      <div class="card-head" style="align-items:center">
        <div>
          <span class="badge badge-indigo">Table Preview</span>
          <h3 style="margin:6px 0 0;font-family:var(--font-mono);font-size:1rem">${tblName} <span style="color:var(--text-muted);font-weight:400;font-size:0.8rem">(${rows.length} rows · PK: ${sch.pk})</span></h3>
        </div>
        <span class="muted-sm">${sch.fks.length ? `FK → ${sch.fks.join(", ")}` : "Root dimension table"}</span>
      </div>
      <div class="table-wrap">
        <table class="data-table">
          <thead><tr>${cols.map((c) => `<th>${esc(c)}</th>`).join("")}</tr></thead>
          <tbody>
            ${sample
              .map(
                (r) =>
                  `<tr>${cols
                    .map((c) => `<td class="cell-truncate ${typeof r[c] === "number" ? "cell-mono" : ""}" title="${esc(r[c])}">${esc(r[c] ?? "NULL")}</td>`)
                    .join("")}</tr>`
              )
              .join("")}
          </tbody>
        </table>
      </div>`;
  }

  function renderObjects() {
    const kind = state.objTab;
    const list = DATA.objects[kind] || [];
    const q = state.objSearch.trim().toLowerCase();
    const filtered = q
      ? list.filter((it) =>
          `${it.name || ""} ${it.title || ""} ${it.description || ""} ${it.sql || ""}`.toLowerCase().includes(q)
        )
      : list;

    const container = $("#objectsList");
    if (!filtered.length) {
      container.innerHTML = `<div class="chart-empty" style="grid-column:1/-1">No matching SQL objects found.</div>`;
      return;
    }

    container.innerHTML = filtered
      .map((it, idx) => {
        const title = it.title ? `#${String(it.id).padStart(2, "0")} · ${it.title}` : it.name;
        const desc = it.description || (kind === "queries" ? "09_Analytical_Queries.sql" : "");
        const id = `obj-sql-${kind}-${idx}`;
        return `
        <article class="obj-card">
          <div class="obj-card-head">
            <div>
              <div class="obj-card-title">${esc(title)}</div>
              ${desc ? `<div class="obj-card-desc">${esc(desc)}</div>` : ""}
            </div>
            <button class="btn-copy" data-copy-target="${id}" type="button">Copy</button>
          </div>
          <pre><code id="${id}" class="sql-code">${highlightSql(it.sql)}</code></pre>
        </article>`;
      })
      .join("");
  }

  // ===================== DETAIL DRAWER =====================
  function openPromptDrawer(promptId) {
    const r = RECORDS.find((x) => x.promptId === promptId);
    if (!r) return;
    $("#drawerEyebrow").textContent = `PROMPT #${r.promptId} · ${r.createdAt}`;
    $("#drawerTitle").textContent = `${r.modelName} (${r.provider})`;
    const inPct = r.totalTokens ? (r.inputTokens / r.totalTokens) * 100 : 50;
    $("#drawerBody").innerHTML = `
      <div style="display:flex;flex-wrap:wrap;gap:8px;align-items:center">
        ${providerBadge(r.provider)}
        <span class="badge badge-indigo">${esc(r.categoryName)}</span>
        <span class="badge ${badgeClassForFeedback(r.feedback)}">${esc(r.feedback)}</span>
        ${renderStars(r.ratingValue)}
      </div>
      <div>
        <div class="drawer-section-label">Prompt Text</div>
        <div class="drawer-text-box">${esc(r.promptText)}</div>
      </div>
      <div>
        <div class="drawer-section-label">AI Model Response</div>
        <div class="drawer-text-box" style="color:var(--text-secondary)">${esc(r.responseText)}</div>
      </div>
      <div>
        <div class="drawer-section-label">Performance Metrics</div>
        <div class="drawer-metrics">
          <div class="mm-item"><div class="mm-label">Latency</div><div class="mm-val">${fmtInt(r.latencyMs)} ms</div></div>
          <div class="mm-item"><div class="mm-label">Processing Time</div><div class="mm-val">${r.processingTimeSec} s</div></div>
          <div class="mm-item"><div class="mm-label">Total Tokens</div><div class="mm-val">${fmtInt(r.totalTokens)}</div></div>
          <div class="mm-item"><div class="mm-label">Estimated Cost</div><div class="mm-val">${fmtMoney(r.estimatedCost)}</div></div>
        </div>
      </div>
      <div>
        <div class="context-bar-label"><span>Input: ${r.inputTokens} tok (${inPct.toFixed(0)}%)</span><span>Output: ${r.outputTokens} tok (${(100 - inPct).toFixed(0)}%)</span></div>
        <div class="h-bar-track" style="height:10px;display:flex">
          <div style="width:${inPct}%;background:var(--accent-indigo)"></div>
          <div style="width:${100 - inPct}%;background:var(--accent-teal)"></div>
        </div>
      </div>
      <div>
        <div class="drawer-section-label">Session &amp; User Context</div>
        <div class="drawer-text-box" style="font-size:0.8rem">
          <div><strong>User:</strong> ${esc(r.userName)} (${esc(r.userRole)})</div>
          <div><strong>Email:</strong> ${esc(r.email)}</div>
          <div><strong>Session:</strong> #${r.sessionId} · Device: ${esc(r.deviceType)}</div>
        </div>
      </div>
      ${
        r.tags.length
          ? `<div><div class="drawer-section-label">Tags</div><div class="tag-pills">${r.tags.map((t) => `<span class="tag-chip">#${esc(t)}</span>`).join("")}</div></div>`
          : ""
      }`;
    $("#drawerBackdrop").classList.remove("hidden");
    $("#detailDrawer").classList.remove("hidden");
    $("#detailDrawer").setAttribute("aria-hidden", "false");
  }

  function closeDrawer() {
    $("#drawerBackdrop").classList.add("hidden");
    $("#detailDrawer").classList.add("hidden");
    $("#detailDrawer").setAttribute("aria-hidden", "true");
  }

  // ===================== CSV EXPORT =====================
  function exportCurrentCsv() {
    const exp = state._currentExport;
    if (!exp || !exp.rows.length) return;
    const csvRows = [
      exp.cols.join(","),
      ...exp.rows.map((r) =>
        exp.cols
          .map((c) => {
            const s = String(r[c] ?? "").replace(/"/g, '""');
            return /[",\n]/.test(s) ? `"${s}"` : s;
          })
          .join(",")
      ),
    ];
    const blob = new Blob([csvRows.join("\n")], { type: "text/csv;charset=utf-8;" });
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = `${exp.name}.csv`;
    a.click();
    URL.revokeObjectURL(url);
    showToast(`Exported ${exp.name}.csv`);
  }

  // ===================== NAVIGATION & EVENTS =====================
  function switchTab(tab) {
    state.tab = tab;
    $$(".nav-tab").forEach((b) => {
      const act = b.dataset.tab === tab;
      b.classList.toggle("active", act);
      b.setAttribute("aria-selected", String(act));
    });
    $$(".tab-panel").forEach((p) => p.classList.toggle("active", p.id === `tab-${tab}`));
    window.scrollTo({ top: 0, behavior: "smooth" });
    if (tab === "models") renderModelsLab();
    if (tab === "explorer") renderViewExplorer();
    if (tab === "schema") {
      renderER();
      renderObjects();
    }
  }

  function initEvents() {
    $$(".nav-tab").forEach((btn) => btn.addEventListener("click", () => switchTab(btn.dataset.tab)));
    $$("[data-goto-tab]").forEach((btn) => btn.addEventListener("click", () => switchTab(btn.dataset.gotoTab)));

    // Theme toggle
    $("#themeToggle").addEventListener("click", () => {
      const cur = document.documentElement.getAttribute("data-theme") || "dark";
      const next = cur === "dark" ? "light" : "dark";
      document.documentElement.setAttribute("data-theme", next);
      localStorage.setItem("llm-dash-theme", next);
    });
    const savedTheme = localStorage.getItem("llm-dash-theme");
    if (savedTheme) document.documentElement.setAttribute("data-theme", savedTheme);

    // Filters
    ["Model", "Category", "Device", "Rating"].forEach((k) => {
      $(`#filter${k}`).addEventListener("change", (e) => {
        state.filters[k.toLowerCase()] = e.target.value;
        renderOverview();
      });
    });
    $("#resetFilters").addEventListener("click", () => {
      state.filters = { model: "all", category: "all", device: "all", rating: "all" };
      ["Model", "Category", "Device", "Rating"].forEach((k) => ($(`#filter${k}`).value = "all"));
      renderOverview();
      showToast("Filters reset");
    });

    // Model comparison metric toggle
    $$("#modelMetricToggle .seg-btn").forEach((btn) =>
      btn.addEventListener("click", () => {
        $$("#modelMetricToggle .seg-btn").forEach((b) => b.classList.remove("active"));
        btn.classList.add("active");
        state.modelMetric = btn.dataset.metric;
        renderModelComparison(getFilteredRecords());
      })
    );

    // Scatter X toggle
    $$("#scatterXToggle .seg-btn").forEach((btn) =>
      btn.addEventListener("click", () => {
        $$("#scatterXToggle .seg-btn").forEach((b) => b.classList.remove("active"));
        btn.classList.add("active");
        state.scatterX = btn.dataset.x;
        renderModelsLab();
      })
    );

    // SQL Explorer controls
    $("#viewSearch").addEventListener("input", (e) => {
      state.viewSearch = e.target.value;
      state.viewPage = 1;
      renderViewExplorer();
    });
    $("#toggleViewSql").addEventListener("click", (e) => {
      const dr = $("#viewSqlDrawer");
      const hidden = dr.classList.toggle("hidden");
      e.target.textContent = hidden ? "Show T-SQL" : "Hide T-SQL";
    });
    $("#exportCsvBtn").addEventListener("click", exportCurrentCsv);

    // Objects tabs & search
    $$("#objTabs .seg-btn").forEach((btn) =>
      btn.addEventListener("click", () => {
        $$("#objTabs .seg-btn").forEach((b) => b.classList.remove("active"));
        btn.classList.add("active");
        state.objTab = btn.dataset.obj;
        renderObjects();
      })
    );
    $("#objSearch").addEventListener("input", (e) => {
      state.objSearch = e.target.value;
      renderObjects();
    });

    // Copy buttons (delegated)
    document.addEventListener("click", (e) => {
      const copyBtn = e.target.closest("[data-copy-target]");
      if (!copyBtn) return;
      const target = document.getElementById(copyBtn.dataset.copyTarget);
      if (!target) return;
      navigator.clipboard.writeText(target.textContent).then(
        () => showToast("SQL copied to clipboard"),
        () => showToast("Select SQL manually to copy")
      );
    });

    // Drawer close
    $("#drawerClose").addEventListener("click", closeDrawer);
    $("#drawerBackdrop").addEventListener("click", closeDrawer);
    document.addEventListener("keydown", (e) => {
      if (e.key === "Escape") closeDrawer();
    });
  }

  // Boot
  populateFilters();
  initEvents();
  renderOverview();
})();
