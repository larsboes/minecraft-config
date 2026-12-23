(() => {
  'use strict';

  const TILE_SIZE = 128;
  const CHUNK_BLOCKS = 16;
  const KEY_BIAS = 2097152; // ±2^21 chunks (±33.5M blocks) fits safely in JS float53
  const KEY_STRIDE = 4194304;
  const MIN_ZOOM = 0.25;
  const MAX_ZOOM = 256;

  const STATUS_KEEP = 0;
  const STATUS_REVIEW = 1;
  const STATUS_COLD = 2;
  const STATUS_NAMES = ['keep', 'review', 'cold'];
  const STATUS_LABELS = ['Keep', 'Review', 'Cold'];

  const STATUS_RGB = [
    [62, 163, 123],  // keep — sage
    [224, 164, 59],  // review — ochre
    [93, 143, 178],  // cold — slate blue
  ];
  const MANUAL_RGB = [108, 208, 192];
  const SELECTED_RGB = [239, 91, 75];

  const PLACE_META = {
    player:   { label: 'Player',   priority: 100, color: '#f5f2ea', shape: 'arrow' },
    village:  { label: 'Village',  priority: 90,  color: '#d9a44b', shape: 'diamond' },
    proposal: { label: 'Proposal', priority: 80,  color: '#e0a43b', shape: 'dashed' },
    station:  { label: 'Station',  priority: 75,  color: '#79c2e6', shape: 'square' },
    spawn:    { label: 'Spawn',    priority: 70,  color: '#9ee0b8', shape: 'star' },
    bell:     { label: 'Bell',     priority: 60,  color: '#f0cf7b', shape: 'ring' },
    plot:     { label: 'Plot',     priority: 50,  color: '#d7a1e8', shape: 'cross' },
  };

  function proposalKind(v) {
    const p = String(v?.proposal || '').trim();
    if (p.startsWith('Post')) return 'post';
    if (p.startsWith('Bell')) return 'bell';
    if (p.startsWith('No site')) return 'none';
    return '';
  }

  const ACTION_META = {
    preview: { label: 'Preview plot',    confirm: false, needsBuilding: true,  enabled: (v, b) => Boolean(v.name && !v.active && b), desc: 'Place a preview marker for the selected building at the local village.' },
    another: { label: 'Another plot',    confirm: false, needsBuilding: false, enabled: (v) => Boolean(v.active && v.stage === -1), desc: 'Move the building preview to another candidate plot.' },
    confirm: { label: 'Confirm plot',    confirm: true,  needsBuilding: false, enabled: (v) => Boolean(v.active && v.stage === -1), desc: 'Commit the previewed building plot in the live village.' },
    cancel:  { label: 'Cancel',          confirm: true,  needsBuilding: false, enabled: (v) => Boolean(v.active), desc: 'Cancel the current building preview or active build.' },
    supply:  { label: 'Supply stage',    confirm: true,  needsBuilding: false, enabled: (v) => Boolean(v.active && v.stage >= 0 && v.stage <= 3), desc: 'Spend materials to advance the active building stage in the live game.' },
    deliver: { label: 'Deliver request', confirm: true,  needsBuilding: false, enabled: (v) => Boolean(v.name && v.request), desc: 'Deliver requested items for the local village in the live game.' },
    collect: { label: 'Collect',         confirm: true,  needsBuilding: false, enabled: (v) => Boolean(v.name), desc: 'Collect ready output from the local village in the live game.' },
    border:  { label: 'Show border',     confirm: false, needsBuilding: false, enabled: (v) => Boolean(v.name), desc: 'Toggle the village border display in the live game.' },
    found:   { label: 'Found post',      confirm: true,  needsBuilding: false, enabled: (v) => proposalKind(v) === 'post', desc: 'Found a village post from your active proposal in the live game.' },
    adopt:   { label: 'Adopt bell',      confirm: true,  needsBuilding: false, enabled: (v) => proposalKind(v) === 'bell', desc: 'Adopt an existing bell as a village in the live game.' },
    next:    { label: 'Next proposal',   confirm: false, needsBuilding: false, enabled: (v) => ['post', 'none'].includes(proposalKind(v)), desc: 'Advance to the next village proposal.' },
    later:   { label: 'Later',           confirm: true,  needsBuilding: false, enabled: (v) => Boolean(v.proposal), desc: 'Dismiss the active village proposal for now.' },
  };

  const JOB_OPS = {
    auto:    { label: 'Auto',    confirm: true,  desc: 'Let Horizon assign workers to this job automatically.' },
    disable: { label: 'Disable', confirm: true,  desc: 'Disable this job. Reassignment can reset unused offers. Name or trade with villagers first to protect them.' },
    less:    { label: 'Less −',  confirm: true,  desc: 'Lower the worker limit by one. Reassignment can reset unused offers. Name or trade with villagers first to protect them.' },
    more:    { label: 'More +',  confirm: true,  desc: 'Raise the worker limit for this job by one.' },
    locate:  { label: 'Locate',  confirm: false, desc: 'Highlight claimed workstations for this job in game.' },
    focus:   { label: 'Focus',   confirm: true,  desc: 'Cycle the focus resource for this job in the live village.' },
    route:   { label: 'Route',   confirm: true,  desc: 'Send this job’s output to the container you are standing on instead of your sack.' },
    unroute: { label: 'Unroute', confirm: true,  desc: 'Clear the route to use normal collection settings.' },
  };

  const BLOCK_ACTIONS = {
    decor:   { label: 'Decorative',    confirm: true, desc: 'Mark the workstation underfoot as decorative. Reassignment can reset unused offers. Name or trade with villagers first to protect them.' },
    unmark:  { label: 'Reset mark',    confirm: true, desc: 'Allow villagers to use this workstation again. Storage marks do not change.' },
    storage: { label: 'Shared store',  confirm: true, desc: 'Mark the container you are standing on as a shared village store.' },
    exclude: { label: 'Exclude store', confirm: true, desc: 'Exclude the container you are standing on from village storage.' },
  };

  const BIOME_RULES = [
    ['deep_ocean', [40, 58, 78]],
    ['frozen_ocean', [62, 82, 98]],
    ['ocean', [48, 70, 92]],
    ['river', [56, 86, 108]],
    ['beach', [120, 114, 92]],
    ['snow', [118, 126, 134]],
    ['ice', [106, 124, 138]],
    ['frozen', [110, 124, 134]],
    ['peaks', [108, 112, 116]],
    ['desert', [124, 110, 82]],
    ['badlands', [124, 86, 66]],
    ['savanna', [106, 102, 70]],
    ['jungle', [66, 98, 66]],
    ['bamboo', [74, 104, 68]],
    ['mangrove', [66, 82, 62]],
    ['swamp', [68, 80, 64]],
    ['taiga', [66, 88, 76]],
    ['dark_forest', [58, 78, 60]],
    ['cherry', [118, 92, 104]],
    ['birch', [86, 102, 72]],
    ['forest', [68, 94, 68]],
    ['meadow', [82, 108, 78]],
    ['plains', [86, 104, 72]],
    ['mushroom', [96, 82, 96]],
    ['nether_wastes', [102, 62, 58]],
    ['crimson', [108, 56, 64]],
    ['warped', [58, 94, 92]],
    ['soul_sand', [78, 68, 62]],
    ['basalt', [76, 76, 82]],
    ['end', [108, 106, 86]],
    ['dripstone', [90, 82, 74]],
    ['lush', [72, 100, 72]],
    ['deep_dark', [46, 56, 62]],
    ['stony', [92, 94, 96]],
    ['windswept', [82, 90, 84]],
    ['grove', [96, 108, 102]],
    ['pale', [96, 96, 94]],
  ];

  // State
  const app = {
    state: null,
    dimension: '',
    lastScanRevision: '',
    map: null,          // compiled chunk store
    view: { x: 0, z: 0, scale: 4 }, // chunk coords at center, px per chunk
    mode: 'pan',        // 'pan' | 'add' | 'remove'
    filters: {
      keep: true, review: true, cold: true, manual: true, selected: true,
      surface: true, biomes: true, places: true, labels: true,
    },
    hoveredIdx: -1,
    activeIdx: -1,
    undoStack: [],
    village: null,
    villageIndex: 0,
    site: null,
    placeFilterText: '',
    placeFilterKind: '',
    activeTab: 'inspect',
    villageSubtab: 'build',
    overviewSort: 'name',
    selectedSavedVillageKey: '',
    selectedJobId: '',
    selectedTradeId: '',
    tradeQty: 1,
    stateTimer: 0,
    villageTimer: 0,
    toastTimer: 0,
    dirtyRender: true,
    rafId: 0,
    drag: null,
    loadedScanSig: '',
  };

  // DOM helpers
  const $ = (id) => document.getElementById(id);
  const el = {
    worldName: $('world-name'),
    dimSelect: $('dimension-select'),
    scanStatus: $('scan-status'),
    btnRescan: $('btn-rescan'),
    liveStatus: $('live-status'),
    canvas: $('atlas-canvas'),
    zoomReadout: $('zoom-readout'),
    btnZoomOut: $('btn-zoom-out'),
    btnZoomIn: $('btn-zoom-in'),
    btnFit: $('btn-fit'),
    btnJumpPlayer: $('btn-jump-player'),
    btnJumpVillage: $('btn-jump-village'),
    hudBlock: $('hud-block'),
    hudChunk: $('hud-chunk'),
    hudSummary: $('hud-summary'),
    overlay: $('map-overlay'),
    overlayTitle: $('overlay-title'),
    overlayText: $('overlay-text'),
    overlayProgress: $('overlay-progress'),
    overlayRetry: $('overlay-retry'),
    inspectEmpty: $('inspect-empty'),
    inspectDetail: $('inspect-detail'),
    insCoords: $('ins-coords'),
    insBadge: $('ins-badge'),
    insBlocks: $('ins-blocks'),
    insBiome: $('ins-biome'),
    insInhabited: $('ins-inhabited'),
    insBytes: $('ins-bytes'),
    insNearest: $('ins-nearest'),
    btnInsSelect: $('btn-ins-select'),
    btnInsProtect: $('btn-ins-protect'),
    insLockNote: $('ins-lock-note'),
    insReasons: $('ins-reasons'),
    sumTotal: $('sum-total'),
    sumKeep: $('sum-keep'),
    sumReview: $('sum-review'),
    sumCold: $('sum-cold'),
    sumManual: $('sum-manual'),
    sumRevision: $('sum-revision'),
    planCount: $('plan-count'),
    planColdCount: $('plan-cold-count'),
    planReviewCount: $('plan-review-count'),
    planBytes: $('plan-bytes'),
    planManualCount: $('plan-manual-count'),
    btnSelectCold: $('btn-select-cold'),
    btnUndo: $('btn-undo'),
    btnClear: $('btn-clear'),
    btnExportPlan: $('btn-export-plan'),
    inputImportPlan: $('input-import-plan'),
    planFileMsg: $('plan-file-msg'),
    btnOpenCopyDialog: $('btn-open-copy-dialog'),
    copyStatusBox: $('copy-status-box'),
    placeSearch: $('place-search'),
    placeKindFilters: $('place-kind-filters'),
    placesList: $('places-list'),
    placesEmpty: $('places-empty'),
    villagePollBadge: $('village-poll-badge'),
    villageError: $('village-error'),
    overviewSort: $('overview-sort'),
    ovCount: $('ov-count'),
    ovPop: $('ov-pop'),
    ovProd: $('ov-prod'),
    ovShort: $('ov-short'),
    overviewScroll: document.querySelector('.overview-scroll'),
    overviewTbody: $('overview-tbody'),
    overviewEmpty: $('overview-empty'),
    savedVillageDetail: $('saved-village-detail'),
    svName: $('sv-name'),
    svMeta: $('sv-meta'),
    svStaleNote: $('sv-stale-note'),
    svLevel: $('sv-level'),
    svPop: $('sv-pop'),
    svDays: $('sv-days'),
    svSpecialty: $('sv-specialty'),
    svProd: $('sv-prod'),
    svBuild: $('sv-build'),
    svRequest: $('sv-request'),
    svShortagesWrap: $('sv-shortages-wrap'),
    svShortages: $('sv-shortages'),
    svJobsWrap: $('sv-jobs-wrap'),
    svJobs: $('sv-jobs'),
    vName: $('v-name'),
    vLevel: $('v-level'),
    vRefreshBadge: $('v-refresh-badge'),
    vPop: $('v-pop'),
    vProd: $('v-prod'),
    vDays: $('v-days'),
    vRadius: $('v-radius'),
    vShortagesWrap: $('v-shortages-wrap'),
    vShortages: $('v-shortages'),
    vSpecialty: $('v-specialty'),
    vSpecialtyControls: $('v-specialty-controls'),
    specialtySelect: $('specialty-select'),
    btnSetSpecialty: $('btn-set-specialty'),
    vSpecialtyEffect: $('v-specialty-effect'),
    vtabJobsCount: $('vtab-jobs-count'),
    vtabTradesCount: $('vtab-trades-count'),
    vRequest: $('v-request'),
    vActive: $('v-active'),
    vStage: $('v-stage'),
    vProposal: $('v-proposal'),
    vPlot: $('v-plot'),
    vBonusesWrap: $('v-bonuses-wrap'),
    vBonuses: $('v-bonuses'),
    buildingSelect: $('building-select'),
    bMinLevel: $('b-min-level'),
    bSupply: $('b-supply'),
    bEffect: $('b-effect'),
    jobsScroll: document.querySelector('.jobs-scroll'),
    jobsTbody: $('jobs-tbody'),
    jobsEmpty: $('jobs-empty'),
    jobDetail: $('job-detail'),
    jdLabel: $('jd-label'),
    jdWorkers: $('jd-workers'),
    jdDaily: $('jd-daily'),
    jdNext: $('jd-next'),
    jdFocus: $('jd-focus'),
    jdRoute: $('jd-route'),
    jdGoodsWrap: $('jd-goods-wrap'),
    jdGoods: $('jd-goods'),
    tradesScroll: document.querySelector('.trades-scroll'),
    tradesTbody: $('trades-tbody'),
    tradesEmpty: $('trades-empty'),
    tradeDetail: $('trade-detail'),
    tdTitle: $('td-title'),
    tdType: $('td-type'),
    tdAvailable: $('td-available'),
    tdCostTotal: $('td-cost-total'),
    tdGetTotal: $('td-get-total'),
    tdShortage: $('td-shortage'),
    btnExecuteTrade: $('btn-execute-trade'),
    actionReply: $('action-reply'),
    plotMode: $('plot-mode'),
    plotHint: $('plot-hint'),
    copyDialog: $('copy-dialog'),
    dlgWorld: $('dlg-world'),
    dlgDim: $('dlg-dim'),
    dlgRev: $('dlg-rev'),
    dlgCount: $('dlg-count'),
    dlgBytes: $('dlg-bytes'),
    dlgWorldClosed: $('dlg-world-closed'),
    dlgCopyConfirm: $('dlg-copy-confirm'),
    actionDialog: $('action-dialog'),
    actionDialogTitle: $('action-dialog-title'),
    actionDialogDesc: $('action-dialog-desc'),
    actionDialogRace: $('action-dialog-race'),
    toast: $('toast'),
  };

  const ctx = el.canvas.getContext('2d', { alpha: false });
  let canvasW = 0;
  let canvasH = 0;
  let dpr = 1;

  // Utilities
  function chunkKey(x, z) {
    return (x + KEY_BIAS) * KEY_STRIDE + (z + KEY_BIAS);
  }

  function tileCoord(c) {
    return Math.floor(c / TILE_SIZE);
  }

  function formatBytes(n) {
    if (!Number.isFinite(n) || n <= 0) return '0 B';
    const units = ['B', 'KiB', 'MiB', 'GiB', 'TiB'];
    const i = Math.min(units.length - 1, Math.floor(Math.log(n) / Math.log(1024)));
    const val = n / (1024 ** i);
    return `${i === 0 ? Math.round(val) : val.toFixed(val < 10 ? 2 : 1)} ${units[i]}`;
  }

  function formatInt(n) {
    return Math.round(n).toLocaleString();
  }

  function isFiniteNum(v) {
    return typeof v === 'number' && Number.isFinite(v);
  }

  function fmtOptNum(v, decimals = 0) {
    if (!isFiniteNum(v)) return '—';
    return decimals > 0 ? v.toFixed(decimals).replace(/\.0$/, '') : formatInt(v);
  }

  function fmtLimit(limit) {
    if (!isFiniteNum(limit)) return '—';
    if (limit === -1) return '∞';
    return String(limit);
  }

  function fmtWorkers(count, limit) {
    if (!isFiniteNum(count)) return '—';
    return `${count}/${fmtLimit(limit)}`;
  }

  function fmtProgress(active, stage) {
    if (!active) return 'Idle';
    if (stage === -1) return `${active} (Prev)`;
    if (isFiniteNum(stage) && stage >= 0) return `${active} ${stage}/4`;
    return String(active);
  }

  function villagePlaceKey(p) {
    return `${p.name || 'village'}@${Math.round(p.x)},${Math.round(p.z)}`;
  }

  function hasExtendedVillageStats(p) {
    return isFiniteNum(p.level) || isFiniteNum(p.villagers) || isFiniteNum(p.workers)
      || isFiniteNum(p.production) || Array.isArray(p.shortages) || Array.isArray(p.jobs)
      || (typeof p.specialty === 'string' && p.specialty.length > 0);
  }

  function renderChipList(container, items, chipClass) {
    container.replaceChildren();
    if (!Array.isArray(items) || items.length === 0) return false;
    for (const item of items) {
      if (item === null || item === undefined || item === '') continue;
      container.appendChild(makeElem('li', `chip-badge ${chipClass}`, String(item)));
    }
    return container.childElementCount > 0;
  }

  function formatTicks(ticks) {
    if (!ticks || ticks <= 0) return '0 ticks';
    const seconds = ticks / 20;
    if (seconds < 60) return `${seconds.toFixed(1)}s (${formatInt(ticks)} t)`;
    const minutes = seconds / 60;
    if (minutes < 60) return `${minutes.toFixed(1)} min`;
    const hours = minutes / 60;
    return `${hours.toFixed(1)} h`;
  }

  function cleanBiomeName(id) {
    return String(id || 'unknown').replace(/^minecraft:/, '');
  }

  function hashString(str) {
    let h = 2166136261;
    for (let i = 0; i < str.length; i++) {
      h ^= str.charCodeAt(i);
      h = Math.imul(h, 16777619);
    }
    return h >>> 0;
  }

  function biomeColor(name) {
    const clean = cleanBiomeName(name).toLowerCase();
    for (let i = 0; i < BIOME_RULES.length; i++) {
      if (clean.includes(BIOME_RULES[i][0])) {
        const base = BIOME_RULES[i][1];
        const j = ((hashString(clean) % 13) - 6);
        return [
          Math.max(24, Math.min(180, base[0] + j)),
          Math.max(24, Math.min(180, base[1] + j)),
          Math.max(24, Math.min(180, base[2] + j)),
        ];
      }
    }
    const h = hashString(clean);
    return [62 + (h % 42), 68 + ((h >> 8) % 38), 72 + ((h >> 16) % 38)];
  }

  function showToast(msg) {
    el.toast.textContent = msg;
    el.toast.hidden = false;
    clearTimeout(app.toastTimer);
    app.toastTimer = setTimeout(() => { el.toast.hidden = true; }, 2800);
  }

  function setStatusBox(node, text, tone) {
    node.textContent = text;
    node.className = 'status-box' + (tone ? ` is-${tone}` : '');
    node.hidden = false;
  }

  function setFeedback(node, text, isError) {
    node.textContent = text;
    node.className = 'feedback' + (isError ? ' feedback-error' : '');
    node.hidden = false;
  }

  function makeElem(tag, className, text) {
    const node = document.createElement(tag);
    if (className) node.className = className;
    if (text !== undefined) node.textContent = text;
    return node;
  }

  // API
  async function apiGet(url) {
    const res = await fetch(url, { headers: { Accept: 'application/json' } });
    const data = await res.json().catch(() => ({}));
    if (!res.ok) throw new Error(data.error || `HTTP ${res.status}`);
    return data;
  }

  async function apiPost(url, body) {
    const res = await fetch(url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'X-Atlas': '1',
        Accept: 'application/json',
      },
      body: JSON.stringify(body),
    });
    const data = await res.json().catch(() => ({}));
    if (!res.ok) throw new Error(data.error || `HTTP ${res.status}`);
    return data;
  }

  // Chunk store compilation with 128x128 tile cache
  function compileMap(data, dimension) {
    const rawChunks = Array.isArray(data.chunks) ? data.chunks : [];
    const n = rawChunks.length;
    const cx = new Int32Array(n);
    const cz = new Int32Array(n);
    const status = new Uint8Array(n);
    const ticks = new Float64Array(n);
    const bytes = new Float64Array(n);
    const biomeId = new Uint16Array(n);
    const manual = new Uint8Array(n);
    const selected = new Uint8Array(n);
    const reasons = new Array(n);

    const biomes = [];
    const biomeMap = new Map();
    const biomeRgb = [];
    const keyToIndex = new Map();
    const tileBuckets = new Map();

    let minX = Infinity, maxX = -Infinity, minZ = Infinity, maxZ = -Infinity;
    const counts = [0, 0, 0];

    for (let i = 0; i < n; i++) {
      const c = rawChunks[i];
      const x = c[0] | 0;
      const z = c[1] | 0;
      const stName = c[2];
      const st = stName === 'review' ? STATUS_REVIEW : stName === 'cold' ? STATUS_COLD : STATUS_KEEP;
      cx[i] = x;
      cz[i] = z;
      status[i] = st;
      ticks[i] = Number(c[3]) || 0;
      bytes[i] = Number(c[4]) || 0;
      counts[st]++;

      const bName = cleanBiomeName(c[5]);
      let bIdx = biomeMap.get(bName);
      if (bIdx === undefined) {
        bIdx = biomes.length;
        biomeMap.set(bName, bIdx);
        biomes.push(bName);
        const rgb = biomeColor(bName);
        biomeRgb.push(rgb[0], rgb[1], rgb[2]);
      }
      biomeId[i] = bIdx;
      reasons[i] = Array.isArray(c[6]) ? c[6] : [];

      keyToIndex.set(chunkKey(x, z), i);
      if (x < minX) minX = x;
      if (x > maxX) maxX = x;
      if (z < minZ) minZ = z;
      if (z > maxZ) maxZ = z;

      const tx = tileCoord(x);
      const tz = tileCoord(z);
      const tk = chunkKey(tx, tz);
      let bucket = tileBuckets.get(tk);
      if (!bucket) {
        bucket = { tx, tz, list: [] };
        tileBuckets.set(tk, bucket);
      }
      bucket.list.push(i);
    }

    const tiles = new Map();
    for (const [tk, bucket] of tileBuckets) {
      const off = document.createElement('canvas');
      off.width = TILE_SIZE;
      off.height = TILE_SIZE;
      tiles.set(tk, {
        tx: bucket.tx,
        tz: bucket.tz,
        indices: Int32Array.from(bucket.list),
        canvas: off,
        ctx: off.getContext('2d'),
        dirty: true,
      });
    }

    return {
      dimension,
      revision: String(data.revision || ''),
      count: n,
      cx, cz, status, ticks, bytes, biomeId, manual, selected, reasons,
      biomes,
      biomeRgb: Uint8Array.from(biomeRgb),
      keyToIndex,
      surfaces: new Map(),
      tiles,
      bounds: n > 0 ? { minX, maxX, minZ, maxZ } : { minX: -16, maxX: 16, minZ: -16, maxZ: 16 },
      counts,
      places: Array.isArray(data.places) ? data.places : [],
    };
  }

  function rebuildTile(map, tile) {
    const tctx = tile.ctx;
    const img = tctx.createImageData(TILE_SIZE, TILE_SIZE);
    const px = img.data;
    const baseX = tile.tx * TILE_SIZE;
    const baseZ = tile.tz * TILE_SIZE;
    const f = app.filters;
    const useBiomes = f.biomes;
    const idxs = tile.indices;

    // Background transparent-ish void matched to canvas bg (#0f141a)
    for (let p = 0; p < px.length; p += 4) {
      px[p] = 15;
      px[p + 1] = 20;
      px[p + 2] = 26;
      px[p + 3] = 255;
    }

    for (let k = 0; k < idxs.length; k++) {
      const i = idxs[k];
      const st = map.status[i];
      const isMan = map.manual[i] === 1;
      const isSel = map.selected[i] === 1;

      const visible =
        (isSel && f.selected) ||
        (isMan && f.manual) ||
        (st === STATUS_KEEP && f.keep && !isMan) ||
        (st === STATUS_REVIEW && f.review && !isMan) ||
        (st === STATUS_COLD && f.cold && !isMan);

      const lx = map.cx[i] - baseX;
      const lz = map.cz[i] - baseZ;
      const off = (lz * TILE_SIZE + lx) * 4;

      if (!visible) {
        px[off] = 24;
        px[off + 1] = 31;
        px[off + 2] = 39;
        px[off + 3] = 255;
        continue;
      }

      let r = 56, g = 64, b = 74;
      if (useBiomes) {
        const bi = map.biomeId[i] * 3;
        r = map.biomeRgb[bi];
        g = map.biomeRgb[bi + 1];
        b = map.biomeRgb[bi + 2];
      }

      const sr = STATUS_RGB[st];
      const statusAlpha = st === STATUS_COLD ? 0.34 : st === STATUS_REVIEW ? 0.42 : 0.30;
      r = r * (1 - statusAlpha) + sr[0] * statusAlpha;
      g = g * (1 - statusAlpha) + sr[1] * statusAlpha;
      b = b * (1 - statusAlpha) + sr[2] * statusAlpha;

      if (isMan && f.manual) {
        r = r * 0.68 + MANUAL_RGB[0] * 0.32;
        g = g * 0.68 + MANUAL_RGB[1] * 0.32;
        b = b * 0.68 + MANUAL_RGB[2] * 0.32;
      }

      if (isSel && f.selected) {
        r = r * 0.58 + SELECTED_RGB[0] * 0.42;
        g = g * 0.58 + SELECTED_RGB[1] * 0.42;
        b = b * 0.58 + SELECTED_RGB[2] * 0.42;
      }

      px[off] = r;
      px[off + 1] = g;
      px[off + 2] = b;
      px[off + 3] = 255;
    }

    tctx.putImageData(img, 0, 0);
    tile.dirty = false;
  }

  function markTileDirtyForChunk(map, idx) {
    const tk = chunkKey(tileCoord(map.cx[idx]), tileCoord(map.cz[idx]));
    const tile = map.tiles.get(tk);
    if (tile) tile.dirty = true;
  }

  function markAllTilesDirty() {
    if (!app.map) return;
    for (const tile of app.map.tiles.values()) tile.dirty = true;
    scheduleRender();
  }

  // Coordinate conversions
  function chunkToScreen(cx, cz) {
    return {
      x: canvasW * 0.5 + (cx - app.view.x) * app.view.scale,
      y: canvasH * 0.5 + (cz - app.view.z) * app.view.scale,
    };
  }

  function screenToChunkFloat(sx, sy) {
    return {
      x: app.view.x + (sx - canvasW * 0.5) / app.view.scale,
      z: app.view.z + (sy - canvasH * 0.5) / app.view.scale,
    };
  }

  function screenToChunk(sx, sy) {
    const p = screenToChunkFloat(sx, sy);
    return { x: Math.floor(p.x), z: Math.floor(p.z) };
  }

  // Selection & Protection helpers
  function isProtected(map, idx) {
    return map.status[idx] === STATUS_KEEP || map.manual[idx] === 1;
  }

  function applySelectionChanges(changes) {
    if (!app.map || changes.length === 0) return;
    for (let i = 0; i < changes.length; i++) {
      const ch = changes[i];
      if (ch.kind === 'sel') app.map.selected[ch.idx] = ch.next;
      else if (ch.kind === 'man') app.map.manual[ch.idx] = ch.next;
      markTileDirtyForChunk(app.map, ch.idx);
    }
    app.undoStack.push(changes);
    if (app.undoStack.length > 60) app.undoStack.shift();
    updateSelectionStats();
    updateInspector();
    scheduleRender();
  }

  function undoLastSelection() {
    if (!app.map || app.undoStack.length === 0) return;
    const changes = app.undoStack.pop();
    for (let i = changes.length - 1; i >= 0; i--) {
      const ch = changes[i];
      if (ch.kind === 'sel') app.map.selected[ch.idx] = ch.prev;
      else if (ch.kind === 'man') app.map.manual[ch.idx] = ch.prev;
      markTileDirtyForChunk(app.map, ch.idx);
    }
    updateSelectionStats();
    updateInspector();
    scheduleRender();
    showToast('Undid last change');
  }

  function selectSuggestedCold() {
    const map = app.map;
    if (!map) return;
    const changes = [];
    for (let i = 0; i < map.count; i++) {
      if (map.status[i] === STATUS_COLD && map.manual[i] === 0 && map.selected[i] === 0) {
        changes.push({ kind: 'sel', idx: i, prev: 0, next: 1 });
      }
    }
    if (changes.length === 0) {
      showToast('All unprotected cold chunks are already selected');
      return;
    }
    applySelectionChanges(changes);
    showToast(`Selected ${formatInt(changes.length)} suggested cold chunks`);
  }

  function clearSelection() {
    const map = app.map;
    if (!map) return;
    const changes = [];
    for (let i = 0; i < map.count; i++) {
      if (map.selected[i] === 1) {
        changes.push({ kind: 'sel', idx: i, prev: 1, next: 0 });
      }
    }
    if (changes.length === 0) return;
    applySelectionChanges(changes);
    showToast(`Cleared ${formatInt(changes.length)} chunks`);
  }

  function toggleManualProtect(idx) {
    const map = app.map;
    if (!map || idx < 0) return;
    const prev = map.manual[idx];
    const next = prev === 1 ? 0 : 1;
    const changes = [{ kind: 'man', idx, prev, next }];
    if (next === 1 && map.selected[idx] === 1) {
      changes.push({ kind: 'sel', idx, prev: 1, next: 0 });
    }
    applySelectionChanges(changes);
    showToast(next === 1 ? 'Added manual protection' : 'Removed manual protection');
  }

  function toggleChunkSelect(idx) {
    const map = app.map;
    if (!map || idx < 0) return;
    if (isProtected(map, idx)) {
      showToast('Protected chunks cannot be selected for reset');
      return;
    }
    const prev = map.selected[idx];
    applySelectionChanges([{ kind: 'sel', idx, prev, next: prev === 1 ? 0 : 1 }]);
  }

  function applyBoxSelection(c1, c2, addMode) {
    const map = app.map;
    if (!map) return;
    const minX = Math.min(c1.x, c2.x);
    const maxX = Math.max(c1.x, c2.x);
    const minZ = Math.min(c1.z, c2.z);
    const maxZ = Math.max(c1.z, c2.z);

    const tx0 = tileCoord(minX);
    const tx1 = tileCoord(maxX);
    const tz0 = tileCoord(minZ);
    const tz1 = tileCoord(maxZ);

    const changes = [];
    let skippedProtected = 0;

    for (let tx = tx0; tx <= tx1; tx++) {
      for (let tz = tz0; tz <= tz1; tz++) {
        const tile = map.tiles.get(chunkKey(tx, tz));
        if (!tile) continue;
        const idxs = tile.indices;
        for (let k = 0; k < idxs.length; k++) {
          const i = idxs[k];
          const x = map.cx[i];
          const z = map.cz[i];
          if (x < minX || x > maxX || z < minZ || z > maxZ) continue;
          if (addMode) {
            if (isProtected(map, i)) {
              skippedProtected++;
              continue;
            }
            if (map.selected[i] === 0) {
              changes.push({ kind: 'sel', idx: i, prev: 0, next: 1 });
            }
          } else if (map.selected[i] === 1) {
            changes.push({ kind: 'sel', idx: i, prev: 1, next: 0 });
          }
        }
      }
    }

    if (changes.length > 0) {
      applySelectionChanges(changes);
      const verb = addMode ? 'Added' : 'Removed';
      const note = skippedProtected > 0 ? ` (${formatInt(skippedProtected)} protected skipped)` : '';
      showToast(`${verb} ${formatInt(changes.length)} chunks${note}`);
    } else if (addMode && skippedProtected > 0) {
      showToast(`Skipped ${formatInt(skippedProtected)} protected chunks`);
    }
  }

  function getSelectionSummary() {
    const map = app.map;
    let total = 0, cold = 0, review = 0, bytes = 0, manual = 0;
    if (map) {
      for (let i = 0; i < map.count; i++) {
        if (map.manual[i] === 1) manual++;
        if (map.selected[i] === 1 && !isProtected(map, i)) {
          total++;
          bytes += map.bytes[i];
          if (map.status[i] === STATUS_COLD) cold++;
          else if (map.status[i] === STATUS_REVIEW) review++;
        }
      }
    }
    return { total, cold, review, bytes, manual };
  }

  function updateSelectionStats() {
    const s = getSelectionSummary();
    el.planCount.textContent = formatInt(s.total);
    el.planColdCount.textContent = formatInt(s.cold);
    el.planReviewCount.textContent = formatInt(s.review);
    el.planBytes.textContent = formatBytes(s.bytes);
    el.planManualCount.textContent = formatInt(s.manual);
    el.sumManual.textContent = formatInt(s.manual);
    el.btnUndo.disabled = app.undoStack.length === 0;
    el.btnClear.disabled = s.total === 0;
    const copyBusy = app.state?.copy?.state === 'copying';
    el.btnOpenCopyDialog.disabled = s.total === 0 || !app.map || copyBusy || Boolean(app.state?.live) || app.state?.scan?.state !== 'ready';
  }

  // Rendering
  function scheduleRender() {
    app.dirtyRender = true;
    if (!app.rafId) {
      app.rafId = requestAnimationFrame(() => {
        app.rafId = 0;
        if (app.dirtyRender) render();
      });
    }
  }

  function render() {
    app.dirtyRender = false;
    if (!ctx || canvasW === 0 || canvasH === 0) return;

    ctx.fillStyle = '#0f141a';
    ctx.fillRect(0, 0, canvasW, canvasH);

    const map = app.map;
    if (!map) return;

    const scale = app.view.scale;
    const topLeft = screenToChunkFloat(0, 0);
    const botRight = screenToChunkFloat(canvasW, canvasH);

    const tx0 = tileCoord(Math.floor(topLeft.x));
    const tx1 = tileCoord(Math.floor(botRight.x));
    const tz0 = tileCoord(Math.floor(topLeft.z));
    const tz1 = tileCoord(Math.floor(botRight.z));

    ctx.imageSmoothingEnabled = false;
    const visibleTiles = [];

    for (let tx = tx0; tx <= tx1; tx++) {
      for (let tz = tz0; tz <= tz1; tz++) {
        const tile = map.tiles.get(chunkKey(tx, tz));
        if (!tile) continue;
        if (tile.dirty) rebuildTile(map, tile);
        const sx = canvasW * 0.5 + (tx * TILE_SIZE - app.view.x) * scale;
        const sy = canvasH * 0.5 + (tz * TILE_SIZE - app.view.z) * scale;
        const size = TILE_SIZE * scale;
        ctx.drawImage(tile.canvas, Math.round(sx), Math.round(sy), Math.ceil(size), Math.ceil(size));
        visibleTiles.push(tile);
      }
    }

    const f = app.filters;
    if (f.surface && scale >= 24 && f.keep && f.review && f.cold && f.manual && app.activeTab !== 'plan') {
      drawSurface(map, topLeft, botRight, scale);
    }

    // Subtle chunk grid & accessible patterns when zoomed in
    if (scale >= 5) {
      drawDetailOverlays(map, visibleTiles, topLeft, botRight, scale);
    }

    // Origin crosshair
    const origin = chunkToScreen(0, 0);
    if (origin.x >= -20 && origin.x <= canvasW + 20) {
      ctx.strokeStyle = 'rgba(236, 231, 220, 0.14)';
      ctx.lineWidth = 1;
      ctx.beginPath();
      ctx.moveTo(Math.round(origin.x) + 0.5, 0);
      ctx.lineTo(Math.round(origin.x) + 0.5, canvasH);
      ctx.stroke();
    }
    if (origin.y >= -20 && origin.y <= canvasH + 20) {
      ctx.strokeStyle = 'rgba(236, 231, 220, 0.14)';
      ctx.lineWidth = 1;
      ctx.beginPath();
      ctx.moveTo(0, Math.round(origin.y) + 0.5);
      ctx.lineTo(canvasW, Math.round(origin.y) + 0.5);
      ctx.stroke();
    }

    // Highlight hovered and active chunk
    if (app.activeIdx >= 0 && app.activeIdx < map.count) {
      drawChunkOutline(map.cx[app.activeIdx], map.cz[app.activeIdx], scale, '#ece7dc', 2);
    }
    if (app.hoveredIdx >= 0 && app.hoveredIdx < map.count && app.hoveredIdx !== app.activeIdx) {
      drawChunkOutline(map.cx[app.hoveredIdx], map.cz[app.hoveredIdx], scale, 'rgba(217, 164, 75, 0.9)', 1.5);
    }

    // Places and live player
    if (app.filters.places) {
      drawPlaces(map, scale);
    }

    // Rubber-band box selection
    if (app.drag && app.drag.kind === 'box') {
      const x = Math.min(app.drag.startX, app.drag.curX);
      const y = Math.min(app.drag.startY, app.drag.curY);
      const w = Math.abs(app.drag.curX - app.drag.startX);
      const h = Math.abs(app.drag.curY - app.drag.startY);
      ctx.fillStyle = app.drag.addMode ? 'rgba(239, 91, 75, 0.22)' : 'rgba(93, 143, 178, 0.22)';
      ctx.strokeStyle = app.drag.addMode ? '#ef5b4b' : '#79c2e6';
      ctx.lineWidth = 1.5;
      ctx.fillRect(x, y, w, h);
      ctx.strokeRect(x, y, w, h);
    }

    el.zoomReadout.textContent = `${Math.round(scale * 100 / 32)}%`;
  }

  // Each image holds 16 × 16 chunks. Fetch only visible, detailed tiles.
  function drawSurface(map, start, end, scale) {
    const cache = map.surfaces;
    ctx.save();
    ctx.globalAlpha = 0.9;
    for (let z = Math.floor(start.z / 16); z <= Math.floor(end.z / 16); z++) {
      for (let x = Math.floor(start.x / 16); x <= Math.floor(end.x / 16); x++) {
        const key = chunkKey(x, z);
        let image = cache.get(key);
        if (!image) {
          if (cache.size >= 96) cache.delete(cache.keys().next().value);
          image = new Image();
          cache.set(key, image);
          image.onload = scheduleRender;
          image.src = '/api/surface?' + new URLSearchParams({ dimension: map.dimension, x, z });
        }
        if (!image.naturalWidth) continue;
        const pt = chunkToScreen(x * 16, z * 16);
        ctx.drawImage(image, Math.round(pt.x), Math.round(pt.y), Math.ceil(scale * 16), Math.ceil(scale * 16));
      }
    }
    ctx.restore();
  }

  function drawDetailOverlays(map, visibleTiles, topLeft, botRight, scale) {
    const minX = Math.floor(topLeft.x) - 1;
    const maxX = Math.ceil(botRight.x) + 1;
    const minZ = Math.floor(topLeft.z) - 1;
    const maxZ = Math.ceil(botRight.z) + 1;

    if (scale >= 8) {
      ctx.strokeStyle = 'rgba(15, 20, 26, 0.35)';
      ctx.lineWidth = 1;
      ctx.beginPath();
      for (let x = minX; x <= maxX; x++) {
        const sx = Math.round(canvasW * 0.5 + (x - app.view.x) * scale) + 0.5;
        ctx.moveTo(sx, 0);
        ctx.lineTo(sx, canvasH);
      }
      for (let z = minZ; z <= maxZ; z++) {
        const sy = Math.round(canvasH * 0.5 + (z - app.view.z) * scale) + 0.5;
        ctx.moveTo(0, sy);
        ctx.lineTo(canvasW, sy);
      }
      ctx.stroke();
    }

    const showReview = app.filters.review;
    const showManual = app.filters.manual;
    const showSel = app.filters.selected;
    const drawHatch = scale >= 10;

    ctx.lineWidth = 1;
    for (let t = 0; t < visibleTiles.length; t++) {
      const idxs = visibleTiles[t].indices;
      for (let k = 0; k < idxs.length; k++) {
        const i = idxs[k];
        const x = map.cx[i];
        const z = map.cz[i];
        if (x < minX || x > maxX || z < minZ || z > maxZ) continue;
        const sx = canvasW * 0.5 + (x - app.view.x) * scale;
        const sy = canvasH * 0.5 + (z - app.view.z) * scale;

        if (drawHatch && showReview && map.status[i] === STATUS_REVIEW && map.selected[i] === 0 && map.manual[i] === 0) {
          ctx.strokeStyle = 'rgba(24, 18, 8, 0.36)';
          ctx.beginPath();
          ctx.moveTo(sx, sy + scale);
          ctx.lineTo(sx + scale, sy);
          ctx.stroke();
        }
        if (showManual && map.manual[i] === 1) {
          ctx.strokeStyle = '#6cd0c0';
          ctx.lineWidth = Math.max(1.2, Math.min(2.2, scale * 0.14));
          ctx.strokeRect(sx + 1, sy + 1, Math.max(1, scale - 2), Math.max(1, scale - 2));
        }
        if (showSel && map.selected[i] === 1) {
          ctx.strokeStyle = 'rgba(239, 91, 75, 0.55)';
          ctx.lineWidth = 1;
          ctx.strokeRect(sx + 0.5, sy + 0.5, Math.max(1, scale - 1), Math.max(1, scale - 1));
          if (drawHatch) {
            ctx.strokeStyle = 'rgba(239, 91, 75, 0.24)';
            ctx.beginPath();
            ctx.moveTo(sx + 1, sy + 1);
            ctx.lineTo(sx + scale - 1, sy + scale - 1);
            ctx.stroke();
          }
        }
      }
    }
  }

  function drawChunkOutline(x, z, scale, color, width) {
    const sx = canvasW * 0.5 + (x - app.view.x) * scale;
    const sy = canvasH * 0.5 + (z - app.view.z) * scale;
    ctx.strokeStyle = color;
    ctx.lineWidth = width;
    const s = Math.max(4, scale);
    ctx.strokeRect(sx - (s - scale) * 0.5, sy - (s - scale) * 0.5, s, s);
  }

  function getRenderPlaces(map) {
    const live = app.state?.live;
    const hasLiveHere = Boolean(live && live.dimension === app.dimension);
    const livePlot = hasLiveHere ? app.village?.plot : null;
    const list = map.places.filter((p) => !(hasLiveHere && p.kind === 'player') && !(livePlot && p.kind === 'plot'));
    if (hasLiveHere) {
      list.push({ kind: 'player', name: live.paused ? 'Player (paused)' : 'Player', x: live.x, y: live.y, z: live.z });
    }
    if (choosingPlot() && app.site && !livePlot) {
      list.push({ kind: 'plot', name: 'Selected site', ...app.site });
    }
    if (livePlot) {
      list.push({
        kind: 'plot',
        name: app.village.stage === -1 ? 'Live preview plot' : 'Live active plot',
        x: livePlot.x, y: livePlot.y, z: livePlot.z,
      });
    }
    list.sort((a, b) => (PLACE_META[b.kind]?.priority || 0) - (PLACE_META[a.kind]?.priority || 0));
    return list;
  }

  function drawPlaces(map, scale) {
    const places = getRenderPlaces(map);
    const labelBoxes = [];
    ctx.font = '600 11px ui-sans-serif, system-ui, -apple-system, sans-serif';
    ctx.textBaseline = 'middle';

    for (let i = 0; i < places.length; i++) {
      const p = places[i];
      const meta = PLACE_META[p.kind] || { label: p.kind, priority: 10, color: '#ccc', shape: 'ring' };
      const pt = chunkToScreen(p.x / CHUNK_BLOCKS, p.z / CHUNK_BLOCKS);
      if (p.radius && p.radius > 0 && (p.kind === 'village' || p.kind === 'proposal')) {
        const radPx = (p.radius / CHUNK_BLOCKS) * scale;
        if (radPx >= 6) {
          ctx.save();
          ctx.strokeStyle = p.kind === 'proposal' ? 'rgba(224, 164, 59, 0.7)' : 'rgba(217, 164, 75, 0.55)';
          ctx.lineWidth = 1.4;
          if (p.kind === 'proposal') ctx.setLineDash([5, 4]);
          ctx.beginPath();
          ctx.arc(pt.x, pt.y, radPx, 0, Math.PI * 2);
          ctx.stroke();
          ctx.restore();
        }
      }

      if (pt.x < -80 || pt.x > canvasW + 80 || pt.y < -80 || pt.y > canvasH + 80) continue;
      if (p.kind === 'plot' && scale >= 24) {
        const edge = scale / CHUNK_BLOCKS;
        ctx.fillStyle = 'rgba(230, 163, 243, 0.32)';
        ctx.strokeStyle = meta.color;
        ctx.lineWidth = 2;
        ctx.fillRect(pt.x - edge * 2, pt.y - edge * 2, edge * 5, edge * 5);
        ctx.strokeRect(pt.x - edge * 2, pt.y - edge * 2, edge * 5, edge * 5);
      } else {
        drawPlaceMarker(pt.x, pt.y, meta);
      }

      if (!app.filters.labels || !p.name) continue;
      // Sparse labels: show fewer low-priority labels when zoomed far out
      if (scale < 1.2 && meta.priority < 80) continue;
      if (scale < 3 && meta.priority < 60) continue;

      const text = p.name;
      const w = ctx.measureText(text).width + 10;
      const h = 18;
      const lx = pt.x + 9;
      const ly = pt.y - h * 0.5;
      if (lx + w > canvasW - 6 || ly < 6 || ly + h > canvasH - 6) continue;

      let collides = false;
      for (let b = 0; b < labelBoxes.length; b++) {
        const bx = labelBoxes[b];
        if (lx < bx.x + bx.w && lx + w > bx.x && ly < bx.y + bx.h && ly + h > bx.y) {
          collides = true;
          break;
        }
      }
      if (collides) continue;
      labelBoxes.push({ x: lx, y: ly, w, h });

      ctx.fillStyle = 'rgba(15, 20, 26, 0.84)';
      ctx.fillRect(lx, ly, w, h);
      ctx.strokeStyle = 'rgba(236, 231, 220, 0.18)';
      ctx.lineWidth = 1;
      ctx.strokeRect(lx + 0.5, ly + 0.5, w - 1, h - 1);
      ctx.fillStyle = '#ece7dc';
      ctx.fillText(text, lx + 5, pt.y);
    }
  }

  function drawPlaceMarker(x, y, meta) {
    ctx.save();
    ctx.fillStyle = meta.color;
    ctx.strokeStyle = '#0f141a';
    ctx.lineWidth = 1.6;
    if (meta.shape === 'diamond') {
      ctx.beginPath();
      ctx.moveTo(x, y - 6);
      ctx.lineTo(x + 6, y);
      ctx.lineTo(x, y + 6);
      ctx.lineTo(x - 6, y);
      ctx.closePath();
      ctx.fill();
      ctx.stroke();
    } else if (meta.shape === 'square') {
      ctx.fillRect(x - 4.5, y - 4.5, 9, 9);
      ctx.strokeRect(x - 4.5, y - 4.5, 9, 9);
    } else if (meta.shape === 'arrow') {
      ctx.beginPath();
      ctx.arc(x, y, 5.5, 0, Math.PI * 2);
      ctx.fill();
      ctx.stroke();
      ctx.fillStyle = '#0f141a';
      ctx.beginPath();
      ctx.arc(x, y, 2, 0, Math.PI * 2);
      ctx.fill();
    } else if (meta.shape === 'cross') {
      ctx.strokeStyle = meta.color;
      ctx.lineWidth = 2;
      ctx.beginPath();
      ctx.moveTo(x - 4.5, y - 4.5);
      ctx.lineTo(x + 4.5, y + 4.5);
      ctx.moveTo(x + 4.5, y - 4.5);
      ctx.lineTo(x - 4.5, y + 4.5);
      ctx.stroke();
    } else if (meta.shape === 'dashed') {
      ctx.strokeStyle = meta.color;
      ctx.lineWidth = 2;
      ctx.beginPath();
      ctx.arc(x, y, 5, 0, Math.PI * 2);
      ctx.stroke();
    } else {
      ctx.beginPath();
      ctx.arc(x, y, 4.5, 0, Math.PI * 2);
      ctx.fill();
      ctx.stroke();
    }
    ctx.restore();
  }

  // Camera
  function fitMap() {
    if (!app.map || canvasW === 0 || canvasH === 0) return;
    const b = app.map.bounds;
    const spanX = Math.max(8, b.maxX - b.minX + 1);
    const spanZ = Math.max(8, b.maxZ - b.minZ + 1);
    app.view.x = (b.minX + b.maxX + 1) * 0.5;
    app.view.z = (b.minZ + b.maxZ + 1) * 0.5;
    const scaleX = (canvasW * 0.88) / spanX;
    const scaleZ = (canvasH * 0.88) / spanZ;
    app.view.scale = Math.max(MIN_ZOOM, Math.min(12, Math.min(scaleX, scaleZ)));
    scheduleRender();
  }

  function zoomAt(factor, sx, sy) {
    const before = screenToChunkFloat(sx, sy);
    const next = Math.max(MIN_ZOOM, Math.min(MAX_ZOOM, app.view.scale * factor));
    app.view.scale = next;
    app.view.x = before.x - (sx - canvasW * 0.5) / next;
    app.view.z = before.z - (sy - canvasH * 0.5) / next;
    scheduleRender();
  }

  function jumpToBlock(bx, bz, targetScale) {
    app.view.x = bx / CHUNK_BLOCKS;
    app.view.z = bz / CHUNK_BLOCKS;
    if (targetScale) app.view.scale = Math.max(app.view.scale, targetScale);
    scheduleRender();
  }

  function jumpToPlayer() {
    const live = app.state?.live;
    if (!live) return;
    if (live.dimension && live.dimension !== app.dimension) {
      if (app.state.dimensions.includes(live.dimension)) {
        el.dimSelect.value = live.dimension;
        changeDimension(live.dimension).then(() => jumpToBlock(live.x, live.z, 6));
      }
      return;
    }
    jumpToBlock(live.x, live.z, 32);
  }

  function jumpToNextVillage() {
    if (!app.map) return;
    const villages = app.map.places.filter((p) => p.kind === 'village');
    if (villages.length === 0) return;
    const v = villages[app.villageIndex % villages.length];
    app.villageIndex = (app.villageIndex + 1) % villages.length;
    jumpToBlock(v.x, v.z, 32);
    showToast(`Centered on ${v.name || 'village'}`);
  }

  // Inspector & Summary updates
  function findNearestPlace(cx, cz) {
    const map = app.map;
    if (!map || map.places.length === 0) return '—';
    const bx = cx * CHUNK_BLOCKS + 8;
    const bz = cz * CHUNK_BLOCKS + 8;
    let best = null;
    let bestDist = Infinity;
    for (let i = 0; i < map.places.length; i++) {
      const p = map.places[i];
      const d = Math.hypot(p.x - bx, p.z - bz);
      if (d < bestDist) {
        bestDist = d;
        best = p;
      }
    }
    return best ? `${best.name || best.kind} (${Math.round(bestDist)} m)` : '—';
  }

  function updateInspector() {
    const map = app.map;
    if (map) {
      el.sumTotal.textContent = formatInt(map.count);
      el.sumKeep.textContent = formatInt(map.counts[STATUS_KEEP]);
      el.sumReview.textContent = formatInt(map.counts[STATUS_REVIEW]);
      el.sumCold.textContent = formatInt(map.counts[STATUS_COLD]);
      el.sumRevision.textContent = map.revision.slice(0, 12) || '—';
    }

    if (!map || app.activeIdx < 0 || app.activeIdx >= map.count) {
      el.inspectEmpty.hidden = false;
      el.inspectDetail.hidden = true;
      return;
    }

    const idx = app.activeIdx;
    const x = map.cx[idx];
    const z = map.cz[idx];
    const st = map.status[idx];
    const isMan = map.manual[idx] === 1;
    const isSel = map.selected[idx] === 1;
    const locked = isProtected(map, idx);

    el.inspectEmpty.hidden = true;
    el.inspectDetail.hidden = false;

    el.insCoords.textContent = `Chunk ${x}, ${z}`;
    const badgeLabel = isMan ? 'Manual Keep' : STATUS_LABELS[st];
    el.insBadge.textContent = badgeLabel;
    el.insBadge.className = `badge badge-${isMan ? 'manual' : STATUS_NAMES[st]}`;

    const bx0 = x * CHUNK_BLOCKS;
    const bz0 = z * CHUNK_BLOCKS;
    el.insBlocks.textContent = `${bx0}…${bx0 + 15}, ${bz0}…${bz0 + 15}`;
    el.insBiome.textContent = map.biomes[map.biomeId[idx]].replaceAll('_', ' ');
    el.insInhabited.textContent = formatTicks(map.ticks[idx]);
    el.insBytes.textContent = formatBytes(map.bytes[idx]);
    el.insNearest.textContent = findNearestPlace(x, z);

    el.btnInsSelect.disabled = locked;
    el.btnInsSelect.textContent = isSel ? 'Remove from selection' : 'Select for reset';
    el.btnInsProtect.textContent = isMan ? 'Remove manual protect' : 'Protect manually';
    el.insLockNote.hidden = !locked;

    el.insReasons.replaceChildren();
    const list = map.reasons[idx];
    if (isMan) {
      el.insReasons.appendChild(makeElem('li', '', 'Manually protected in this session'));
    }
    if (list && list.length > 0) {
      for (let i = 0; i < list.length; i++) {
        el.insReasons.appendChild(makeElem('li', '', String(list[i])));
      }
    } else if (!isMan) {
      el.insReasons.appendChild(makeElem('li', '', 'No specific reasons recorded'));
    }
  }

  // Places tab
  function rebuildPlacesKindFilters() {
    const map = app.map;
    el.placeKindFilters.replaceChildren();
    if (!map) return;
    const kinds = Array.from(new Set(map.places.map((p) => p.kind))).sort();
    const allBtn = makeElem('button', 'kind-btn', 'All');
    allBtn.type = 'button';
    allBtn.setAttribute('aria-pressed', String(app.placeFilterKind === ''));
    allBtn.addEventListener('click', () => {
      app.placeFilterKind = '';
      rebuildPlacesKindFilters();
      renderPlacesList();
    });
    el.placeKindFilters.appendChild(allBtn);

    for (const kind of kinds) {
      const btn = makeElem('button', 'kind-btn', PLACE_META[kind]?.label || kind);
      btn.type = 'button';
      btn.setAttribute('aria-pressed', String(app.placeFilterKind === kind));
      btn.addEventListener('click', () => {
        app.placeFilterKind = app.placeFilterKind === kind ? '' : kind;
        rebuildPlacesKindFilters();
        renderPlacesList();
      });
      el.placeKindFilters.appendChild(btn);
    }
  }

  function renderPlacesList() {
    el.placesList.replaceChildren();
    const map = app.map;
    if (!map) {
      el.placesEmpty.hidden = false;
      return;
    }
    const q = app.placeFilterText.trim().toLowerCase();
    const filtered = map.places.filter((p) => {
      if (app.placeFilterKind && p.kind !== app.placeFilterKind) return false;
      if (!q) return true;
      return String(p.name || '').toLowerCase().includes(q) || String(p.kind || '').toLowerCase().includes(q);
    });

    el.placesEmpty.hidden = filtered.length > 0;
    for (const p of filtered) {
      const li = document.createElement('li');
      const btn = makeElem('button', 'place-item');
      btn.type = 'button';
      const main = makeElem('span', 'place-item-main');
      main.appendChild(makeElem('span', 'place-name', p.name || PLACE_META[p.kind]?.label || p.kind));
      main.appendChild(makeElem('span', 'place-meta', `${Math.round(p.x)}, ${Math.round(p.y ?? 0)}, ${Math.round(p.z)}`));
      const tag = makeElem('span', 'pill pill-muted', PLACE_META[p.kind]?.label || p.kind);
      btn.append(main, tag);
      btn.addEventListener('click', () => {
        jumpToBlock(p.x, p.z, 8);
        const idx = map.keyToIndex.get(chunkKey(Math.floor(p.x / CHUNK_BLOCKS), Math.floor(p.z / CHUNK_BLOCKS)));
        if (idx !== undefined) {
          app.activeIdx = idx;
          updateInspector();
        }
      });
      li.appendChild(btn);
      el.placesList.appendChild(li);
    }
  }

  // Plan export / import
  function exportPlan() {
    const map = app.map;
    if (!map) {
      showToast('Load a map before exporting a plan');
      return;
    }
    const selected = [];
    const protectedList = [];
    for (let i = 0; i < map.count; i++) {
      if (map.manual[i] === 1) protectedList.push([map.cx[i], map.cz[i]]);
      if (map.selected[i] === 1 && !isProtected(map, i)) selected.push([map.cx[i], map.cz[i]]);
    }
    const payload = {
      format: 'forever-atlas-plan',
      version: 1,
      world: app.state?.world || '',
      dimension: map.dimension,
      revision: map.revision,
      exportedAt: new Date().toISOString(),
      protected: protectedList,
      selected,
    };
    const blob = new Blob([JSON.stringify(payload, null, 2)], { type: 'application/json' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    const safeWorld = String(payload.world || 'world').replace(/[^a-z0-9_-]+/gi, '-').toLowerCase();
    a.href = url;
    a.download = `atlas-plan-${safeWorld}-${map.dimension}.json`;
    document.body.appendChild(a);
    a.click();
    a.remove();
    setTimeout(() => URL.revokeObjectURL(url), 1000);
    setFeedback(el.planFileMsg, `Exported ${selected.length} selected and ${protectedList.length} protected chunks.`, false);
  }

  async function importPlanFile(file) {
    const map = app.map;
    if (!map || !file) return;
    try {
      const data = JSON.parse(await file.text());
      if (map !== app.map || el.copyDialog.open) throw new Error('Review the active map before importing.');
      if (!data || data.format !== 'forever-atlas-plan' || data.version !== 1) {
        throw new Error('Not a Forever Atlas plan file.');
      }
      if (data.world !== app.state?.world) {
        throw new Error(`Plan is for world "${data.world}", not "${app.state.world}".`);
      }
      if (data.dimension !== map.dimension) {
        throw new Error(`Plan is for dimension "${data.dimension}", not "${map.dimension}".`);
      }

      const changes = [];
      let manApplied = 0, selApplied = 0, skippedProt = 0, skippedMiss = 0;

      const protArr = Array.isArray(data.protected) ? data.protected : [];
      for (const pair of protArr) {
        if (!Array.isArray(pair) || pair.length !== 2 || !Number.isInteger(pair[0]) || !Number.isInteger(pair[1])) continue;
        const idx = map.keyToIndex.get(chunkKey(pair[0], pair[1]));
        if (idx === undefined) { skippedMiss++; continue; }
        if (map.manual[idx] === 0) {
          changes.push({ kind: 'man', idx, prev: 0, next: 1 });
          map.manual[idx] = 1; // mark immediately so subsequent selected check respects it
          manApplied++;
        }
        if (map.selected[idx] === 1) {
          changes.push({ kind: 'sel', idx, prev: 1, next: 0 });
        }
      }

      const selArr = Array.isArray(data.selected) ? data.selected : [];
      for (const pair of selArr) {
        if (!Array.isArray(pair) || pair.length !== 2 || !Number.isInteger(pair[0]) || !Number.isInteger(pair[1])) continue;
        const idx = map.keyToIndex.get(chunkKey(pair[0], pair[1]));
        if (idx === undefined) { skippedMiss++; continue; }
        if (isProtected(map, idx)) { skippedProt++; continue; }
        if (map.selected[idx] === 0) {
          changes.push({ kind: 'sel', idx, prev: 0, next: 1 });
          selApplied++;
        }
      }

      // Restore manual before applySelectionChanges so undo works cleanly
      for (const ch of changes) {
        if (ch.kind === 'man') map.manual[ch.idx] = ch.prev;
      }
      if (changes.length > 0) applySelectionChanges(changes);

      const revNote = data.revision && data.revision !== map.revision ? ' Revision differs from current map.' : '';
      setFeedback(
        el.planFileMsg,
        `Imported ${selApplied} selected, ${manApplied} protected (${skippedProt} protected skipped, ${skippedMiss} missing).${revNote}`,
        false
      );
    } catch (err) {
      setFeedback(el.planFileMsg, `Import failed: ${err.message}`, true);
    } finally {
      el.inputImportPlan.value = '';
    }
  }

  // Copy workflow
  let confirmedMap = null;
  function openCopyDialog() {
    const map = app.map;
    if (!map) return;
    const s = getSelectionSummary();
    if (s.total === 0) return;
    confirmedMap = map;
    el.dlgWorld.textContent = app.state?.world || 'this world';
    el.dlgDim.textContent = map.dimension;
    el.dlgRev.textContent = map.revision.slice(0, 12) || '—';
    $('dlg-review').textContent = formatInt(s.review);
    el.dlgCount.textContent = formatInt(s.total);
    el.dlgBytes.textContent = formatBytes(s.bytes);
    el.dlgWorldClosed.checked = false;
    el.dlgCopyConfirm.disabled = true;
    el.copyDialog.returnValue = '';
    el.copyDialog.showModal();
  }

  async function submitCopy() {
    const map = app.map;
    if (!map || map !== confirmedMap || map.world !== app.state?.world || map.dimension !== app.dimension || app.state?.live) {
      showToast('World state changed. Review the selection first.');
      return;
    }
    const chunks = [];
    for (let i = 0; i < map.count; i++) {
      if (map.selected[i] === 1 && !isProtected(map, i)) {
        chunks.push([map.cx[i], map.cz[i]]);
      }
    }
    if (chunks.length === 0) return;

    setStatusBox(el.copyStatusBox, 'Requesting edited copy…', '');
    try {
      await apiPost('/api/copy', {
        dimension: map.dimension,
        revision: map.revision,
        chunks,
      });
      pollStateNow();
    } catch (err) {
      setStatusBox(el.copyStatusBox, `Copy request failed: ${err.message}`, 'error');
    }
  }

  // State & map polling
  function renderState(st) {
    app.state = st;
    el.worldName.textContent = st.world || 'Unnamed world';

    // Dimensions select
    const dims = Array.isArray(st.dimensions) ? st.dimensions : [];
    const currentOpts = Array.from(el.dimSelect.options).map((o) => o.value).join('|');
    if (dims.join('|') !== currentOpts) {
      el.dimSelect.replaceChildren();
      for (const d of dims) {
        const opt = document.createElement('option');
        opt.value = d;
        opt.textContent = d;
        el.dimSelect.appendChild(opt);
      }
    }
    el.dimSelect.disabled = dims.length <= 1;
    if (!app.dimension && dims.length > 0) app.dimension = dims[0];
    if (app.dimension && dims.includes(app.dimension)) el.dimSelect.value = app.dimension;

    // Scan status
    const scan = st.scan || { state: 'idle', done: 0, total: 0 };
    if (scan.state === 'scanning') {
      app.loadedScanSig = '';
      const pct = scan.total > 0 ? Math.round((scan.done / scan.total) * 100) : 0;
      el.scanStatus.textContent = `Scanning ${scan.total > 0 ? `${pct}%` : '…'}`;
      el.scanStatus.className = 'pill pill-warn';
      el.btnRescan.disabled = true;
      el.overlay.hidden = Boolean(app.map);
      if (!app.map) {
        el.overlayTitle.textContent = 'Scanning world…';
        el.overlayText.textContent = scan.total > 0 ? `${formatInt(scan.done)} of ${formatInt(scan.total)} regions` : 'Reading saved region files.';
        el.overlayProgress.hidden = scan.total <= 0;
        if (scan.total > 0) {
          el.overlayProgress.max = scan.total;
          el.overlayProgress.value = scan.done;
        }
        el.overlayRetry.hidden = true;
      }
    } else if (scan.state === 'error') {
      el.scanStatus.textContent = 'Scan error';
      el.scanStatus.className = 'pill pill-error';
      el.btnRescan.disabled = false;
      el.overlay.hidden = false;
      el.overlayTitle.textContent = 'Scan failed';
      el.overlayText.textContent = scan.error || 'Could not scan the world folder.';
      el.overlayProgress.hidden = true;
      el.overlayRetry.hidden = false;
    } else if (scan.state === 'ready') {
      el.scanStatus.textContent = 'Ready';
      el.scanStatus.className = 'pill pill-ok';
      el.btnRescan.disabled = false;
      if (app.map) el.overlay.hidden = true;
      const sig = `${app.dimension}|${st.revisions?.[app.dimension]}`;
      if (!app.map || app.map.dimension !== app.dimension || app.loadedScanSig !== sig) {
        loadMap(app.dimension, sig);
      }
    }

    // Live player
    const live = st.live;
    if (live) {
      el.liveStatus.textContent = `Live: ${Math.round(live.x)}, ${Math.round(live.y)}, ${Math.round(live.z)}${live.paused ? ' (paused)' : ''}`;
      el.liveStatus.className = live.paused ? 'pill pill-warn' : 'pill pill-ok';
      el.btnJumpPlayer.disabled = false;
    } else {
      el.liveStatus.textContent = 'Offline';
      el.liveStatus.className = 'pill pill-offline';
      el.btnJumpPlayer.disabled = true;
    }

    // Buildings dropdown
    updateBuildingsSelect(Array.isArray(st.buildings) ? st.buildings : []);

    // Copy status
    const copy = st.copy || { state: 'idle' };
    if (copy.state === 'copying') {
      setStatusBox(el.copyStatusBox, 'Creating edited copy… Original world is untouched.', '');
    } else if (copy.state === 'ready') {
      setStatusBox(el.copyStatusBox, `Edited copy ready: ${copy.name || 'new copy created'}. Original world was not modified.`, 'ok');
    } else if (copy.state === 'error') {
      setStatusBox(el.copyStatusBox, `Copy failed: ${copy.error || 'unknown error'}.`, 'error');
    }

    updateSelectionStats();
    scheduleRender();
  }

  function updateBuildingsSelect(buildings) {
    const sig = buildings.map((b) => b.id).join('|');
    if (el.buildingSelect.dataset.sig !== sig) {
      const prev = el.buildingSelect.value;
      el.buildingSelect.replaceChildren();
      for (const b of buildings) {
        const opt = document.createElement('option');
        opt.value = b.id;
        opt.textContent = `${b.label} (L${b.minLevel})`;
        el.buildingSelect.appendChild(opt);
      }
      if (prev && buildings.some((b) => b.id === prev)) el.buildingSelect.value = prev;
      el.buildingSelect.dataset.sig = sig;
    }
    updateBuildingInfo();
  }

  function updateBuildingInfo() {
    const buildings = app.state?.buildings || [];
    const b = buildings.find((item) => item.id === el.buildingSelect.value);
    el.bMinLevel.textContent = b ? `Level ${b.minLevel}` : '—';
    el.bSupply.textContent = b?.supply || '—';
    el.bEffect.textContent = b?.effect || '—';
    updateActionButtons();
  }

  function choosingPlot() {
    return app.activeTab === 'village' && el.plotMode.value === 'map' && !app.village?.active;
  }

  function updateActionButtons() {
    el.plotMode.disabled = !app.village?.name || Boolean(app.village.active);
    el.plotHint.hidden = !choosingPlot();
    const wrongDimension = app.dimension !== app.state?.live?.dimension;
    el.plotHint.textContent = wrongDimension ? 'Switch to the player’s dimension first.'
      : app.site ? `Centre: ${app.site.x}, ${app.site.z}. Click to move it. Preview checks the ground in Horizon.`
      : 'Click the centre of a flat 5 × 5 site inside the village. Leave the north entrance clear.';
    const v = app.village;
    const b = el.buildingSelect.value;
    for (const btn of document.querySelectorAll('[data-action]')) {
      const meta = ACTION_META[btn.dataset.action];
      const locked = btn.dataset.action === 'preview' && app.state?.buildings?.find(item => item.id === b)?.minLevel > v?.level;
      const missingSite = btn.dataset.action === 'preview' && choosingPlot() && (wrongDimension || !app.site);
      btn.disabled = !meta || !v || !v.revision || missingSite || locked || !meta.enabled(v, b);
    }
    const canAct = Boolean(v && v.revision && v.name);
    for (const btn of document.querySelectorAll('[data-block-action]')) {
      btn.disabled = !canAct;
    }
    if (el.btnSetSpecialty) {
      const specs = Array.isArray(v?.specialties) ? v.specialties : [];
      el.btnSetSpecialty.disabled = !canAct || specs.length === 0;
      el.specialtySelect.disabled = !canAct || specs.length === 0;
    }
    updateJobDetailControls();
    updateTradeDetailControls();
  }

  let loadingMap = false;
  async function loadMap(dimension, sig) {
    if (!dimension || loadingMap) return;
    loadingMap = true;
    try {
      const data = await apiGet(`/api/map?dimension=${encodeURIComponent(dimension)}`);
      if (dimension !== app.dimension) return;
      const prevMap = app.map;
      const compiled = compileMap(data, dimension);

      // Reconcile by coordinate after closing the world. Never carry a selection into a protected chunk.
      if (prevMap && prevMap.dimension === dimension && prevMap.world === app.state.world) {
        for (let i = 0; i < prevMap.count; i++) {
          if (prevMap.manual[i] === 0 && prevMap.selected[i] === 0) continue;
          const idx = compiled.keyToIndex.get(chunkKey(prevMap.cx[i], prevMap.cz[i]));
          if (idx === undefined) continue;
          if (prevMap.manual[i] === 1) compiled.manual[idx] = 1;
          if (prevMap.selected[i] === 1 && !isProtected(compiled, idx)) compiled.selected[idx] = 1;
        }
        app.undoStack = [];
        app.activeIdx = -1;
        app.hoveredIdx = -1;
        if (prevMap.revision !== compiled.revision) showToast('Save changed. Review retained selections before copying.');
      }

      compiled.world = app.state.world;
      app.map = compiled;
      app.loadedScanSig = sig;
      app.villageIndex = 0;
      el.overlay.hidden = true;
      el.btnJumpVillage.disabled = !compiled.places.some((p) => p.kind === 'village');

      rebuildPlacesKindFilters();
      renderPlacesList();
      renderOverview();
      updateSelectionStats();
      updateInspector();

      if (!prevMap || prevMap.dimension !== dimension) {
        const live = app.state?.live;
        if (live?.dimension === dimension) {
          app.view.scale = 32;
          jumpToBlock(live.x, live.z);
        } else fitMap();
      } else scheduleRender();
    } catch (err) {
      el.overlay.hidden = false;
      el.overlayTitle.textContent = 'Could not load map';
      el.overlayText.textContent = err.message;
      el.overlayProgress.hidden = true;
      el.overlayRetry.hidden = false;
    } finally {
      loadingMap = false;
    }
  }

  async function changeDimension(dim) {
    app.dimension = dim;
    app.site = null;
    app.activeIdx = -1;
    app.hoveredIdx = -1;
    app.undoStack = [];
    app.loadedScanSig = '';
    if (app.state?.scan?.state === 'ready') {
      await loadMap(dim, `${dim}|${app.state.revisions?.[dim]}`);
    }
  }

  async function triggerScan() {
    el.btnRescan.disabled = true;
    try {
      await apiPost('/api/scan', {});
      app.loadedScanSig = '';
      showToast('Rescan started');
      pollStateNow();
    } catch (err) {
      showToast(`Scan failed: ${err.message}`);
      el.btnRescan.disabled = false;
    }
  }

  function scheduleNextStatePoll() {
    clearTimeout(app.stateTimer);
    const fast = app.state?.scan?.state === 'scanning' || app.state?.copy?.state === 'copying';
    app.stateTimer = setTimeout(pollStateNow, fast ? 1000 : 3000);
  }

  async function pollStateNow() {
    clearTimeout(app.stateTimer);
    try {
      const st = await apiGet('/api/state');
      renderState(st);
    } catch (err) {
      el.scanStatus.textContent = 'Disconnected';
      el.scanStatus.className = 'pill pill-error';
      el.worldName.textContent = err.message;
    } finally {
      scheduleNextStatePoll();
    }
  }

  // Village polling — ONLY when Village tab is open
  function stopVillagePoll() {
    clearTimeout(app.villageTimer);
    app.villageTimer = 0;
    el.villagePollBadge.textContent = 'Paused';
    el.villagePollBadge.className = 'pill pill-muted';
  }

  async function pollVillageNow() {
    if (app.activeTab !== 'village') return;
    clearTimeout(app.villageTimer);
    try {
      const v = await apiGet('/api/village');
      el.villageError.hidden = true;
      el.villagePollBadge.textContent = 'Live';
      el.villagePollBadge.className = 'pill pill-ok';
      if (el.actionDialog.open && pendingAction && v.revision && v.revision !== pendingAction.payload.revision) {
        el.actionDialogRace.textContent = 'Live village changed while this dialog was open. Cancel to review or send to let the server check the revision.';
        el.actionDialogRace.hidden = false;
      }
      renderVillage(v);
    } catch (err) {
      app.village = null;
      updateActionButtons();
      el.villagePollBadge.textContent = 'Error';
      el.villagePollBadge.className = 'pill pill-error';
      el.villageError.textContent = err.message;
      el.villageError.hidden = false;
    } finally {
      if (app.activeTab === 'village') {
        app.villageTimer = setTimeout(pollVillageNow, 2000);
      }
    }
  }

  // Saved cross-village overview (inspection only)
  function getSavedVillages() {
    if (!app.map) return [];
    const list = app.map.places.filter((p) => p.kind === 'village');
    const sortKey = app.overviewSort;
    return list.slice().sort((a, b) => {
      if (sortKey === 'level') return (b.level ?? -1) - (a.level ?? -1) || String(a.name || '').localeCompare(String(b.name || ''));
      if (sortKey === 'villagers') return (b.villagers ?? -1) - (a.villagers ?? -1) || String(a.name || '').localeCompare(String(b.name || ''));
      if (sortKey === 'production') return (b.production ?? -1) - (a.production ?? -1) || String(a.name || '').localeCompare(String(b.name || ''));
      if (sortKey === 'shortages') {
        const sa = Array.isArray(a.shortages) ? a.shortages.length : -1;
        const sb = Array.isArray(b.shortages) ? b.shortages.length : -1;
        return sb - sa || String(a.name || '').localeCompare(String(b.name || ''));
      }
      if (sortKey === 'progress') {
        const pa = a.active ? (isFiniteNum(a.stage) ? a.stage + 1 : 0.5) : -1;
        const pb = b.active ? (isFiniteNum(b.stage) ? b.stage + 1 : 0.5) : -1;
        return pb - pa || String(a.name || '').localeCompare(String(b.name || ''));
      }
      return String(a.name || '').localeCompare(String(b.name || ''));
    });
  }

  function renderOverview() {
    const villages = getSavedVillages();
    const prevScroll = el.overviewScroll.scrollTop;
    el.ovCount.textContent = formatInt(villages.length);

    let hasPop = false, popSum = 0;
    let hasProd = false, prodSum = 0;
    let hasShort = false, shortVillages = 0;
    for (const v of villages) {
      if (isFiniteNum(v.villagers)) { hasPop = true; popSum += v.villagers; }
      if (isFiniteNum(v.production)) { hasProd = true; prodSum += v.production; }
      if (Array.isArray(v.shortages)) {
        hasShort = true;
        if (v.shortages.length > 0) shortVillages++;
      }
    }
    el.ovPop.textContent = hasPop ? formatInt(popSum) : '—';
    el.ovProd.textContent = hasProd ? fmtOptNum(prodSum, 1) : '—';
    el.ovShort.textContent = hasShort ? formatInt(shortVillages) : '—';

    el.overviewTbody.replaceChildren();
    el.overviewEmpty.hidden = villages.length > 0;

    let selected = null;
    for (const v of villages) {
      const key = villagePlaceKey(v);
      const isSelected = key === app.selectedSavedVillageKey;
      if (isSelected) selected = v;

      const tr = document.createElement('tr');
      if (isSelected) tr.className = 'is-selected';

      const th = document.createElement('th');
      th.scope = 'row';
      const btn = makeElem('button', 'row-select-btn');
      btn.type = 'button';
      btn.setAttribute('aria-pressed', String(isSelected));
      btn.appendChild(makeElem('span', '', v.name || 'Unnamed village'));
      const subParts = [];
      if (v.specialty) subParts.push(v.specialty);
      else subParts.push(`${Math.round(v.x)}, ${Math.round(v.z)}`);
      btn.appendChild(makeElem('span', 'row-sub', subParts.join(' · ')));
      btn.addEventListener('click', () => {
        app.selectedSavedVillageKey = key;
        jumpToBlock(v.x, v.z, 32);
        const idx = app.map?.keyToIndex.get(chunkKey(Math.floor(v.x / CHUNK_BLOCKS), Math.floor(v.z / CHUNK_BLOCKS)));
        if (idx !== undefined) {
          app.activeIdx = idx;
          updateInspector();
        }
        renderOverview();
      });
      th.appendChild(btn);

      const tdLv = makeElem('td', 'num mono', isFiniteNum(v.level) && v.level > 0 ? String(v.level) : '—');
      const tdPop = makeElem('td', 'num mono', isFiniteNum(v.villagers) ? (isFiniteNum(v.workers) ? `${v.villagers}/${v.workers}` : String(v.villagers)) : '—');
      const tdProd = makeElem('td', 'num mono', fmtOptNum(v.production, 1));

      const tdShort = makeElem('td', 'num');
      if (Array.isArray(v.shortages)) {
        if (v.shortages.length > 0) {
          tdShort.appendChild(makeElem('span', 'short-pill', `! ${v.shortages.length}`));
        } else {
          tdShort.appendChild(makeElem('span', 'ok-muted', '0'));
        }
      } else {
        tdShort.textContent = '—';
      }

      const tdBuild = makeElem('td', '', v.active ? fmtProgress(v.active, v.stage) : (hasExtendedVillageStats(v) ? 'Idle' : '—'));

      tr.append(th, tdLv, tdPop, tdProd, tdShort, tdBuild);
      el.overviewTbody.appendChild(tr);
    }

    el.overviewScroll.scrollTop = prevScroll;
    renderSavedVillageDetail(selected);
  }

  function renderSavedVillageDetail(v) {
    if (!v) {
      el.savedVillageDetail.hidden = true;
      return;
    }
    el.savedVillageDetail.hidden = false;
    el.svName.textContent = v.name || 'Unnamed village';
    el.svMeta.textContent = `${Math.round(v.x)}, ${Math.round(v.y ?? 0)}, ${Math.round(v.z)}${v.radius > 0 ? ` · r ${v.radius}m` : ''}`;
    el.svStaleNote.hidden = hasExtendedVillageStats(v);
    el.svLevel.textContent = isFiniteNum(v.level) && v.level > 0 ? String(v.level) : '—';
    el.svPop.textContent = isFiniteNum(v.villagers)
      ? (isFiniteNum(v.workers) ? `${v.villagers} / ${v.workers}` : String(v.villagers))
      : '—';
    el.svDays.textContent = fmtOptNum(v.days);
    el.svSpecialty.textContent = v.specialty || '—';
    el.svProd.textContent = isFiniteNum(v.production) ? `${fmtOptNum(v.production, 1)} / day` : '—';
    el.svBuild.textContent = v.active ? fmtProgress(v.active, v.stage) : (hasExtendedVillageStats(v) ? 'Idle' : '—');
    el.svRequest.textContent = v.request || 'None';

    el.svShortagesWrap.hidden = !renderChipList(el.svShortages, v.shortages, 'chip-short');

    el.svJobs.replaceChildren();
    const jobs = Array.isArray(v.jobs) ? v.jobs : [];
    for (const j of jobs) {
      const li = document.createElement('li');
      const left = makeElem('span', '', `${j.label || 'Job'}${j.focus ? ` (${j.focus})` : ''}`);
      const right = makeElem('span', 'mono', `${fmtWorkers(j.count, j.limit)} · ${fmtOptNum(j.daily, 1)}/d`);
      li.append(left, right);
      el.svJobs.appendChild(li);
    }
    el.svJobsWrap.hidden = jobs.length === 0;
  }

  // Live village rendering (preserves selection & scroll during polling)
  function renderVillage(v) {
    const prev = app.village?.plot;
    if (v.plot && v.stage === -1 && (!prev || prev.x !== v.plot.x || prev.z !== v.plot.z) && app.state?.live?.dimension === app.dimension) {
      jumpToBlock(v.plot.x, v.plot.z, 72);
    }
    if (v.plot || v.x !== app.village?.x || v.z !== app.village?.z) app.site = null;
    app.village = v;

    el.vName.textContent = v.name || '—';
    el.vLevel.textContent = v.level > 0 ? String(v.level) : '—';
    if (isFiniteNum(v.refresh)) {
      el.vRefreshBadge.textContent = `Refresh ${v.refresh}d`;
      el.vRefreshBadge.hidden = false;
    } else {
      el.vRefreshBadge.hidden = true;
    }
    el.vPop.textContent = isFiniteNum(v.villagers)
      ? (isFiniteNum(v.workers) ? `${v.villagers}/${v.workers}` : String(v.villagers))
      : '—';
    el.vProd.textContent = isFiniteNum(v.production) ? fmtOptNum(v.production, 1) : '—';
    el.vDays.textContent = fmtOptNum(v.days);
    el.vRadius.textContent = v.radius > 0 ? `${v.radius} blocks` : '—';

    el.vShortagesWrap.hidden = !renderChipList(el.vShortages, v.shortages, 'chip-short');
    el.vBonusesWrap.hidden = !renderChipList(el.vBonuses, v.bonuses, 'chip-bonus');

    el.vSpecialty.textContent = v.specialty || '—';
    const specs = Array.isArray(v.specialties) ? v.specialties : [];
    const specSig = [v.x, v.y, v.z, v.specialty, ...specs.map((s) => s.label)].join('|');
    if (el.specialtySelect.dataset.sig !== specSig) {
      el.specialtySelect.replaceChildren();
      specs.forEach((s, i) => {
        const opt = document.createElement('option');
        opt.value = String(i);
        opt.textContent = s.label || `Specialty ${i + 1}`;
        el.specialtySelect.appendChild(opt);
      });
      const matchIdx = specs.findIndex((s) => s.label === v.specialty);
      if (matchIdx >= 0) el.specialtySelect.value = String(matchIdx);
      el.specialtySelect.dataset.sig = specSig;
    }
    el.vSpecialtyControls.hidden = specs.length === 0;
    updateSpecialtyEffect();

    el.vRequest.textContent = v.request || 'None';
    el.vActive.textContent = v.active || 'None';
    if (!v.active && !v.plot) el.vStage.textContent = '—';
    else if (v.stage === -1) el.vStage.textContent = 'Preview';
    else el.vStage.textContent = `${v.stage} of 4 stages complete`;
    el.vProposal.textContent = v.proposal || 'None';
    el.vPlot.textContent = v.plot ? `${v.plot.x}, ${v.plot.y}, ${v.plot.z}` : 'None';

    renderJobs(Array.isArray(v.jobs) ? v.jobs : []);
    renderTrades(Array.isArray(v.trades) ? v.trades : []);
    updateActionButtons();
    scheduleRender();
  }

  function updateSpecialtyEffect() {
    const specs = Array.isArray(app.village?.specialties) ? app.village.specialties : [];
    const idx = Number(el.specialtySelect.value);
    const chosen = specs[idx];
    if (chosen && chosen.effect) {
      el.vSpecialtyEffect.textContent = chosen.effect;
      el.vSpecialtyEffect.hidden = false;
    } else {
      el.vSpecialtyEffect.hidden = true;
    }
  }

  function renderJobs(jobs) {
    el.vtabJobsCount.textContent = jobs.length > 0 ? String(jobs.length) : '';
    const prevScroll = el.jobsScroll.scrollTop;
    const focusedJob = document.activeElement?.dataset?.jobRow || '';

    if (jobs.length === 0) {
      app.selectedJobId = '';
    } else if (!jobs.some((j) => j.id === app.selectedJobId)) {
      app.selectedJobId = jobs[0].id;
    }

    el.jobsTbody.replaceChildren();
    el.jobsEmpty.hidden = jobs.length > 0;

    for (const j of jobs) {
      const selected = j.id === app.selectedJobId;
      const tr = document.createElement('tr');
      if (selected) tr.className = 'is-selected';

      const th = document.createElement('th');
      th.scope = 'row';
      const btn = makeElem('button', 'row-select-btn');
      btn.type = 'button';
      btn.dataset.jobRow = j.id;
      btn.setAttribute('aria-pressed', String(selected));
      btn.appendChild(makeElem('span', '', j.label || j.id));
      if (j.focus) btn.appendChild(makeElem('span', 'row-sub', `Focus: ${j.focus}`));
      btn.addEventListener('click', () => {
        app.selectedJobId = j.id;
        renderJobs(Array.isArray(app.village?.jobs) ? app.village.jobs : []);
      });
      th.appendChild(btn);

      const tdW = makeElem('td', 'num mono', fmtWorkers(j.count, j.limit));
      const tdProd = makeElem('td', 'num mono');
      tdProd.appendChild(document.createTextNode(fmtOptNum(j.daily, 1)));
      if (isFiniteNum(j.nextDaily) && j.nextDaily !== j.daily) {
        tdProd.appendChild(makeElem('span', 'row-sub', ` → ${fmtOptNum(j.nextDaily, 1)}`));
      }

      const tdState = makeElem('td', '');
      if (j.route) {
        tdState.appendChild(makeElem('span', 'chip-badge chip-route', 'Routed'));
      } else {
        tdState.appendChild(makeElem('span', 'ok-muted', 'Sack'));
      }

      tr.append(th, tdW, tdProd, tdState);
      el.jobsTbody.appendChild(tr);
    }

    el.jobsScroll.scrollTop = prevScroll;
    if (focusedJob) {
      const match = el.jobsTbody.querySelector(`[data-job-row="${CSS.escape(focusedJob)}"]`);
      if (match) match.focus({ preventScroll: true });
    }
    updateJobDetailControls();
  }

  function updateJobDetailControls() {
    const v = app.village;
    const jobs = Array.isArray(v?.jobs) ? v.jobs : [];
    const job = jobs.find((j) => j.id === app.selectedJobId);
    if (!job) {
      el.jobDetail.hidden = true;
      return;
    }
    el.jobDetail.hidden = false;
    el.jdLabel.textContent = job.label || job.id;
    el.jdWorkers.textContent = `${fmtWorkers(job.count, job.limit)} workers`;
    el.jdDaily.textContent = isFiniteNum(job.daily) ? `${fmtOptNum(job.daily, 1)} / day` : '—';
    el.jdNext.textContent = isFiniteNum(job.nextDaily) ? `${fmtOptNum(job.nextDaily, 1)} / day` : '—';
    el.jdFocus.textContent = job.focus || 'Default';
    el.jdRoute.textContent = job.route ? 'Container first' : 'Default';

    const goods = Array.isArray(job.goods) ? job.goods : [];
    el.jdGoods.replaceChildren();
    for (const g of goods) {
      const parts = [g.label || 'Item'];
      if (isFiniteNum(g.chance)) parts.push(`${fmtOptNum(g.chance, 1)}%`);
      if (isFiniteNum(g.min) || isFiniteNum(g.max)) {
        parts.push(g.min === g.max ? `×${fmtOptNum(g.min)}` : `${fmtOptNum(g.min)}–${fmtOptNum(g.max)}`);
      }
      el.jdGoods.appendChild(makeElem('li', 'chip-badge chip-good', parts.join(' · ')));
    }
    el.jdGoodsWrap.hidden = goods.length === 0;

    const canAct = Boolean(v && v.revision && v.name);
    for (const btn of document.querySelectorAll('[data-job-op]')) {
      const op = btn.dataset.jobOp;
      const disabledByState = op === 'unroute' && !job.route;
      btn.disabled = !canAct || disabledByState;
    }
  }

  function tradeMaxQty(trade) {
    if (!trade || !isFiniteNum(trade.cost) || trade.cost <= 0 || !isFiniteNum(trade.available) || trade.available <= 0) return 0;
    return Math.min(64, Math.floor(trade.available / trade.cost));
  }

  function renderTrades(trades) {
    el.vtabTradesCount.textContent = trades.length > 0 ? String(trades.length) : '';
    const prevScroll = el.tradesScroll.scrollTop;
    const focusedTrade = document.activeElement?.dataset?.tradeRow || '';

    if (trades.length === 0) {
      app.selectedTradeId = '';
    } else if (!trades.some((t) => t.id === app.selectedTradeId)) {
      app.selectedTradeId = trades[0].id;
    }

    el.tradesTbody.replaceChildren();
    el.tradesEmpty.hidden = trades.length > 0;

    for (const t of trades) {
      const selected = t.id === app.selectedTradeId;
      const tr = document.createElement('tr');
      if (selected) tr.className = 'is-selected';

      const th = document.createElement('th');
      th.scope = 'row';
      const btn = makeElem('button', 'row-select-btn');
      btn.type = 'button';
      btn.dataset.tradeRow = t.id;
      btn.setAttribute('aria-pressed', String(selected));
      btn.appendChild(makeElem('span', '', `${fmtOptNum(t.cost)} ${t.give} → ${fmtOptNum(t.amount)} ${t.get}`));
      btn.addEventListener('click', () => {
        app.selectedTradeId = t.id;
        renderTrades(Array.isArray(app.village?.trades) ? app.village.trades : []);
      });
      th.appendChild(btn);

      const tdStock = makeElem('td', 'num mono', fmtOptNum(t.available));
      const tdType = makeElem('td', '');
      tdType.appendChild(makeElem('span', `badge ${t.permanent ? 'badge-perm' : 'badge-rot'}`, t.permanent ? 'Perm' : 'Active'));

      tr.append(th, tdStock, tdType);
      el.tradesTbody.appendChild(tr);
    }

    el.tradesScroll.scrollTop = prevScroll;
    if (focusedTrade) {
      const match = el.tradesTbody.querySelector(`[data-trade-row="${CSS.escape(focusedTrade)}"]`);
      if (match) match.focus({ preventScroll: true });
    }
    updateTradeDetailControls();
  }

  function updateTradeDetailControls() {
    const v = app.village;
    const trades = Array.isArray(v?.trades) ? v.trades : [];
    const trade = trades.find((t) => t.id === app.selectedTradeId);
    if (!trade) {
      el.tradeDetail.hidden = true;
      return;
    }
    el.tradeDetail.hidden = false;
    el.tdTitle.textContent = `${fmtOptNum(trade.cost)} ${trade.give} → ${fmtOptNum(trade.amount)} ${trade.get}`;
    el.tdType.textContent = trade.permanent ? 'Permanent' : 'Active offer';
    el.tdType.className = `badge ${trade.permanent ? 'badge-perm' : 'badge-rot'}`;

    for (const btn of document.querySelectorAll('[data-trade-qty]')) {
      const q = btn.dataset.tradeQty === 'max' ? 'max' : Number(btn.dataset.tradeQty);
      btn.setAttribute('aria-pressed', String(q === app.tradeQty));
    }

    const maxQty = tradeMaxQty(trade);
    const effQty = app.tradeQty === 'max' ? maxQty : app.tradeQty;
    const totalCost = effQty * (Number(trade.cost) || 0);
    const totalGet = effQty * (Number(trade.amount) || 0);
    const avail = isFiniteNum(trade.available) ? trade.available : 0;

    el.tdAvailable.textContent = `${formatInt(avail)} ${trade.give}`;
    el.tdCostTotal.textContent = `${formatInt(totalCost)} ${trade.give}`;
    el.tdGetTotal.textContent = `${formatInt(totalGet)} ${trade.get}`;

    const shortage = effQty === 0 || totalCost > avail;
    if (maxQty === 0) {
      el.tdShortage.textContent = `Need at least ${fmtOptNum(trade.cost)} ${trade.give} (have ${formatInt(avail)}).`;
      el.tdShortage.hidden = false;
    } else if (totalCost > avail) {
      el.tdShortage.textContent = `Short ${formatInt(totalCost - avail)} ${trade.give} for ×${effQty}.`;
      el.tdShortage.hidden = false;
    } else {
      el.tdShortage.hidden = true;
    }

    const canAct = Boolean(v && v.revision && v.name);
    el.btnExecuteTrade.textContent = app.tradeQty === 'max'
      ? (maxQty > 0 ? `Trade max (×${maxQty})` : 'Trade max')
      : `Trade ×${effQty}`;
    el.btnExecuteTrade.disabled = !canAct || shortage;
  }

  // Named village actions
  let pendingAction = null;
  function openActionConfirm(payload, meta, subject) {
    pendingAction = { payload, meta };
    el.actionDialogTitle.textContent = `Confirm: ${meta.label}`;
    el.actionDialogDesc.textContent = (subject ? `${subject} — ` : '') + meta.desc;
    el.actionDialogRace.hidden = true;
    el.actionDialogRace.textContent = '';
    el.actionDialog.returnValue = '';
    el.actionDialog.showModal();
  }

  function requestAction(action) {
    const meta = ACTION_META[action];
    if (!meta || !app.village || !app.village.revision) return;
    const payload = { action, revision: app.village.revision };
    if (meta.needsBuilding) {
      const b = el.buildingSelect.value;
      if (!b) {
        setStatusBox(el.actionReply, 'Choose a building before previewing a plot.', 'error');
        return;
      }
      payload.building = b;
      if (choosingPlot()) payload.site = app.site;
    }
    if (meta.confirm) {
      const v = app.village;
      const subject = ['found', 'adopt', 'later'].includes(action) ? v.proposal :
        [v.name, v.active, v.plot && [v.plot.x, v.plot.y, v.plot.z].join(', ')].filter(Boolean).join(' · ');
      openActionConfirm(payload, meta, subject);
    } else {
      sendAction(payload, meta);
    }
  }

  function requestJobOp(operation) {
    const meta = JOB_OPS[operation];
    const v = app.village;
    const job = Array.isArray(v?.jobs) ? v.jobs.find((j) => j.id === app.selectedJobId) : null;
    if (!meta || !v?.revision || !job) return;
    const payload = { action: 'job', job: job.id, operation, revision: v.revision };
    if (meta.confirm) {
      openActionConfirm(payload, meta, `${v.name} · ${job.label || job.id}`);
    } else {
      sendAction(payload, meta);
    }
  }

  function requestBlockAction(action) {
    const meta = BLOCK_ACTIONS[action];
    const v = app.village;
    if (!meta || !v?.revision || !v.name) return;
    const payload = { action, revision: v.revision };
    openActionConfirm(payload, meta, `${v.name} · block beneath player`);
  }

  function requestSpecialty() {
    const v = app.village;
    const specs = Array.isArray(v?.specialties) ? v.specialties : [];
    const index = Number(el.specialtySelect.value);
    const chosen = specs[index];
    if (!v?.revision || !v.name || !chosen) return;
    const payload = { action: 'specialty', index, revision: v.revision };
    const meta = { label: `Specialty: ${chosen.label}`, confirm: true, desc: chosen.effect || 'Switch this village’s specialty.' };
    openActionConfirm(payload, meta, v.name);
  }

  function requestTrade() {
    const v = app.village;
    const trade = Array.isArray(v?.trades) ? v.trades.find((t) => t.id === app.selectedTradeId) : null;
    if (!v?.revision || !v.name || !trade) return;
    const maxQty = tradeMaxQty(trade);
    const effQty = app.tradeQty === 'max' ? maxQty : app.tradeQty;
    if (effQty <= 0 || effQty * trade.cost > trade.available) return;
    const payload = { action: 'trade', trade: trade.id, quantity: app.tradeQty, revision: v.revision };
    const meta = {
      label: `Trade ×${effQty}`,
      confirm: true,
      desc: `Pay ${formatInt(effQty * trade.cost)} ${trade.give} (sack first, then inventory) to get ${formatInt(effQty * trade.amount)} ${trade.get}.`,
    };
    openActionConfirm(payload, meta, v.name);
  }

  async function sendAction(payload, meta) {
    const stamp = new Date().toLocaleTimeString();
    setStatusBox(el.actionReply, `[${stamp}] Sent "${meta.label}". Waiting for server reply…`, '');
    try {
      const res = await apiPost('/api/action', payload);
      setStatusBox(el.actionReply, `[${stamp}] ${meta.label}: ${res.message}`, 'ok');
      showToast(res.message);
      if (app.activeTab === 'village') pollVillageNow();
    } catch (err) {
      showToast(err.message);
      setStatusBox(el.actionReply, `[${stamp}] ${meta.label} rejected: ${err.message}`, 'error');
    }
  }

  // Tabs (accessible keyboard tablist)
  const tabButtons = Array.from(document.querySelectorAll('.tabs [role="tab"]'));
  function activateTab(tabId) {
    for (const btn of tabButtons) {
      const active = btn.id === tabId;
      btn.setAttribute('aria-selected', String(active));
      btn.tabIndex = active ? 0 : -1;
      const panel = $(btn.getAttribute('aria-controls'));
      if (panel) panel.hidden = !active;
    }
    app.activeTab = tabId.replace('tab-', '');
    if (app.activeTab === 'village') pollVillageNow();
    else stopVillagePoll();
    updateActionButtons();
    scheduleRender();
  }

  for (let i = 0; i < tabButtons.length; i++) {
    tabButtons[i].addEventListener('click', () => activateTab(tabButtons[i].id));
    tabButtons[i].addEventListener('keydown', (e) => {
      let next = -1;
      if (e.key === 'ArrowRight') next = (i + 1) % tabButtons.length;
      else if (e.key === 'ArrowLeft') next = (i - 1 + tabButtons.length) % tabButtons.length;
      else if (e.key === 'Home') next = 0;
      else if (e.key === 'End') next = tabButtons.length - 1;
      if (next >= 0) {
        e.preventDefault();
        tabButtons[next].focus();
        activateTab(tabButtons[next].id);
      }
    });
  }

  // Live village subtabs (Build / Jobs / Trades)
  const villageSubtabButtons = Array.from(document.querySelectorAll('.subtabs [role="tab"]'));
  function activateVillageSubtab(tabId) {
    for (const btn of villageSubtabButtons) {
      const active = btn.id === tabId;
      btn.setAttribute('aria-selected', String(active));
      btn.tabIndex = active ? 0 : -1;
      const panel = $(btn.getAttribute('aria-controls'));
      if (panel) panel.hidden = !active;
    }
    app.villageSubtab = tabId.replace('vtab-', '');
  }

  for (let i = 0; i < villageSubtabButtons.length; i++) {
    villageSubtabButtons[i].addEventListener('click', () => activateVillageSubtab(villageSubtabButtons[i].id));
    villageSubtabButtons[i].addEventListener('keydown', (e) => {
      let next = -1;
      if (e.key === 'ArrowRight') next = (i + 1) % villageSubtabButtons.length;
      else if (e.key === 'ArrowLeft') next = (i - 1 + villageSubtabButtons.length) % villageSubtabButtons.length;
      else if (e.key === 'Home') next = 0;
      else if (e.key === 'End') next = villageSubtabButtons.length - 1;
      if (next >= 0) {
        e.preventDefault();
        villageSubtabButtons[next].focus();
        activateVillageSubtab(villageSubtabButtons[next].id);
      }
    });
  }

  // Mode buttons
  const modeButtons = Array.from(document.querySelectorAll('[data-mode]'));
  function setMode(mode) {
    app.mode = mode;
    for (const btn of modeButtons) {
      btn.setAttribute('aria-pressed', String(btn.dataset.mode === mode));
    }
    el.canvas.classList.toggle('is-box', mode !== 'pan');
  }
  for (const btn of modeButtons) {
    btn.addEventListener('click', () => setMode(btn.dataset.mode));
  }

  // Pointer & wheel interaction
  function canvasPos(e) {
    const r = el.canvas.getBoundingClientRect();
    return { x: e.clientX - r.left, y: e.clientY - r.top };
  }

  function updateHover(sx, sy) {
    const c = screenToChunk(sx, sy);
    const bx = Math.floor((app.view.x + (sx - canvasW * 0.5) / app.view.scale) * CHUNK_BLOCKS);
    const bz = Math.floor((app.view.z + (sy - canvasH * 0.5) / app.view.scale) * CHUNK_BLOCKS);
    el.hudBlock.textContent = `Block: ${bx}, ${bz}`;
    el.hudChunk.textContent = `Chunk: ${c.x}, ${c.z}`;

    const map = app.map;
    if (!map) {
      el.hudSummary.textContent = 'No map loaded';
      return;
    }
    const idx = map.keyToIndex.get(chunkKey(c.x, c.z));
    const nextHover = idx === undefined ? -1 : idx;
    if (nextHover !== app.hoveredIdx) {
      app.hoveredIdx = nextHover;
      scheduleRender();
    }
    if (idx === undefined) {
      el.hudSummary.textContent = 'Ungenerated';
    } else {
      const label = map.manual[idx] === 1 ? 'Manual' : STATUS_LABELS[map.status[idx]];
      const selTag = map.selected[idx] === 1 ? ' · Selected' : '';
      el.hudSummary.textContent = `${label}${selTag} · ${formatBytes(map.bytes[idx])}`;
    }
  }

  el.canvas.addEventListener('pointerdown', (e) => {
    if (e.button !== 0) return;
    el.canvas.focus({ preventScroll: true });
    const pt = canvasPos(e);
    el.canvas.setPointerCapture(e.pointerId);

    const forceAdd = e.shiftKey;
    const forceRemove = e.altKey;
    if (forceAdd || forceRemove || app.mode !== 'pan') {
      const addMode = forceRemove ? false : forceAdd ? true : app.mode === 'add';
      app.drag = {
        kind: 'box',
        pointerId: e.pointerId,
        startX: pt.x, startY: pt.y,
        curX: pt.x, curY: pt.y,
        addMode,
      };
    } else {
      app.drag = {
        kind: 'pan',
        pointerId: e.pointerId,
        startX: pt.x, startY: pt.y,
        curX: pt.x, curY: pt.y,
        viewX: app.view.x, viewZ: app.view.z,
        moved: false,
      };
      el.canvas.classList.add('is-dragging');
    }
  });

  el.canvas.addEventListener('pointermove', (e) => {
    const pt = canvasPos(e);
    updateHover(pt.x, pt.y);
    if (!app.drag || app.drag.pointerId !== e.pointerId) return;
    app.drag.curX = pt.x;
    app.drag.curY = pt.y;
    if (app.drag.kind === 'pan') {
      const dx = pt.x - app.drag.startX;
      const dy = pt.y - app.drag.startY;
      if (Math.hypot(dx, dy) > 4) app.drag.moved = true;
      app.view.x = app.drag.viewX - dx / app.view.scale;
      app.view.z = app.drag.viewZ - dy / app.view.scale;
    }
    scheduleRender();
  });

  function finishPointer(e) {
    if (!app.drag || app.drag.pointerId !== e.pointerId) return;
    const d = app.drag;
    app.drag = null;
    el.canvas.classList.remove('is-dragging');

    if (d.kind === 'box') {
      const c1 = screenToChunk(d.startX, d.startY);
      const c2 = screenToChunk(d.curX, d.curY);
      applyBoxSelection(c1, c2, d.addMode);
      scheduleRender();
    } else if (!d.moved && choosingPlot() && app.village?.name && app.dimension === app.state?.live?.dimension) {
      const c = screenToChunkFloat(d.curX, d.curY);
      app.site = { x: Math.floor(c.x * CHUNK_BLOCKS), z: Math.floor(c.z * CHUNK_BLOCKS) };
      updateActionButtons();
      scheduleRender();
    } else if (!d.moved && app.map) {
      const c = screenToChunk(d.curX, d.curY);
      const idx = app.map.keyToIndex.get(chunkKey(c.x, c.z));
      app.activeIdx = idx === undefined ? -1 : idx;
      updateInspector();
      scheduleRender();
    }
  }

  el.canvas.addEventListener('pointerup', finishPointer);
  el.canvas.addEventListener('pointercancel', () => {
    app.drag = null;
    el.canvas.classList.remove('is-dragging');
    scheduleRender();
  });

  el.canvas.addEventListener('wheel', (e) => {
    e.preventDefault();
    const pt = canvasPos(e);
    const delta = e.deltaY * (e.deltaMode === 1 ? 16 : e.ctrlKey ? 5 : 1);
    const factor = Math.exp(Math.max(-0.45, Math.min(0.45, -delta * 0.003)));
    zoomAt(factor, pt.x, pt.y);
  }, { passive: false });

  // Keyboard controls
  el.canvas.addEventListener('keydown', (e) => {
    const step = (e.shiftKey ? 180 : 64) / app.view.scale;
    if (e.key === 'ArrowLeft' || e.key === 'a' || e.key === 'A') { app.view.x -= step; scheduleRender(); }
    else if (e.key === 'ArrowRight' || e.key === 'd' || e.key === 'D') { app.view.x += step; scheduleRender(); }
    else if (e.key === 'ArrowUp' || e.key === 'w' || e.key === 'W') { app.view.z -= step; scheduleRender(); }
    else if (e.key === 'ArrowDown' || e.key === 's' || e.key === 'S') { app.view.z += step; scheduleRender(); }
    else if (e.key === '+' || e.key === '=') { zoomAt(1.25, canvasW * 0.5, canvasH * 0.5); }
    else if (e.key === '-' || e.key === '_') { zoomAt(0.8, canvasW * 0.5, canvasH * 0.5); }
    else if (e.key === 'f' || e.key === 'F' || e.key === '0') { fitMap(); }
    else if (e.key === 'p' || e.key === 'P') { jumpToPlayer(); }
    else if (e.key === 'v' || e.key === 'V') { jumpToNextVillage(); }
    else if (e.key === '1') { setMode('pan'); }
    else if (e.key === '2') { setMode('add'); }
    else if (e.key === '3') { setMode('remove'); }
    else if (e.key === 'Escape') { setMode('pan'); app.drag = null; scheduleRender(); }
    else return;
    e.preventDefault();
  });

  document.addEventListener('keydown', (e) => {
    if (el.copyDialog.open || el.actionDialog.open) return;
    if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === 'z' && !e.shiftKey) {
      const tag = document.activeElement?.tagName;
      if (tag === 'INPUT' || tag === 'TEXTAREA') return;
      e.preventDefault();
      undoLastSelection();
    }
  });

  // Wire controls
  el.btnZoomIn.addEventListener('click', () => zoomAt(1.3, canvasW * 0.5, canvasH * 0.5));
  el.btnZoomOut.addEventListener('click', () => zoomAt(1 / 1.3, canvasW * 0.5, canvasH * 0.5));
  el.btnFit.addEventListener('click', fitMap);
  el.btnJumpPlayer.addEventListener('click', jumpToPlayer);
  el.btnJumpVillage.addEventListener('click', jumpToNextVillage);
  el.btnRescan.addEventListener('click', triggerScan);
  el.overlayRetry.addEventListener('click', triggerScan);
  el.dimSelect.addEventListener('change', () => changeDimension(el.dimSelect.value));

  el.btnInsSelect.addEventListener('click', () => toggleChunkSelect(app.activeIdx));
  el.btnInsProtect.addEventListener('click', () => toggleManualProtect(app.activeIdx));
  el.btnSelectCold.addEventListener('click', selectSuggestedCold);
  el.btnUndo.addEventListener('click', undoLastSelection);
  el.btnClear.addEventListener('click', clearSelection);
  el.btnExportPlan.addEventListener('click', exportPlan);
  el.inputImportPlan.addEventListener('change', () => {
    if (el.inputImportPlan.files?.[0]) importPlanFile(el.inputImportPlan.files[0]);
  });

  el.btnOpenCopyDialog.addEventListener('click', openCopyDialog);
  el.dlgWorldClosed.addEventListener('change', () => {
    el.dlgCopyConfirm.disabled = !el.dlgWorldClosed.checked;
  });
  el.copyDialog.addEventListener('close', () => {
    if (el.copyDialog.returnValue === 'confirm' && el.dlgWorldClosed.checked) {
      submitCopy();
    }
  });

  el.placeSearch.addEventListener('input', () => {
    app.placeFilterText = el.placeSearch.value;
    renderPlacesList();
  });

  el.plotMode.addEventListener('change', () => {
    app.site = null;
    if (choosingPlot()) {
      setMode('pan');
      app.filters.places = $('opt-places').checked = true;
      jumpToBlock(app.village.x, app.village.z, 48);
    }
    updateActionButtons();
    scheduleRender();
  });
  el.buildingSelect.addEventListener('change', updateBuildingInfo);
  el.overviewSort.addEventListener('change', () => {
    app.overviewSort = el.overviewSort.value;
    renderOverview();
  });
  el.specialtySelect.addEventListener('change', updateSpecialtyEffect);
  el.btnSetSpecialty.addEventListener('click', requestSpecialty);
  for (const btn of document.querySelectorAll('[data-action]')) {
    btn.addEventListener('click', () => requestAction(btn.dataset.action));
  }
  for (const btn of document.querySelectorAll('[data-job-op]')) {
    btn.addEventListener('click', () => requestJobOp(btn.dataset.jobOp));
  }
  for (const btn of document.querySelectorAll('[data-block-action]')) {
    btn.addEventListener('click', () => requestBlockAction(btn.dataset.blockAction));
  }
  for (const btn of document.querySelectorAll('[data-trade-qty]')) {
    btn.addEventListener('click', () => {
      app.tradeQty = btn.dataset.tradeQty === 'max' ? 'max' : Number(btn.dataset.tradeQty);
      updateTradeDetailControls();
    });
  }
  el.btnExecuteTrade.addEventListener('click', requestTrade);
  el.actionDialog.addEventListener('close', () => {
    const item = pendingAction;
    pendingAction = null;
    el.actionDialogRace.hidden = true;
    el.actionDialogRace.textContent = '';
    if (el.actionDialog.returnValue === 'confirm' && item) {
      sendAction(item.payload, item.meta);
    }
  });

  // Filters
  const filterBindings = [
    ['flt-keep', 'keep', true],
    ['flt-review', 'review', true],
    ['flt-cold', 'cold', true],
    ['flt-manual', 'manual', true],
    ['flt-selected', 'selected', true],
    ['opt-surface', 'surface', false],
    ['opt-biomes', 'biomes', true],
    ['opt-places', 'places', false],
    ['opt-labels', 'labels', false],
  ];
  for (const [id, key, retile] of filterBindings) {
    $(id).addEventListener('change', (e) => {
      app.filters[key] = e.target.checked;
      if (retile) markAllTilesDirty();
      else scheduleRender();
    });
  }

  // Responsive canvas sizing
  function resizeCanvas() {
    const rect = el.canvas.parentElement.getBoundingClientRect();
    canvasW = Math.max(1, Math.floor(rect.width));
    canvasH = Math.max(1, Math.floor(rect.height));
    dpr = Math.min(2, window.devicePixelRatio || 1);
    el.canvas.width = Math.round(canvasW * dpr);
    el.canvas.height = Math.round(canvasH * dpr);
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    scheduleRender();
  }
  new ResizeObserver(resizeCanvas).observe(el.canvas.parentElement);
  resizeCanvas();

  // Boot
  updateActionButtons();
  pollStateNow();
})();
